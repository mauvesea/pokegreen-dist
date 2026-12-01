; Editable distribution catalogue. One entry is loaded into party slot 1.
; Append records with the same layout, then select DISTRIBUTION_DEFAULT_MON
; in constants/distribution_constants.asm. These are templates, not a party:
; the catalogue may contain more than six entries.
DistributionMons:
	; Example gift: level 5 Mew. Replace these values for the actual event.
	db MEW, 5
	db POUND, NO_MOVE, NO_MOVE, NO_MOVE
	bigdw 22796                   ; original trainer ID
	REPT NUM_STATS
		bigdw 0                    ; HP/Attack/Defense/Speed/Special stat exp
	ENDR
	dn 8, 8, 8, 8                 ; Attack/Defense/Speed/Special DVs
	dname "ミュウ"                ; nickname (up to five characters)
	db "@"
	dname "ゲーフリ"              ; OT name (up to five characters)
	db "@"
DistributionMonsEnd:

DEF NUM_DISTRIBUTION_MONS EQU (DistributionMonsEnd - DistributionMons) / DISTRIBUTION_MON_LENGTH
ASSERT (DistributionMonsEnd - DistributionMons) % DISTRIBUTION_MON_LENGTH == 0
ASSERT NUM_DISTRIBUTION_MONS > 0 && NUM_DISTRIBUTION_MONS <= 256
ASSERT DISTRIBUTION_DEFAULT_MON >= 0 && DISTRIBUTION_DEFAULT_MON < NUM_DISTRIBUTION_MONS
