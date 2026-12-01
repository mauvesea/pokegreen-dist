; Converted from audio/music/source/koukan.mus by tools/convert_koukan.py.
; Source speed/volume/init operands are hexadecimal; tempo is note length.
; Source oct is the engine octave code: RGBDS octave = 8 - source oct.
; Channels 1 and 4 contain only rests; their global setup is on channel 2.
; The original ends after 16 bars; loop both sounding parts for the lobby.

Music_Koukan_Ch2::
	tempo 144
	volume 7, 7
	duty_cycle 0
.mainloop:
; P2-1
	note_type 12, 13, 3
	octave 4
	note E_, 1
	rest 1
	note G#, 1
	rest 1
	note F#, 1
	rest 1
	note A_, 1
	note G#, 1
	rest 8
; P2-2
	note D#, 1
	rest 1
	note F#, 1
	rest 1
	note E_, 1
	rest 1
	note G#, 1
	note F#, 1
	rest 4
	octave 3
	note B_, 2
	rest 2
; P2-3
	octave 4
	note C#, 1
	rest 1
	note D#, 1
	rest 1
	note E_, 1
	note F#, 1
	rest 2
	note C#, 1
	rest 1
	note D#, 1
	rest 1
	note E_, 1
	note F#, 1
	rest 2
; P2-4
	note F#, 4
	note E_, 4
	note F#, 1
	note G#, 1
	rest 1
	note F#, 1
	rest 1
	note D#, 2
	rest 1
; P2-5
	note E_, 1
	rest 1
	note G#, 1
	rest 1
	note F#, 1
	rest 1
	note A_, 1
	note G#, 1
	rest 4
	note E_, 2
	rest 2
; P2-6
	note D#, 1
	rest 1
	note F#, 1
	rest 1
	note E_, 1
	rest 1
	note G#, 1
	note F#, 1
	rest 8
; P2-7
	note C#, 1
	rest 1
	note D#, 1
	rest 1
	note E_, 1
	note F#, 1
	rest 2
	note C#, 1
	rest 1
	note D#, 1
	rest 1
	note E_, 1
	note F#, 1
	rest 2
; P2-8
	note F#, 4
	note E_, 4
	note F#, 1
	note G#, 1
	rest 1
	note B_, 1
	rest 1
	note F#, 2
	rest 1
; P2-9
	note C#, 2
	rest 2
	note D#, 2
	rest 2
	note E_, 2
	rest 2
	note G#, 2
	rest 2
; P2-10
	note D#, 8
	rest 2
	note E_, 2
	note D#, 2
	note C#, 2
; P2-11
	octave 3
	note B_, 2
	rest 2
	octave 4
	note C#, 2
	rest 2
	note D#, 2
	rest 2
	note F#, 2
	rest 2
; P2-12
	note C#, 8
	rest 2
	note D#, 2
	note C#, 2
	octave 3
	note B_, 2
; P2-13
	note A_, 2
	note G#, 2
	note A_, 2
	note G#, 1
	note F#, 1
	rest 8
; P2-14
	note B_, 2
	note A#, 2
	note B_, 2
	note A_, 1
	note G#, 1
	rest 4
	note G#, 2
	rest 2
; P2-15
	note F#, 2
	note F_, 2
	note F#, 2
	note G#, 2
	note A_, 2
	note E_, 2
	note C#, 2
	note E_, 2
; P2-16
	note F#, 2
	rest 6
	note D#, 2
	rest 6
	sound_loop 0, .mainloop

Music_Koukan_Ch3::
.mainloop:
; P3-1
	note_type 12, 1, 0
	octave 6
	note E_, 1
	rest 1
	octave 5
	note B_, 1
	rest 1
	octave 6
	note C#, 1
	rest 1
	octave 5
	note B_, 1
	octave 6
	note E_, 1
	rest 4
	note E_, 2
	rest 2
; P3-2
	note D#, 1
	rest 1
	octave 5
	note B_, 1
	rest 1
	octave 6
	note C#, 1
	rest 1
	octave 5
	note B_, 1
	octave 6
	note D#, 1
	rest 8
; P3-3
	note C#, 1
	rest 1
	note D#, 1
	rest 1
	note C#, 1
	octave 5
	note B_, 1
	rest 2
	octave 6
	note C#, 1
	rest 1
	note D#, 1
	rest 1
	note C#, 1
	octave 5
	note B_, 1
	rest 2
; P3-4
	octave 6
	note D#, 4
	note C#, 4
	note D#, 1
	note E_, 1
	rest 1
	note F#, 1
	rest 1
	octave 5
	note B_, 2
	rest 1
; P3-5
	octave 6
	note E_, 1
	rest 1
	octave 5
	note B_, 1
	rest 1
	octave 6
	note C#, 1
	rest 1
	octave 5
	note B_, 1
	octave 6
	note E_, 1
	rest 8
; P3-6
	note D#, 1
	rest 1
	octave 5
	note B_, 1
	rest 1
	octave 6
	note C#, 1
	rest 1
	octave 5
	note B_, 1
	octave 6
	note D#, 1
	rest 4
	octave 5
	note B_, 2
	rest 2
; P3-7
	octave 6
	note C#, 1
	rest 1
	note D#, 1
	rest 1
	note C#, 1
	octave 5
	note B_, 1
	rest 2
	octave 6
	note C#, 1
	rest 1
	note D#, 1
	rest 1
	note E_, 1
	note F#, 1
	rest 2
; P3-8
	note F#, 4
	note E_, 4
	note F#, 1
	note G#, 1
	rest 1
	note F#, 1
	rest 1
	note D#, 2
	rest 3
; P3-9 --- tied
	octave 5
	note A_, 2
	rest 2
	note B_, 2
	rest 2
	octave 6
	note C#, 2
	rest 2
	note E_, 2
; P3-10
	note F#, 8
	rest 2
	note E_, 2
	note D#, 2
	note C#, 2
	rest 2
; P3-11 --- tied
	octave 5
	note G#, 2
	rest 2
	note A_, 2
	rest 2
	note B_, 2
	rest 2
	octave 6
	note D#, 2
; P3-12
	note E_, 8
	rest 2
	note D#, 2
	note C#, 2
	note D#, 2
; P3-13
	octave 5
	note A_, 2
	note G#, 2
	note A_, 2
	note A#, 1
	note B_, 1
	rest 4
	note F#, 2
	rest 2
; P3-14
	note B_, 2
	note A#, 2
	note B_, 2
	octave 6
	note C_, 1
	note C#, 1
	rest 8
; P3-15
	octave 5
	note F#, 2
	note F_, 2
	note F#, 2
	note G#, 2
	note A_, 2
	octave 6
	note E_, 2
	note D#, 2
	note C#, 2
; P3-16
	octave 5
	note B_, 2
	rest 6
	note B_, 2
	rest 6
	sound_loop 0, .mainloop
