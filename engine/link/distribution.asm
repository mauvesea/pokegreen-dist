; First-stage distribution startup: prepare the gift and listen for the
; recipient's receptionist handshake. Session negotiation/delivery follows
; in a later stage; no stock trade or save code is entered from here.
DistributionBoot::
	ld a, 1
	ld [wDistributionSoftware], a
	ld a, DISTRIBUTION_DEFAULT_MON
	ld [wDistributionMonIndex], a
	call DistributionPrepareMon

	; Keep the display blank until graphics AND the complete tilemap are ready.
	call GBPalWhiteOut
	call DisableLCD
	xor a
	ldh [hAutoBGTransferEnabled], a
	ld hl, wTileMap
	ld bc, SCREEN_AREA
	ld a, '　'
	call FillMemory
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	xor a
	ldh [hAutoBGTransferDest], a
	ld a, HIGH(vBGMap0)
	ldh [hAutoBGTransferDest + 1], a

	hlcoord 0, 0
	ld b, 16
	ld c, 18
	call TextBoxBorder
	hlcoord 2, 2
	ld de, DistributionTitleText
	call PlaceString
	hlcoord 2, 5
	ld de, DistributionWaitingText
	call PlaceString
	hlcoord 2, 8
	ld de, DistributionInstructionsText
	call PlaceString
	hlcoord 2, 13
	ld de, wPartyMon1Nick
	call PlaceString
	hlcoord 10, 13
	ld de, DistributionLevelText
	call PlaceString
	hlcoord 13, 13
	ld de, wPartyMon1Level
	lb bc, 1, 3
	call PrintNumber

	; LCD is still off: copy every row directly, including the VRAM row gaps.
	ld hl, wTileMap
	ld de, vBGMap0
	ld b, SCREEN_HEIGHT
.copyRow
	push bc
	ld bc, SCREEN_WIDTH
	call CopyData
	pop bc
	ld a, TILEMAP_WIDTH - SCREEN_WIDTH
	add e
	ld e, a
	jr nc, .nextRow
	inc d
.nextRow
	dec b
	jr nz, .copyRow

	xor a
	ldh [hAutoBGTransferPortion], a
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	call GBPalNormal
	ld a, LCDC_DEFAULT
	ldh [rLCDC], a
	ld c, BANK(Music_Koukan)
	ld a, MUSIC_KOUKAN
	call PlayMusic

DistributionWaitForLink:
	; Stay externally clocked: only the recipient initiates the connection.
	; Two distribution cartridges therefore never clock one another.
	ld a, CONNECTION_NOT_ESTABLISHED
	ldh [hSerialConnectionStatus], a
	xor a
	ldh [hSerialReceivedNewData], a
	call Serial_TryEstablishingExternallyClockedConnection
.wait
	call Joypad ; also allows the usual A+B+Select+Start soft reset
	call DelayFrame
	ldh a, [hSerialReceivedNewData]
	and a
	jr z, .wait
	; Re-arm after each handshake attempt. Full session negotiation is not
	; implemented yet; this screen must remain usable after a failed attempt.
	jr DistributionWaitForLink

DistributionTitleText:
	db "ポケモン　はいふ@"
DistributionWaitingText:
	db "つうしん　たいきちゅう@"
DistributionInstructionsText:
	db   "ケーブルを　つないで"
	next "こうかんを　はじめてください@"
DistributionLevelText:
	db "レベル@"

DistributionPrepareMon:
	; Rebuild from ROM on every entry; never depend on or load a save file.
	xor a
	ld hl, wPartyDataStart
	ld bc, wPartyDataEnd - wPartyDataStart
	call FillMemory
	ld hl, DistributionMons
	ld a, [wDistributionMonIndex]
	ld bc, DISTRIBUTION_MON_LENGTH
	call AddNTimes
	ld a, [hli]
	ld [wCurPartySpecies], a
	ld a, [hli]
	ld [wCurEnemyLevel], a
	ld a, $10 ; player's party, without the naming prompt
	ld [wMonDataLocation], a
	call AddPartyMon ; initializes types, catch rate and level-based experience

	; Replace generated moves, OT ID, stat experience and DVs with the template.
	ld de, wPartyMon1Moves
	ld bc, NUM_MOVES + 2
	call CopyData
	ld de, wPartyMon1HPExp
	ld bc, NUM_STATS * 2 + 2
	call CopyData
	ld de, wPartyMon1Nick
	ld bc, NAME_LENGTH
	call CopyData
	ld de, wPartyMon1OT
	ld bc, NAME_LENGTH
	call CopyData
	ld hl, wPartyMon1OT
	ld de, wPlayerName
	ld bc, NAME_LENGTH
	call CopyData
	ld hl, wPartyMon1OTID
	ld de, wPlayerID
	ld bc, 2
	call CopyData

	; Refill PP and recompute all stats after installing the fixed DVs/EVs.
	ld hl, wPartyMon1Moves
	ld de, wPartyMon1DVs + 1
	predef LoadMovePPs
	ld hl, wPartyMon1HPExp - 1
	ld de, wPartyMon1Stats
	ld b, 1
	call CalcStats
	ld hl, wPartyMon1MaxHP
	ld de, wPartyMon1HP
	ld bc, 2
	call CopyData
	ld a, [wPartyMon1Level]
	ld [wPartyMon1BoxLevel], a
	ret

INCLUDE "data/pokemon/distribution.asm"

; Shared with the trade animation; retained when replacing the intro.
CopyTileIDsFromList_ZeroBaseTileID:
	ld c, 0
	predef_jump CopyTileIDsFromList
