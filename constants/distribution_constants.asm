; Select a zero-based entry in data/pokemon/distribution.asm at build time.
IF !DEF(DISTRIBUTION_DEFAULT_MON)
	DEF DISTRIBUTION_DEFAULT_MON EQU 0
ENDC

; Distribution template layout. Multi-byte Pokémon fields are big-endian.
RSRESET
DEF DIST_MON_SPECIES  rb
DEF DIST_MON_LEVEL    rb
DEF DIST_MON_MOVES    rb NUM_MOVES
DEF DIST_MON_OTID     rw
DEF DIST_MON_STAT_EXP rb NUM_STATS * 2
DEF DIST_MON_DVS      rw
DEF DIST_MON_NICK     rb NAME_LENGTH
DEF DIST_MON_OT       rb NAME_LENGTH
DEF DISTRIBUTION_MON_LENGTH EQU _RS
