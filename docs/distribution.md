# Distribution cartridge — startup

Build with `make green`. The resulting `pokegreen.gb` boots straight into a
Japanese waiting screen, without loading a save, showing the title menu, or
starting the overworld. The screen shows the selected gift's nickname and level.
Soft reset (A+B+Select+Start) rebuilds the gift and returns here.
Graphics and the complete tilemap are prepared with the LCD off; the first
visible frame contains the finished border and text.

## Editing the gift catalogue

Edit `data/pokemon/distribution.asm`. Each 32-byte record contains:

| Field | Format |
| --- | --- |
| Species, level | Two bytes; use a species constant and level 2–100 |
| Moves | Four move constants; pad unused slots with `NO_MOVE` |
| OT ID | `bigdw`, a big-endian 16-bit number |
| Stat experience | Five `bigdw` values: HP, Attack, Defense, Speed, Special |
| DVs | Four nybbles: Attack, Defense, Speed, Special; HP DV is derived |
| Nickname | `dname` (up to five encoded characters), then `db "@"` |
| OT name | `dname` (up to five encoded characters), then `db "@"` |

The initial level 5 Mew is an example template, not a claim to reproduce any
historical event. Append another complete record before `DistributionMonsEnd`
to add a gift. Choose its zero-based index with `DISTRIBUTION_DEFAULT_MON` in
`constants/distribution_constants.asm`, then rebuild. The catalogue is independent
of the party size: only the selected entry is loaded into party slot 1.

The loader derives types, catch rate, level-based experience, full move PP,
maximum HP and all other stats using the game's routines. It installs the
configured OT, ID, DVs and stat experience, clears status, and fully heals the
Pokémon. The local trainer identity matches the selected gift's OT and ID.

## Waiting screen music

`audio/music/koukan.asm` is converted from the attached `KOUKAN.MUS`, retained
as `audio/music/source/koukan.mus`. Run `python3 tools/convert_koukan.py` to
regenerate it. The converter understands this file's legacy dialect: `speed`
sets global tempo, `tempo` gives the following note lengths, `init` supplies
note speed/envelope, and `oct` is the inverse of the current `octave` macro.

The pulse channel 2 and wave channel 3 parts retain their pitches, rests and
lengths. Silent channels 1 and 4 are omitted; their global tempo/volume setup
is applied at the start of channel 2. Both 256-unit parts loop together on the
waiting screen, at tempo 144 and note speed 12. Music restarts after soft reset.

The stock engine 1 sound table already uses the available ordinary byte IDs.
`MUSIC_KOUKAN` uses the engine's reserved music ID `$fe`, routed directly to
its own header. Existing song and SFX IDs remain unchanged. The new score
replaces the unreferenced prototype song in the build, and unused bank 2
padding is reclaimed to keep the original cartridge size.

## Link state and current scope

`wDistributionSoftware` is 1 while the cartridge runs. `wDistributionMonIndex`
contains the selected catalogue index. These use reserved WRAM bytes, preserving
all existing WRAM addresses. The software flag is local state, not a marker sent
to an unmodified recipient.

The waiting screen arms the serial port using the external clock and re-arms it
after a completed handshake attempt. It never initiates clock pulses. This lets
a regular game's receptionist initiate contact, while two distribution cartridges
both remain waiting.

This first step prepares the gift and the serial listener. Receptionist/menu
synchronization, entering a recipient's Trade Center session, party inspection,
payload delivery, and session teardown are not implemented yet. A normal game
will not complete a link session with this stage alone.

The startup code replaces the intro in ROM bank $10 to stay within the original
512 KiB cartridge layout. The tile-copy helper shared with the trade animation
is retained. Red/Green revision targets all use this distribution startup in this
repository; the original matching-ROM checksums in `roms.sha1` no longer apply.

## Verification

`make -j2` builds all four Red/Green revision targets. For emulator smoke checks,
build with `make -B green DEBUG=1`, install PyBoy, then run:

```sh
python3 tools/test_distribution.py pokegreen.gb
```

The smoke check targets the default Mew example; update its expected gift data
when changing the catalogue. It verifies the prepared Pokémon, the active external-clock
listener, recovery after a simulated serial completion, complete-screen startup,
audible looping music on both channels, idle stability, and soft reset. It does not emulate a two-console link session.
