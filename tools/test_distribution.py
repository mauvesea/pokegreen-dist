#!/usr/bin/env python3
"""Headless boot checks; requires PyBoy and a ROM built with DEBUG=1."""
import sys
from pathlib import Path

from pyboy import PyBoy


def check(rom):
    symbols = {}
    for line in rom.with_suffix('.sym').read_text().splitlines():
        parts = line.split()
        if len(parts) == 2 and ':' in parts[0]:
            symbols[parts[1]] = int(parts[0].split(':')[1], 16)

    emulator = PyBoy(str(rom), window='null', sound_emulated=True)
    emulator.set_emulation_speed(0)

    def read(name, length=1):
        address = symbols[name]
        return bytes(emulator.memory[address:address + length])

    def ready():
        assert read('wDistributionSoftware') == b'\x01'
        assert read('wDistributionMonIndex') == b'\x00'
        assert read('wPartyCount') == b'\x01'
        assert read('wPartySpecies', 2) == bytes([21, 255])  # MEW, terminator
        assert read('wPartyMon1', 44) == bytes([
            21, 0, 25, 5, 0, 24, 24, 45, 1, 0, 0, 0,  # species through moves
            89, 12, 0, 0, 135,                         # OT ID 22796; exp 135
            *([0] * 10), 136, 136, 35, 0, 0, 0,       # EVs, DVs, PP
            5, 0, 25, 0, 15, 0, 15, 0, 15, 0, 15,   # level and stats
        ])
        assert read('wPartyMon1OT', 6) == read('wPlayerName', 6)
        assert read('wPartyMon1OTID', 2) == read('wPlayerID', 2)
        assert emulator.memory[0xff40] & 0x80  # LCD enabled
        assert emulator.memory[0xff47] == 0xe4  # visible palette
        assert emulator.memory[0xff02] & 0x81 == 0x80  # active, external clock
        assert read('hSerialConnectionStatus') == b'\xff'
        assert read('wChannelSoundIDs', 4) == bytes([0, 254, 254, 0])
        assert read('wMusicTempo', 2) == bytes([0, 144])

    try:
        startup_frames = []
        for _ in range(180):
            emulator.tick(1)
            if read('wDistributionSoftware') == b'\x01':
                picture = emulator.screen.image
                if len(set(picture.getdata())) > 1:
                    startup_frames.append(picture.tobytes())
        ready()
        assert len(set(emulator.screen.image.getdata())) > 1  # visible screen
        expected_screen = emulator.screen.image.tobytes()
        # Every visible startup frame must already be the complete screen.
        assert startup_frames and all(frame == expected_screen for frame in startup_frames)
        heard_audio = False
        last_pointers = None
        looped = [False, False]
        # The source's 256 units * speed 12 * tempo 144 / 256 = 1728 frames.
        # Run longer than one pass to verify both parts loop and remain audible.
        for _ in range(1800):
            emulator.tick(1)
            heard_audio |= bool(emulator.sound.ndarray.any())
            data = read('wChannelCommandPointers', 6)
            pointers = [int.from_bytes(data[i:i + 2], 'little') for i in (2, 4)]
            if last_pointers is not None:
                for channel in range(2):
                    looped[channel] |= pointers[channel] < last_pointers[channel]
            last_pointers = pointers
        assert heard_audio and all(looped), (heard_audio, looped)
        ready()
        assert emulator.screen.image.tobytes() == expected_screen

        # Simulate a completed transfer interrupt, without pretending this is
        # a two-console cable test. The listener must restore its idle state.
        emulator.memory[0xff01] = 1  # recipient's internal-clock request
        emulator.memory[0xff0f] |= 8  # serial interrupt
        emulator.tick(5)
        ready()
        assert read('hSerialReceivedNewData') == b'\x00'

        # Corrupt the working copy, then verify reset rebuilds it from ROM.
        emulator.memory[symbols['wPartyMon1HP'] + 1] = 1
        for button in ['a', 'b', 'select', 'start']:
            emulator.button_press(button)
        emulator.tick(30)
        for button in ['a', 'b', 'select', 'start']:
            emulator.button_release(button)
        emulator.tick(180)
        ready()
        assert emulator.screen.image.tobytes() == expected_screen
    finally:
        emulator.stop(save=False)
    print(f'{rom}: complete screen reveal, looping audio, gift data, serial recovery, soft reset passed')


if __name__ == '__main__':
    check(Path(sys.argv[1] if len(sys.argv) > 1 else 'pokegreen.gb'))
