; This disassembly was created using Emulicious (https://www.emulicious.net)
.MEMORYMAP
SLOTSIZE $8000
SLOT 0 $0000
DEFAULTSLOT 0
.ENDME
.ROMBANKMAP
BANKSTOTAL 1
BANKSIZE $8000
BANKS 1
.ENDRO

.enum $C000 export
_RAM_C000_GameState db
_RAM_C001_Buttons db
_RAM_C002_VBlankComplete db
.ende

.enum $C004 export
_RAM_C004_Score_BCD dsb 3
_RAM_C007_StageNumber db
.ende

.enum $C00C export
_RAM_C00C_TimeLeftFrameCounter db
_RAM_C00D_TimeLeft db
.ende

.enum $C010 export
_RAM_C010_Course db
_RAM_C011_CourseDataIndex db
.ende

.enum $C013 export
_RAM_C013_ db
.ende

.enum $C015 export
_RAM_C015_HaveDoneColdStart db
.ende

.enum $C01A export
_RAM_C01A_Buttons_PreviousFrame db
.ende

.enum $C022 export
_RAM_C022_TitleScreenUpDownRepeatCounter db
_RAM_C023_TitleScreenTimeout dw
.ende

.enum $C026 export
_RAM_C026_ db
.ende

.enum $C02A export
_RAM_C02A_SpeedCopy dw
.ende

.enum $C02D export
_RAM_C02D_PauseFlag db
.ende

.enum $C030 export
_RAM_C030_ dw
.ende

.enum $C033 export
_RAM_C033_ db
_RAM_C034_ db
.ende

.enum $C044 export
_RAM_C044_ db
_RAM_C045_ db
.ende

.enum $C048 export
_RAM_C048_ db
_RAM_C049_StartLightPhase db
_RAM_C04A_StartLightTimer db
_RAM_C04B_BackgroundIndex db
.ende

.enum $C04D export
_RAM_C04D_BackgroundDataPointer dw
.ende

.enum $C051 export
_RAM_C051_XScroll_BackgroundScenery dw
_RAM_C053_ db
.ende

.enum $C057 export
_RAM_C057_DistanceTravelled1 dw
.ende

.enum $C05A export
_RAM_C05A_ db
_RAM_C05B_ db
_RAM_C05C_ dw
_RAM_C05E_LastPaletteLoadStageNmber db
.ende

.enum $C060 export
_RAM_C060_LeftDistanceBCD db
_RAM_C061_LeftDistanceFractionBCD db
_RAM_C062_DistanceTravelled2 dw
_RAM_C064_TextTrigger db
_RAM_C065_ db
_RAM_C066_ db
_RAM_C067_ db
_RAM_C068_RoadsideSceneryLoadIndex db
_RAM_C069_ReloadBikeSprites db
_RAM_C06A_LoadGoSign db
.ende

.enum $C06C export
_RAM_C06C_CourseFlag5_LeftArrowSigns db
_RAM_C06D_CourseFlag7_RightArrowSigns db
_RAM_C06E_ db
_RAM_C06F_ dw
_RAM_C071_ db
_RAM_C072_ db
_RAM_C073_VBlankCounter db ; Used as a source of randomness?
_RAM_C074_TimePerStage db
_RAM_C075_ db
.ende

.enum $C078 export
_RAM_C078_MessageFlashFrameTimer db
_RAM_C079_MessageFlashCounter db
.ende

.enum $C100 export
; Sound RAM
_RAM_C100_SoundTrigger db ; Triggers track changes
_RAM_C101_SoundFunctionPointer dw ; Used to inject SFX to engine mode
.ende

.enum $C104 export
_RAM_C104_EngineSoundCounter db
.ende

.enum $C107 export
_RAM_C107_FlagsMask db
_RAM_C108_VoicePointer1 dw
_RAM_C10A_VoicePointer2 dw
.ende

.STRUCT Voice
flags               db  ; +0
; Bit 0 set -> voice is active
; Bit 2 set -> voice is muted (but still output to PSG)
; Bit 4 set -> data is instead a new song trigger? Not set in header
; Bit 5 set -> do pitch bends; notes are followed by bend value
CommandHighBits     db  ; +1 High 3 bits of a channel write, i.e. n << 6 | 1 << 7
b2 db ; unused
dataPtr             dw  ; +3-4 Pointer to data
toneOffset          db  ; +5 = tone offset
b6 db ; unused
envelope            db  ; +7 0 -> no envelope, 1+ -> envelope index
volume              db  ; +8 overall volume of track
stackOffset         db  ; +9 Index into stack for call/return
duration            db  ; +10
durCounter          db  ; +11
b12 db ; unused
envCounter          db  ; +13 ; index into current envelope
b14 db ; unused
PSGTone             dw  ; +15-16
pitchBend           db  ; +17
counterSlots        dsb 14 ; +18 Slots for counters for $EA
.ENDST

.enum $c110 export
_RAM_C110_Voices instanceof Voice 14 ; 14*32 bytes up to c23f?
.ende
; Address Voice Usage
; c110       1  Engine tone 1
; c130       2  Engine tone 2
; c150       3  Engine noise
; c170       4  Overtake tone 1
; c190       5  Overtake tone 2
; c1b0       6  Bump tone 1
; c1d0       7  Bump tone 2
; c1f0       8  Skid tone 1
; c210       9  Skid tone 2
; c230      10  GO! sign sound
; c250      11  Music tone 1 
; c270      12  Music tone 2 + explosion tone
; c290      13  Music tone 3 + explosion noise
; c2b0      14  Unused SFXes

.enum $C2F0 export
_RAM_C2F0_CurrentCourseSegment db
_RAM_C2F1_ db
_RAM_C2F2_ db
_RAM_C2F3_ db
_RAM_C2F4_ db
_RAM_C2F5_ dw
_RAM_C2F7_ db
.ende

.struct Player
b01 db ; Flags?
b02 db
b03 db
b04 db
b05 db
b06 db
b07 db
b08 db
b09 db
b0a db ; Animation frame?
b0b db
b0c db
b0d db
b0e db
b0f db
b10 db
b11 db
b12 db
b13 db
b14 db
b15 db
b16 db
b17 db
b18 db
b19 db
b1a db
b1b db
b1c db
b1d db
b1e db
b1f db
b20 db
.endst

.enum $C300 export
_RAM_C300_Player db
.ende

.enum $C306 export
_RAM_C306_ db
.ende

.enum $C308 export
_RAM_C308_ db
_RAM_C309_ db
_RAM_C30A_PlayerAnimationFrame db
_RAM_C30B_ db
_RAM_C30C_ db
_RAM_C30D_ db
_RAM_C30E_ dw
_RAM_C310_ db
_RAM_C311_ db
_RAM_C312_ db
_RAM_C313_ db
_RAM_C314_ db
_RAM_C315_ db
_RAM_C316_PlayerControls db
_RAM_C317_ db
_RAM_C318_Gear db
_RAM_C319_SpeedLo db
_RAM_C31A_SpeedMiddle db
_RAM_C31B_SpeedHi db
_RAM_C31C_ db
_RAM_C31D_BikeRPM db
.ende

.enum $C31F export
_RAM_C31F_EngineToneUnknownFlag db
_RAM_C320_ db
.ende

.enum $C380 export
_RAM_C380_ db
.ende

.enum $C3C0 export
_RAM_C3C0_ db
.ende

.enum $C3E0 export
_RAM_C3E0_ db
.ende

.enum $C400 export
_RAM_C400_ db
_RAM_C401_ db
.ende

.enum $C436 export
_RAM_C436_ db
.ende

.enum $C43F export
_RAM_C43F_SpriteYs db
_RAM_C440_SpriteXNs db
.ende

.enum $C442 export
_RAM_C442_ db
.ende

.enum $C4C0 export
_RAM_C4C0_Level db
_RAM_C4C1_HighScore_BCD dsb 3
_RAM_C4C4_DoNotUsePPI db
_RAM_C4C5_TitleScreenShortLoopCounter db ; Used to do a -6ster title screen loop, but seems broken - always 0
_RAM_C4C6_ db
.ende

.enum $C4D0 export
_RAM_C4D0_LineInterruptHandlerCode dsb $2a
.ende

.enum $C500 export
_RAM_C500_HScrollValues dsb $5f ; Must be 256-aligned. Actual hscroll register values.
_RAM_C55F_ db
_RAM_C560_ db
.ende

.enum $C57E export
_RAM_C57E_ db
.ende

.enum $C5BF export
_RAM_C5BF_ db
.ende

.enum $C600 export
_RAM_C600_RoadCurvature dsb $5f ; How much the road scrolls right per line
_RAM_C65F_ db
.ende

.enum $C680 export
_RAM_C680_TileFlippingBuffer dsb 32*2 ; for a pair of tiles
.ende

.enum $C700 export
_RAM_C700_RAMTiles dsb 134*32  ; up to d7c0
.ende

.enum $D000 export
_RAM_D000_ db
.ende

.enum $D700 export
_RAM_D700_ db
.ende

.enum $D7E0 export
_RAM_D7E0_GoSignTiles dsb 6*32
_RAM_D8A0_BikeSpriteTiles dsb 56*32 ; up to df9f
.ende

; Ports
.define Port_PSG $7F
.define Port_VDPData $BE
.define Port_VDPAddress $BF
.define _PORT_DE_ $DE
.define _PORT_DF_ $DF

; Input Ports
.define Port_VCounter $7E
.define Port_VDPStatus $BF
.define Port_IOPort1 $DC

.function TileMapWriteAddress(x, y) ($3800 + (y*32+x)*2) | $4000

.BANK 0 SLOT 0
.ORG $0000

	di
	im 1
	ld sp, $DFFE
	jr _LABEL_71_EntryPoint

_LABEL_8_WaitForVBlankAndClearPauseFlag:
	ei
	ld hl, _RAM_C002_VBlankComplete
-:
	ld a, (hl)
	or a
	jr z, -
	xor a
	ld (hl), a
	ld (_RAM_C02D_PauseFlag), a
	ret

; Data from 16 to 17 (2 bytes)
.db $48, $4F

VDPAddressToHL:
	ld a, l
	out (Port_VDPAddress), a
	ld a, h
	out (Port_VDPAddress), a
	ret

; Data from 1F to 1F (1 bytes)
.db $FF

WriteDataToVDP: ; could rst $20
; de = address
; hl = data
; b = count
	ex de, hl
	rst $18	; VDPAddressToHL
	ex (sp), hl ; delay? 19*2 is very long
	ex (sp), hl
	ex de, hl
	ld c, Port_VDPData
-:
	outi
	jr nz, -
	ret

; Data from 2C to 2F (4 bytes)
; Garbage?
.db $21, $42, $25, $5E

_LABEL_30_WaitForVBlank:
	ei
	ld hl, _RAM_C002_VBlankComplete
-:
	ld a, (hl)
	or a
	jr +

_LABEL_38_InterruptHandler:
	push af
    in a, (Port_VDPStatus)
    or a
    jp p, _RAM_C4D0_LineInterruptHandlerCode	; Code is loaded from _LABEL_37E_LineInterruptHandler
    jp _LABEL_1A0_VBlankHandler

_LABEL_42_MutePSG:
	ld a, $9F
	out (Port_PSG), a
	ld a, $BF
	out (Port_PSG), a
	ld a, $DF
	out (Port_PSG), a
	ld a, $FF
	out (Port_PSG), a
	ret

_LABEL_53_:
	call _LABEL_42_MutePSG
	ld a, (_RAM_C02D_PauseFlag)
	or a
	jr nz, _LABEL_53_
	jp _LABEL_161_

+:
	jp z, -
	ld (hl), $00
	ret

; Data from 65 to 65 (1 bytes)
.db $FF

PauseButtonHandler:
	push af
    ld a, (_RAM_C02D_PauseFlag)
    cpl
    ld (_RAM_C02D_PauseFlag), a
	pop af
	retn

_LABEL_71_EntryPoint:
	call _LABEL_42_MutePSG
  ; Detect RAM size for SG-1000 easter egg
	ld a, $AA
	ld (_RAM_D000_), a
	ld a, $55
	ld (_RAM_C000_GameState), a
	ld a, (_RAM_D000_)
	cp $55
	jp z, _LABEL_7F1D_SG1000EasterEgg
  ; Blank RAM
	ld hl, _RAM_C000_GameState
	ld de, _RAM_C000_GameState + 1
	ld bc, $1FFF
	ld (hl), l
	ldir
  ; Load line interrupt handler to RAM
	ld hl, _LABEL_37E_LineInterruptHandler	; Loading Code into RAM
	ld de, _RAM_C4D0_LineInterruptHandlerCode
	ld bc, _sizeof__LABEL_37E_LineInterruptHandler ; $002A
	ldir
  ; Mark III PPI test
	ld a, $92
	out (_PORT_DF_), a
	xor a
	out (_PORT_DE_), a
	in a, (_PORT_DE_)
	ld (_RAM_C4C4_DoNotUsePPI), a
  
	call _LABEL_7FE_Delay
	
  call _LABEL_6F3_
	ld a, $04
	ld (_RAM_C000_GameState), a
	ld a, $FF
	ld (_RAM_C015_HaveDoneColdStart), a
	ld a, $00
	ld (_RAM_C4C0_Level), a
_LABEL_BE_:
	call _LABEL_6CC_TurnScreenOff
	call _LABEL_42_MutePSG
  ; Blank game RAM, saving the high score and this flag
	ld a, (_RAM_C015_HaveDoneColdStart)
	push af
    ld hl, (_RAM_C004_Score_BCD)
    push hl
      ld a, (_RAM_C004_Score_BCD+2)
      ld hl, _RAM_C001_Buttons
      ld de, _RAM_C001_Buttons + 1
      ld bc, $04BE
      ld (hl), $00
      ldir
      ld hl, _RAM_C500_HScrollValues
      ld de, _RAM_C500_HScrollValues + 1
      ld bc, $01FF
      ld (hl), l
      ldir
    pop hl
    ld (_RAM_C004_Score_BCD), hl
    ld (_RAM_C004_Score_BCD+2), a
	pop af
	ld (_RAM_C015_HaveDoneColdStart), a

	call _LABEL_4131_InitialiseLow10VoiceData
	call _LABEL_3A8_SplashAndTitleScreen
	call _LABEL_29A_InitializeGameplay
	di
	call _LABEL_6CC_TurnScreenOff
	call _LABEL_67F_BlankTilemap_Palette1
	call _LABEL_9D5_DrawRoad
	call _LABEL_3532_DrawSkyTilemap
	xor a
	call _LABEL_3D77_LoadStagePalettes
_LABEL_10D_:
	ld a, (_RAM_C010_Course)
	add a, $31 ; "1"
	ld de, $7838
	call _LABEL_24FC_WriteAToVRAMDE
	ld hl, $0004
	ld (_RAM_C060_LeftDistanceBCD), hl
	ld hl, $0000
	ld (_RAM_C31A_SpeedMiddle), hl
	xor a
	ld (_RAM_C300_Player + 1), a
	ld (_RAM_C011_CourseDataIndex), a
	ld (_RAM_C2F2_), a
	ld bc, $7680
	call _LABEL_63F_SetVDPRegisterCToB
	ld a, (_RAM_C000_GameState)
	and $04
	jr nz, +
	call _LABEL_3659_DrawStartLights
	call _LABEL_6D7_TurnScreenOn
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	call _LABEL_2509_
-:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	ld a, (_RAM_C015_HaveDoneColdStart)
	or a
	jp nz, _LABEL_BE_
	ld a, (_RAM_C049_StartLightPhase)
	or a
	jr nz, -
+:
	call _LABEL_6D7_TurnScreenOn
	ld hl, _LABEL_4111_SoundFunction_Engine
	ld (_RAM_C101_SoundFunctionPointer), hl
	ld a, $81 ; engine sounds
	ld (_RAM_C100_SoundTrigger), a
_LABEL_161_:
	rst $30	; _LABEL_30_WaitForVBlank
	ld a, (_RAM_C000_GameState)
	and $04
	jr z, +
	ld a, (_RAM_C00D_TimeLeft)
	cp $13
	jr nc, ++
	ld a, $FF
	ld (_RAM_C015_HaveDoneColdStart), a
	jr ++

+:
	ld a, (_RAM_C02D_PauseFlag)
	or a
	jp nz, _LABEL_53_
++:
	ld a, (_RAM_C015_HaveDoneColdStart)
	or a
	jp nz, _LABEL_BE_
	call _LABEL_13A4_
	call _LABEL_2509_
	call _LABEL_2F66_
	call _LABEL_3479_
	ld a, (_RAM_C000_GameState)
	bit 6, a
	jp nz, _LABEL_3E16_
	bit 5, a
	jp nz, _LABEL_3F87_
	jr _LABEL_161_

_LABEL_1A0_VBlankHandler:
	push bc
	push de
	push hl
	push ix
	push iy
	exx
	ex af, af'
	push af
	push bc
	push de
	push hl
    call _LABEL_37F6_MaybeSlowLoadSceneryTiles
    call _LABEL_3870_MaybeReloadBikeSprites
    call _LABEL_3843_MaybeReloadBikeSprites
    call _LABEL_26D_UpdateSpriteTable
    ld a, (_RAM_C05B_)
    neg
    ld b, a
    ld c, $88
    call _LABEL_63F_SetVDPRegisterCToB
    ld bc, $2F8A ; Line interrupt at $2f, duplicated later?
    call _LABEL_63F_SetVDPRegisterCToB
    ld a, (_RAM_C000_GameState)
    or a
    jp p, _LABEL_237_ ; Skip next section if high bit is set
    and $04
    jr nz, + ; bit 2 set -> can't pause
    ld a, (_RAM_C02D_PauseFlag)
    or a
    jp nz, _LABEL_24E_EndOfVBlank ; Skip next section if paused
+:
    call _LABEL_38A2_UpdateDistance
    call _LABEL_2446_UpdateSpeedDisplay
    call _LABEL_2475_UpdateTimeLeft
    call _LABEL_3686_UpdateStartLights
    call _LABEL_373C_UpdateGearDisplay
    ld hl, _RAM_C078_MessageFlashFrameTimer
    ld a, (hl)
    or a
    jp z, _LABEL_21F_ ; no message

    cp $14
    jr nz, +
    ; $14 -> 
    ld a, (_RAM_C007_StageNumber)
    add a, $05 ; Offset of stage text from stage number
    ld (_RAM_C064_TextTrigger), a
    ld de, _LABEL_40E4_SoundFunction_GoSign
    ld (_RAM_C101_SoundFunctionPointer), de
+:
    dec (hl)
    jr nz, _LABEL_21F_
    ; Zero -> blank
    ld a, $0A ; 27 spaces
    ld (_RAM_C064_TextTrigger), a
    ld hl, _LABEL_40E4_SoundFunction_GoSign
    ld (_RAM_C101_SoundFunctionPointer), hl
    ld hl, _RAM_C079_MessageFlashCounter
    dec (hl)
    jr z, _LABEL_21F_
    ld a, $28
    ld (_RAM_C078_MessageFlashFrameTimer), a

_LABEL_21F_:
    call _LABEL_3E4B_MaybeDrawText
    call _LABEL_3604_DrawScore
    call _LABEL_3777_UpdateLeftDistanceDisplay
    call _LABEL_1322_DrawSpeed
    call _LABEL_3D6B_LoadStagePalette
    call _LABEL_12E1_UpdateRoadCurve
    call _LABEL_30FB_PatchRoadTilemap
    jp +

_LABEL_237_:
    or a
    jr nz, +
    ; Draw stage number
    ld hl, $7C24
    rst $18	; VDPAddressToHL
    ld a, (_RAM_C4C0_Level)
    add a, '1' ; $31
    out (Port_VDPData), a
+:
    call _LABEL_790_ReadControls
    ld (_RAM_C001_Buttons), a
    call _LABEL_404F_SoundUpdate
_LABEL_24E_EndOfVBlank:
    ld a, $01
    ld (_RAM_C002_VBlankComplete), a
    ld bc, $2F8A ; Set line interrupt counter to $2f
    call _LABEL_63F_SetVDPRegisterCToB
    ld hl, _RAM_C073_VBlankCounter
    inc (hl)
	pop hl
	pop de
	pop bc
	pop af
	ex af, af'
	exx
	pop iy
	pop ix
	pop hl
	pop de
	pop bc
	pop af
	ei
	ret

_LABEL_26D_UpdateSpriteTable:
	ld hl, _RAM_C045_
	ld a, (hl)
	or a
	ret z
	ld (hl), $00
	ld hl, $7F15 ; 15th sprite Y
	rst $18	; VDPAddressToHL
	ld hl, _RAM_C43F_SpriteYs
	ld bc, $2B00 | Port_VDPData
-:
	outi
	inc hl
	inc hl
	jp nz, -
	ld hl, $7FAA ; 15th sprite XN
	rst $18	; VDPAddressToHL
	ld hl, _RAM_C440_SpriteXNs
	ld b, $56
-:
	outi
	nop
	nop
	outi
	inc hl
	jp nz, -
	ret

_LABEL_29A_InitializeGameplay:
	ld ix, _RAM_C000_GameState
	ld (ix+31), $10 ; $c01f
	ld (ix+24), $01 ; $c018
	ld (ix+32), $01 ; $c020
	ld (ix+12), $3C ; _RAM_C00C_TimeLeftFrameCounter = 60
	ld (ix+13), $3C ; _RAM_C00D_TimeLeft = 60
	ld (ix+116), $3C ; _RAM_C074_TimePerStage = 60
	ld (ix+42), $80 ; _RAM_C02A_SpeedCopy
	ld (ix+19), $54 ; _RAM_C013_
	ld (ix+71), $04 ; $c047
	ld (ix+38), $01 ; _RAM_C026_
	ld a, $01
	ld (_RAM_C300_Player), a
	ld hl, _DATA_39A9_Stage1Background
	ld (_RAM_C04D_BackgroundDataPointer), hl
	ld hl, $0020
	ld (_RAM_C05C_), hl
	ld a, $14
	ld (_RAM_C044_), a
	ld a, $FF
	ld (_RAM_C071_), a
	ld (_RAM_C067_), a
	ld d, $02
	ld c, $F8
	ld hl, _RAM_C400_
--:
	ld a, $0F
	ld b, $0B
-:
	ld (hl), a
	inc hl
	ld (hl), c
	inc hl
	ld (hl), $00
	inc hl
	add a, $10
	djnz -
	ld c, $F0
	dec d
	jr nz, --
	call _LABEL_73F_
	ld hl, _DATA_3D9A_InGameBasePalette
	ld de, $C000 ; Palette
	ld bc, _sizeof__DATA_3D9A_InGameBasePalette ; $0020
	call _LABEL_654_LdirToVDP
	ld hl, $7F00
	call VDPAddressToHL
	ld hl, _RAM_C400_
	ld bc, $1600 | Port_VDPData
-:
	outi
	inc hl
	inc hl
	jp nz, -
	ld hl, $7F80
	call VDPAddressToHL
	ld hl, _RAM_C400_+1
	ld b, $2C
-:
	outi
	push af
	pop af
	outi
	inc hl
	jp nz, -
	ld a, (_RAM_C000_GameState)
	and $04
	jp nz, +
  ; Zero high score
	xor a
	ld hl, _RAM_C004_Score_BCD
	ld (hl), a
	inc hl
	ld (hl), a
	inc hl
	ld (hl), a
	jp _LABEL_6D7_TurnScreenOn

+:
	ld a, r
	and $07
	ld (_RAM_C010_Course), a
	ld a, (_RAM_C4C6_)
	ld (_RAM_C007_StageNumber), a
	ld (_RAM_C04B_BackgroundIndex), a
	ld e, a
	ld d, $00
	ld hl, _DATA_399D_BackgroundsTable
	add hl, de
	add hl, de
	ld e, (hl)
	inc hl
	ld d, (hl)
	ex de, hl
	ld (_RAM_C04D_BackgroundDataPointer), hl
	inc a
	cp $04
	jr c, +
	xor a
+:
	ld (_RAM_C4C6_), a
	call _LABEL_6D7_TurnScreenOn
	ld a, $0B
	ld (_RAM_C068_RoadsideSceneryLoadIndex), a
	ld (_RAM_C072_), a
	ret

; Executed in RAM at 4d0
_LABEL_37E_LineInterruptHandler:
    in a, (Port_VCounter)
    cp $5F
    jr c,+ ; line < $5f
    ld ($C4DA), a
; Executed in RAM at $c4d9
    ld a, (_RAM_C500_HScrollValues) ; self-modified in the previous opcode, this is ld a, ($c500 + line number)
    out (Port_VDPAddress), a
    ld a, $88 ; H scroll
    out (Port_VDPAddress), a
	pop af
	ei
	ret

; Executed in RAM at 4e5
+:  ld a, (_RAM_C051_XScroll_BackgroundScenery)
    neg
    out (Port_VDPAddress), a
    ld a, $88 ; -> H scroll
    out (Port_VDPAddress), a
    xor a
    out (Port_VDPAddress), a
    ld a, $8A ; Zero the line interrupt register
    out (Port_VDPAddress), a
	pop af
	ei
	ret

_LABEL_3A8_SplashAndTitleScreen:
	di
	ld de, $C000
	ld hl, _DATA_3DBA_TitleScreenPalette
	ld b, $20
	call WriteDataToVDP
	call _LABEL_6B5_AllSpritesOffscreen
	ld hl, $6C00
	ld de, _DATA_7589_TitleScreenTiles
	ld a, $00
	ex af, af'
	call _LABEL_80B_DecompressTiles

	ld hl, _RAM_C000_GameState
	ld a, (hl)
	bit 2, a
	jr z, +
; Show Mark III logo
	ld a, (_RAM_C015_HaveDoneColdStart)
	or a
	jp p, +
	ld a, (_RAM_C4C5_TitleScreenShortLoopCounter)
	or a
	jr nz, +
	ld (hl), $01
	call _LABEL_69A_BlankTilemap_Palette2
	ld hl, $7ACC
	ld de, _DATA_5FD_Tilemap_MarkIIILogo
	ld bc, $1302 ; 19x2
	call _LABEL_3708_EmitTilemapRectangle
	call _LABEL_6D7_TurnScreenOn
	ei
	ld b, $B4 ; Frames to wait
-:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	ld a, (_RAM_C001_Buttons)
	cpl
	ld c, a
	ld a, (_RAM_C01A_Buttons_PreviousFrame)
	and c
	and $30
	jr nz, +
	djnz -
  
+:
	ld hl, _RAM_C000_GameState
	xor a
	ld (hl), a
	ld (_RAM_C015_HaveDoneColdStart), a
	call _LABEL_6CC_TurnScreenOff
	di
	call _LABEL_69A_BlankTilemap_Palette2
	ld hl, _DATA_4D8_TitleScreenText
	ld b, $09
-:
	ld e, (hl) ; Read data to de, hl
	inc hl
	ld d, (hl)
	inc hl
	ld a, (hl)
	inc hl
	ld c, (hl)
	inc hl
	push hl
    ld l, a
    ld h, c
    call _LABEL_62F_DrawNullTerminatedTilemap
	pop hl
	djnz -
  ; Logo...
	ld hl, $78CA
	ld de, _DATA_55D_Tilemap_HangOnLogo
	ld bc, $1408 ; 20x8
	call _LABEL_3708_EmitTilemapRectangle
  ; High score...
	ld hl, $7CA2
	call VDPAddressToHL
	ld hl, _RAM_C4C1_HighScore_BCD
	call _LABEL_3615_DrawBCDThreeBytes
  
	xor a
	ld (_RAM_C051_XScroll_BackgroundScenery), a
	ld (_RAM_C05A_), a
	call _LABEL_6D7_TurnScreenOn
	ei
-:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	ld a, (_RAM_C001_Buttons)
	cpl
	and $30
	jr nz, -
	ld de, $00B4
	ld hl, _RAM_C4C5_TitleScreenShortLoopCounter
	dec (hl)
	jp p, +
	ld (hl), $00
	ld de, $01B8
	ld a, $8F ; title screen music
	ld (_RAM_C100_SoundTrigger), a
+:
	ld (_RAM_C023_TitleScreenTimeout), de
_LABEL_468_:
	ld a, $1E
	ld (_RAM_C022_TitleScreenUpDownRepeatCounter), a
	ld hl, (_RAM_C023_TitleScreenTimeout)
	ld de, $00F0
	or a
	sbc hl, de
	jr nc, _LABEL_47C_TitleScreenLoop
	ld (_RAM_C023_TitleScreenTimeout), de
_LABEL_47C_TitleScreenLoop:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	ld hl, _RAM_C4C0_Level
	ld a, (_RAM_C001_Buttons)
	cpl
	and $33 ; Up, down, 1, 2
	jr nz, +
  ; Holding buttons makes the title screen timeout stop...
	ld hl, (_RAM_C023_TitleScreenTimeout)
	dec hl
	ld (_RAM_C023_TitleScreenTimeout), hl
	ld a, h
	or l
	jr nz, _LABEL_47C_TitleScreenLoop
	ld a, $84
	jr +++

+:
	ld c, a
	and $30 ; 1, 2
	jr nz, ++
  ; Up, down
  ; Check for a change
	ld a, (_RAM_C01A_Buttons_PreviousFrame)
	cpl
	and $03
	cp c
	jr nz, +
  ; Buttons held, update the repeat counter
	ld a, (_RAM_C022_TitleScreenUpDownRepeatCounter)
	dec a
	ld (_RAM_C022_TitleScreenUpDownRepeatCounter), a
	jr nz, _LABEL_47C_TitleScreenLoop
+:
	bit 0, c ; Up
	jr nz, +
	bit 1, c ; Down
	jr z, _LABEL_468_
  ; Down pressed
	inc (hl)
	ld a, (hl)
	cp $03 ; Loop 0, 1, 2, 0
	jr nz, _LABEL_468_
	ld (hl), $00
	jr _LABEL_468_

+:; Up pressed
	dec (hl)
	jp p, _LABEL_468_
	ld (hl), $02 ; Loop 2, 1, 0, 2
	jr _LABEL_468_

++:; 1, 2 pressed
	ld a, $80
+++:
	ld b, a
	xor a ; Stop music
	ld (_RAM_C100_SoundTrigger), a
	ld (_RAM_C015_HaveDoneColdStart), a
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	ld a, b
	ld (_RAM_C000_GameState), a
	ret

.asciitable
; Yellow letters/numbers only
  map ' '     = $20
  map '0' to '9' = $30
  ;map '1'     = $2e
  ;map '2'     = $2f
  map '!'     = $3a
  map '-'     = $3b
  ;map '3'     = $3c
  ;map '4'     = $40
  map 'A' to 'P' = $41
  map 'R' to 'Y' = $52
  map 's'     = $5a
  map 't'     = $5b
  map 'n'     = $5c
  map 'd'     = $5d
  map 'r'     = $5e
  map 'h'     = $5f
.enda

; Data from 4D8 to 55C (133 bytes)
_DATA_4D8_TitleScreenText:
.dw _DATA_4fc_, $7b8e
.dw _DATA_50F_, $7C18
.dw _DATA_516_, $7C90
.dw _DATA_520_, $7D06
.dw _DATA_550_, $7D30
.dw _DATA_536_, $7D82
.dw _DATA_550_, $7DB4
.dw _DATA_556_, $78F2
.dw _DATA_55A_, $7CAE
_DATA_4fc_: .asc 9, "PUSH START BUTTON", 0
_DATA_50F_: .asc 9, "LEVEL", 0
_DATA_516_: .asc 9, "HI-SCORE", 0
_DATA_520_: .asc 9, "ORIGINAL GAME ", $AE, " ", $AF, $B0, $B1, $B2, 0
_DATA_536_: .asc 9, "REPROGRAMMED GAME ", $AE, " ", $AF, $B0, $B1, $B2, 0
_DATA_550_: .asc 1, "1985", 0
_DATA_556_: .asc 1, $B3, $B4, 0 ; "TM" on logo
_DATA_55A_: .asc 9, "0", 0 ; High score trailing digit

; Data from 55D to 5FC (160 bytes)
_DATA_55D_Tilemap_HangOnLogo:
.db $20, $60, $61, $20, $62, $61, $20, $60, $61, $20, $62, $61, $20, $20, $20, $62, $61, $20, $60, $61
.db $63, $64, $65, $62, $66, $67, $68, $69, $65, $62, $66, $6A, $20, $20, $62, $66, $67, $68, $69, $65
.db $6B, $6C, $6D, $6B, $6E, $6F, $6B, $70, $6D, $6B, $71, $72, $20, $20, $6B, $73, $6F, $6B, $70, $6D
.db $74, $75, $76, $74, $77, $78, $74, $79, $6D, $74, $7A, $7B, $62, $61, $74, $7C, $6D, $74, $79, $6D
.db $74, $7D, $7E, $74, $7F, $6F, $74, $80, $81, $74, $82, $83, $6B, $6A, $74, $84, $6D, $74, $80, $81
.db $74, $84, $6D, $74, $7C, $6D, $74, $85, $81, $74, $86, $87, $88, $89, $74, $8A, $87, $74, $85, $81
.db $74, $8B, $8C, $74, $8B, $8C, $74, $8D, $8E, $74, $8F, $8E, $20, $20, $74, $8F, $8E, $74, $8D, $8E
.db $90, $91, $20, $90, $91, $20, $90, $91, $20, $90, $8E, $20, $20, $20, $90, $8E, $20, $90, $91, $20

; Data from 5FD to 622 (38 bytes)
_DATA_5FD_Tilemap_MarkIIILogo:
.db $92, $93, $92, $93, $92, $93, $94, $95, $20, $96, $97, $94, $95, $98, $99, $9A, $9B, $9C, $9D
.db $9E, $9F, $A0, $A1, $A2, $A3, $A4, $A5, $20, $A6, $A7, $A4, $A5, $A8, $A9, $AA, $AB, $AC, $AD

_LABEL_623_Multiply:
  ; Inputs: h, e
  ; Output: hl = h * e
	ld d, $00
	ld l, d
	ld b, 8 ; bits
-:
	add hl, hl
	jr nc, +
	add hl, de
+:
	djnz -
	ret

_LABEL_62F_DrawNullTerminatedTilemap:
  ; HL = VRAM address
  ; DE = pointer to data
  ; Data is high byte followed by zero-terminated low bytes
  ; Used for title screen text and also drawing the sky in-game
	rst $18	; VDPAddressToHL
	ld a, (de)
	ld c, a
-:
	inc de
	ld a, (de)
	or a
	ret z
	out (Port_VDPData), a
	ld a, c
	ex (sp), hl
	ex (sp), hl
	out (Port_VDPData), a
	jr -

_LABEL_63F_SetVDPRegisterCToB:
	ld a, b
	out (Port_VDPAddress), a
	ld a, c
	out (Port_VDPAddress), a
	ret

_LABEL_646_WriteAToVDPAtHL:
	push af
	rst $18	; VDPAddressToHL
	ex (sp), hl
	ex (sp), hl
	pop af
	out (Port_VDPData), a
	ret

_ReadAFromVDPAtHL:
	rst $18	; VDPAddressToHL
	ex (sp), hl
	ex (sp), hl
	in a, (Port_VDPData)
	ret

_LABEL_654_LdirToVDP:
	ex de, hl
	rst $18	; VDPAddressToHL
	ex (sp), hl
	ex (sp), hl
-:
	ld a, (de)
	out (Port_VDPData), a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, -
	ret

_LABEL_662_LdirFromVDP:
	rst $18	; VDPAddressToHL
	ex (sp), hl
	ex (sp), hl
-:
	in a, (Port_VDPData)
	ld (de), a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, -
	ret

_LABEL_66F_LdirVRAMToVRAM:
  ; Copy bc bytes from VRAM address HL to DE
-:call _ReadAFromVDPAtHL
	ex de, hl
	call _LABEL_646_WriteAToVDPAtHL
	ex de, hl
	inc hl
	inc de
	dec bc
	ld a, b
	or c
	jr nz, -
	ret

_LABEL_67F_BlankTilemap_Palette1:
	ld hl, $7800 ; Tilemap address
	ld bc, $0300 ; Tilemap size
	push de
    rst $18	; VDPAddressToHL
-:
    ex (sp), hl
    ex (sp), hl
    ld a, $20 ; Blank
    out (Port_VDPData), a
    ex (sp), hl
    ex (sp), hl
    ld a, $01 ; High tiles
    out (Port_VDPData), a
    dec bc
    ld a, b
    or c
    jr nz, -
	pop de
	ret

_LABEL_69A_BlankTilemap_Palette2:
  ; Same as above but the sprite palette bit is set
	ld hl, $7800
	ld bc, $0300
	push de
    rst $18	; VDPAddressToHL
-:
    ex (sp), hl
    ex (sp), hl
    ld a, $20 ; Blank
    out (Port_VDPData), a
    ex (sp), hl
    ex (sp), hl
    ld a, $09 ; High tiles, sprite palette
    out (Port_VDPData), a
    dec bc
    ld a, b
    or c
    jr nz, -
	pop de
	ret

_LABEL_6B5_AllSpritesOffscreen:
	ld hl, $7F00 ; Sprite table Ys
	ld bc, $0040 ; Count
	ld a, $EF ; Offscreen
_LABEL_6BD_FillVRAM:
; Sets bc bytes from hl to value a
	push de
    ld d, a
    rst $18	; VDPAddressToHL
    ex (sp), hl
    ex (sp), hl
-:
    ld a, d
    out (Port_VDPData), a
    dec bc
    ld a, b
    or c
    jr nz, -
	pop de
	ret

_LABEL_6CC_TurnScreenOff:
	push af
	ld a, $82
	out (Port_VDPAddress), a
	ld a, $81
	out (Port_VDPAddress), a
	pop af
	ret

_LABEL_6D7_TurnScreenOn:
	push af
	ld a, $E2
	out (Port_VDPAddress), a
	ld a, $81
	out (Port_VDPAddress), a
	pop af
	ret

_SetVDPRegisters:
	ld hl, _DATA_785_VDPRegisterData
	ld c, $80
	ld e, $0B
-:
	ld b, (hl)
	call _LABEL_63F_SetVDPRegisterCToB
	inc hl
	inc c
	dec e
	jr nz, -
	ret

_LABEL_6F3_:
	di
	in a, (Port_VDPStatus)
	call _SetVDPRegisters
  ; Load title screen palette
	ld hl, _DATA_3DBA_TitleScreenPalette
	ld de, $C000
	ld b, $20
	rst $20	; WriteDataToVDP
  ; Clear all VRAM to zero
	ld hl, $4000
	ld bc, $4000
	xor a
	call _LABEL_6BD_FillVRAM
  ; Load tiles to VRAM
	ld de, _DATA_5F03_InGameTiles2
	ld hl, $4000
	ld a, $00
	ex af, af'
	call _LABEL_80B_DecompressTiles
  ; The next tile set goes to RAM...
	ld de, _DATA_6A48_InGameTiles3
	ld hl, _RAM_C700_RAMTiles ; Decompress to RAM
	ld a, $FF
	ex af, af'
	call _LABEL_80B_DecompressTiles
  ; Next we flip the bike sprites
	call _LABEL_842_ReverseFlipAndEmitTiles
  ; Now we load the 6 tiles from $0400 = the GO! sign to RAM as a backup
	ld hl, $0400
	ld de, _RAM_D7E0_GoSignTiles
	ld bc, 6*32 ; $00C0
	call _LABEL_662_LdirFromVDP
  ; And 56 from $0cc0 = main bike sprites, which get replaced by an explosion
	ld hl, $0CC0
	ld de, _RAM_D8A0_BikeSpriteTiles
	ld bc, 56*32 ; $0700
	call _LABEL_662_LdirFromVDP
_LABEL_73F_:
	di
	call _LABEL_6CC_TurnScreenOff
	ld hl, $6000
	ld de, _DATA_4FE3_InGameTiles1
	ld a, $00
	ex af, af'
	call _LABEL_80B_DecompressTiles
  ; Move the tiles in the tilemap area forwards
	ld hl, $3800
	ld de, $7E00
	ld bc, $0200
	call _LABEL_66F_LdirVRAMToVRAM
  ; Move the tiles in the sprite table Y area forwards
	ld hl, $3F00
	ld de, $7F40
	ld bc, $0040
	call _LABEL_66F_LdirVRAMToVRAM
  ; Load the scenery tiles to VRAM
	ld hl, _RAM_C700_RAMTiles
	ld de, $5D40
	ld bc, $02C0
	call _LABEL_654_LdirToVDP
  ; And bike sprites
	ld hl, _RAM_D8A0_BikeSpriteTiles
	ld de, $4CC0
	ld bc, $0700
	call _LABEL_654_LdirToVDP
  ; Blank stuff
	call _LABEL_67F_BlankTilemap_Palette1
	jp _LABEL_6B5_AllSpritesOffscreen

; Data from 785 to 78F (11 bytes)
_DATA_785_VDPRegisterData:
.db $66, $82, $FF, $FF, $FF, $FF, $FB, $0C, $00, $00, $FF

_LABEL_790_ReadControls:
  ; Copy to previous frame
	ld a, (_RAM_C001_Buttons)
	ld (_RAM_C01A_Buttons_PreviousFrame), a
	ld a, (_RAM_C4C4_DoNotUsePPI)
	or a
	jr nz, _LABEL_7E8_ReadControlsWithoutPPI
	ld a, $07
	out (_PORT_DE_), a
	in a, (Port_IOPort1)
	ld c, a
	ld a, $02
	out (_PORT_DE_), a
	in a, (Port_IOPort1)
	bit 4, a
	jr nz, +
	res 4, c
+:
	ld a, $03
	out (_PORT_DE_), a
	in a, (Port_IOPort1)
	bit 4, a
	jr nz, +
	res 5, c
+:
	ld a, $04
	out (_PORT_DE_), a
	in a, (Port_IOPort1)
	bit 5, a
	jr nz, +
	res 1, c
+:
	ld a, $05
	out (_PORT_DE_), a
	in a, (Port_IOPort1)
	bit 5, a
	jr nz, +
	res 2, c
+:
	ld a, $06
	out (_PORT_DE_), a
	in a, (Port_IOPort1)
	bit 5, a
	jr nz, +
	res 3, c
+:
	bit 6, a
	jr nz, +
	res 0, c
+:
	ld a, c
	jr +

_LABEL_7E8_ReadControlsWithoutPPI:
	in a, (Port_IOPort1)
+:
	ld hl, _RAM_C000_GameState
	bit 2, (hl)
	ret z
	cpl
	and $30
	jp z, _LABEL_4F15_DemoControls
	ld hl, _RAM_C015_HaveDoneColdStart
	ld (hl), $01
	ld a, $FF
	ret

_LABEL_7FE_Delay:
  ; Just busy-waits a bit of time
	ld b, $03
--:
	ld de, $0000
-:
	dec de
	ld a, d
	or e
	jr nz, -
	djnz --
	ret

_LABEL_80B_DecompressTiles:
	ld b, $04 ; bitplanes
-:
	push bc
	push hl
	call _LABEL_818_bitplane
	pop hl
	inc hl
	pop bc
	djnz -
	ret

_LABEL_818_bitplane:
	ld a, (de)
	inc de
	or a
	ret z
	ld c, a
	and $7F
	ld b, a
-:
	ld a, (de)
	ex af, af'
	or a
	jr nz, +
	ex af, af'
	call _LABEL_646_WriteAToVDPAtHL
	jr ++

+:
	ex af, af'
	ld (hl), a
++:
	bit 7, c
	jr z, +
	inc de
+:
	inc hl
	inc hl
	inc hl
	inc hl
	djnz -
	bit 7, c
	jr nz, _LABEL_818_bitplane
	inc de
	jr _LABEL_818_bitplane

; Data from 83F to 841 (3 bytes)
.db "REV" ; Label for the next function!?!

_LABEL_842_ReverseFlipAndEmitTiles:
	ld hl, $04C0
	ld de, $5D00
	ld b, $31
-:
	push bc
    push hl
      push de
        ld de, _RAM_C680_TileFlippingBuffer
        ld bc, 64 ; $0040
        call _LABEL_662_LdirFromVDP
        call +
      pop de
      push de
        ld hl, _RAM_C680_TileFlippingBuffer
        ld bc, 64 ; $0040
        call _LABEL_654_LdirToVDP
      pop de
      ld hl, -64 ; $FFC0
      add hl, de
      ex de, hl
    pop hl
    ld bc, $0040
    add hl, bc
	pop bc
	djnz -
	ret

+:
	push bc
	push hl
    ld b, $40
    ld hl, _RAM_C680_TileFlippingBuffer
--:
    push bc
      ld a, (hl)
      ld b, 8 ; bits
      ; Rotate right out of a and left into c
      ; Could be -6ster with a LUT?
-:    rrca
      rl c
      djnz -
      ld (hl), c
    pop bc
    inc hl
    djnz --
	pop hl
	pop bc
	ret

; Data from 88B to 88B (1 bytes)
.db $01

; Data from 88C to 955 (202 bytes)
_DATA_88C_Road:
.dsb 13, $01
.db $02, $03, $04
.dsb 13, $05
.db $06, $07, $20, $08
.dsb 12, $00
.db $09, $0A, $20, $20, $0B
.dsb 11, $00
.db $0C, $0D, $20, $20, $20, $0E
.dsb 10, $00
.db $0F, $10, $20, $20, $20, $20, $11
.dsb 9, $00
.db $12, $13, $20, $20, $20, $20, $20, $14, $00, $00, $00, $00, $00, $00, $00, $15
.db $16, $17, $20, $20, $20, $20, $20, $20, $18, $00, $00, $00, $00, $00, $00, $19
.db $1A, $1B, $20, $20, $20, $20, $20, $20, $20, $1C, $00, $00, $00, $00, $00, $1D
.db $1E, $1F, $20, $20, $20, $20, $20, $20, $20, $20, $21, $00, $00, $00, $00, $22
.db $23, $24
.dsb 9, $20
.db $25, $00, $00, $00, $26, $27, $28
.dsb 10, $20
.db $29, $00, $00, $2A, $2B, $2C
.dsb 11, $20
.db $2D

; Data from 957 to 9D4 (126 bytes)
_DATA_957_HUDTilemap:
.dw $0953, $0943, $094F, $0952, $0945, $0920, $0920, $0920, $0920, $0920, $0930, $0930, $093D, $0966, $093E, $0B3D, $0972, $096C, $096D, $0920, $0943, $094F, $0955, $0952, $0953, $0945, $0920, $0930, $0920, $0973, $0973, $0973, $0953
.dw $0950, $0945, $0945, $0944, $0920, $0930, $0930, $0930, $0969, $096A, $096B, $0D3D, $093F, $093F, $0F3D, $0D72, $096E, $096F, $0920, $094C, $0945, $0946, $0954, $0920, $0930, $0930, $0930, $0920, $0973, $0973

_LABEL_9D5_DrawRoad:
	ld hl, $7B00 ; VRAM destination
	ld de, _DATA_88C_Road
	ld c, $0C ; Rows
--:
	rst $18	; VDPAddressToHL
	ld b, $10 ; Columns
-:
	ld a, (de)
	out (Port_VDPData), a
	ex (sp), hl
	ex (sp), hl
	ld a, $01
	out (Port_VDPData), a
	ex (sp), hl
	ex (sp), hl
	inc de
	djnz -
	inc de
	push de
	ld de, $0040
	add hl, de
	pop de
	dec c
	jr nz, --
  ; Repeat but now it's mirrored for the other side
	ld hl, $7DDE
	ld de, _DATA_957_HUDTilemap-1
	ld c, $0C
--:
	rst $18	; VDPAddressToHL
	ld b, $11
-:
	ld a, (de)
	out (Port_VDPData), a
	ex (sp), hl
	ex (sp), hl
	ld a, $03
	out (Port_VDPData), a
	ex (sp), hl
	ex (sp), hl
	dec de
	djnz -
	push de
	ld de, $FFC0
	add hl, de
	pop de
	dec c
	jr nz, --
	ld hl, _DATA_957_HUDTilemap
	ld de, $7802
	ld b, $7E
	call WriteDataToVDP
	ret

; 1st entry of Jump Table from 25B0 (indexed by _RAM_C320_)
_LABEL_A26_:
	ld a, (_RAM_C300_Player + 1)
	bit 7, a
	jr nz, +
	bit 6, a
	jp nz, _LABEL_F18_
	ld de, _RAM_C300_Player + 1
	ld hl, _DATA_1014_
	ld bc, $001F
	ldir
	ret

+:
	ld a, (_RAM_C001_Buttons)
	ld (_RAM_C316_PlayerControls), a
	ld a, (_RAM_C000_GameState)
	bit 5, a
	jp nz, _LABEL_F55_
	bit 6, a
	jr z, +
	ld (ix+1), $80
	ld (ix+10), $03
	ret

+:
	ld a, (_RAM_C00D_TimeLeft)
	or a
	jr nz, +
	set 5, (ix+22)
	res 4, (ix+22)
+:
	ld (ix+1), $80
	ld a, (_RAM_C309_)
	or a
	jr z, +
	ld (ix+31), $FF
	ld (ix+9), $00
+:
	ld a, (_RAM_C318_Gear) ; 0..2
	sub $01
	jr c, ++
	jr z, +
  ; TOP gear
	ld de, _DATA_1033_Acceleration_TopGear
	ld bc, $FED3 ; -301 -> 300 top speed
	jr +++

+: ; Middle gear
	ld de, _DATA_108D_Acceleration_MiddleGear
	ld bc, $FF32 ; -206 -> 205 top speed
	jr +++

++: ; LOW gear
	ld de, _DATA_10E7_Acceleration_LowGear
	ld bc, $FF8C ; -116 -> 115 top speed
+++:
  ; de = lookup table
  ; bc = negated top speed for this gear
	ld hl, (_RAM_C31A_SpeedMiddle)
	add hl, bc ; Check for top speed
	ld bc, $FF00 ; -256
	jr c, + ; Skip if over top speed
	ld a, (_RAM_C316_PlayerControls)
	bit 5, a ; Button 2
	ld bc, $FFB4 ; -76
	jr nz, +
  ; Index by speed high two bytes (range 0..299, displayed as km/h)
	ld hl, (_RAM_C31A_SpeedMiddle)
	add hl, de
  ; Read pointed byte
	ld e, (hl)
	ld d, $00
  ; Add to speed as a 16-bit number
	ld hl, (_RAM_C319_SpeedLo)
	add hl, de
	ld (_RAM_C319_SpeedLo), hl
	ld a, (_RAM_C31B_SpeedHi)
	adc a, $00
	ld (_RAM_C31B_SpeedHi), a
	jr ++

+:
	ld hl, (_RAM_C319_SpeedLo)
	add hl, bc
	ld (_RAM_C319_SpeedLo), hl
	ld a, (_RAM_C31B_SpeedHi)
	adc a, $FF
	ld (_RAM_C31B_SpeedHi), a
	jr c, ++
	ld hl, $0000
	ld (_RAM_C31A_SpeedMiddle), hl
	ld (_RAM_C319_SpeedLo), hl
	ld (_RAM_C31C_), hl
	jr _LABEL_B39_

++:
	ld a, (_RAM_C316_PlayerControls)
	bit 4, a
	jr nz, +
	ld de, $FF34
	ld hl, (_RAM_C319_SpeedLo)
	add hl, de
	ld (_RAM_C319_SpeedLo), hl
	ld a, (_RAM_C31B_SpeedHi)
	adc a, $FF
	ld (_RAM_C31B_SpeedHi), a
	jr c, +
	ld hl, $0000
	ld (_RAM_C31A_SpeedMiddle), hl
	ld (_RAM_C319_SpeedLo), hl
	ld (_RAM_C31C_), hl
	jr _LABEL_B39_

+:
	ld hl, (_RAM_C31A_SpeedMiddle)
	srl h ; Divide by 2
	rr l
	ld a, (_RAM_C318_Gear)
	sub $01
	jr c, +
	jr z, ++
	ld de, _DATA_124A_RPM_Hi
	jr ++++

+:
	ld b, $60
	ld de, _DATA_115F_RPM_Lo
	jr +++

++:
	ld b, $8E
	ld de, _DATA_11BE_RPM_Middle
+++:
	ld a, l
	cp b
	jr c, ++++
	ld a, $3F
	jr +++++

++++:
	add hl, de
	ld a, (hl)
+++++:
	ld (_RAM_C31D_BikeRPM), a
_LABEL_B39_:
	ld a, (_RAM_C316_PlayerControls)
	cpl
	and $03
	jr z, +++
	ld b, a
	ld a, (_RAM_C317_)
	cpl
	and $03
	cp b
	jr z, +++
	dec b
	jr nz, +
	ld a, (_RAM_C318_Gear)
	or a
	jr z, +++
	dec a
	jr ++

+:
	ld a, (_RAM_C318_Gear)
	cp $02
	jr z, +++
	inc a
++:
	ld (_RAM_C318_Gear), a
	ld (ix+9), $FF
+++:
	ld hl, (_RAM_C2F5_)
	ld d, h
	ld e, l
	bit 7, h
	jr nz, +
	ld bc, $FE40
	add hl, bc
	ld b, $06
	jp c, ++
	ld h, d
	ld l, e
	ld bc, $FF00
	add hl, bc
	ld b, $05
	jp c, ++
	ex de, hl
	ld bc, $FFC0
	add hl, bc
	ld b, $04
	jp c, ++
	ld b, $00
	jr ++

+:
	ld bc, $01C0
	add hl, bc
	ld b, $01
	jr nc, ++
	ld h, d
	ld l, e
	ld bc, $0100
	add hl, bc
	ld b, $02
	jr nc, ++
	ex de, hl
	ld bc, $0040
	add hl, bc
	ld b, $03
	jr nc, ++
	ld b, $00
++:
	ld (ix+12), b
	ld a, (_RAM_C315_)
	or a
	jp nz, _LABEL_F82_
	ld a, (_RAM_C316_PlayerControls)
	bit 2, a
	jp z, _LABEL_DE7_
	bit 3, a
	jp z, _LABEL_E7B_
	ld hl, $0000
	ld (_RAM_C30E_), hl
	ld b, $00
	ld a, (_RAM_C30C_)
	or a
	jr z, ++
	cp $03
	jr z, ++
	cp $04
	jr z, ++
	jr c, +
	ld a, (_RAM_C30A_PlayerAnimationFrame)
	bit 2, a
	jr z, ++
	dec b
	jr ++

+:
	ld a, (_RAM_C30A_PlayerAnimationFrame)
	cp $03
	jr nc, ++
	dec b
++:
	ld a, b
	ld (_RAM_C308_), a
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld de, $FFF6
	add hl, de
	jr nc, _LABEL_C25_
	ld a, (_RAM_C30C_)
	or a
	jr z, _LABEL_C25_
	cp $03
	jr z, _LABEL_C25_
	cp $04
	jr z, _LABEL_C25_
	ld a, (_RAM_C30D_)
	jr nc, +
	cp $02
	jr z, _LABEL_C25_
	jr ++

+:
	dec a
	jr z, _LABEL_C25_
++:
	ld a, (_RAM_C30A_PlayerAnimationFrame)
	bit 0, a
	jr nz, _LABEL_C57_
	ld (ix+11), $00
	jr _LABEL_C57_

_LABEL_C25_:
	ld a, (_RAM_C316_PlayerControls)
	cpl
	and $0C
	jr nz, +
	ld a, (_RAM_C300_Player + 4)
	inc a
	ld (_RAM_C300_Player + 4), a
	cp $07
	jr c, _LABEL_C57_
	xor a
	ld (_RAM_C300_Player + 4), a
+:
	ld a, (_RAM_C30A_PlayerAnimationFrame)
	cp $03
	inc a
	jr c, +
	cp $05
	dec a
	dec a
	jr nc, +
	ld (ix+13), $00
	ld (ix+11), $00
	ld a, $03
+:
	ld (_RAM_C30A_PlayerAnimationFrame), a
_LABEL_C57_:
	ld a, (_RAM_C30C_)
	cp $04
	jr c, ++
	jr z, _LABEL_CB2_
	ld hl, (_RAM_C31A_SpeedMiddle)
	ex de, hl
	cp $06
	jr nz, +
	ld l, e
	ld h, d
	add hl, hl
	add hl, de
	srl h
	rr l
	ex de, hl
+:
	ld a, (_RAM_C308_)
	or a
	jr z, +
	srl d
	rr e
+:
	ld hl, (_RAM_C30E_)
	add hl, de
	ld (_RAM_C30E_), hl
	jr _LABEL_CB2_

++:
	or a
	jr z, _LABEL_CB2_
	cp $03
	jr z, _LABEL_CB2_
	ld hl, (_RAM_C31A_SpeedMiddle)
	dec a
	jr nz, +
	ld e, l
	ld d, h
	add hl, hl
	add hl, de
	srl h
	rr l
+:
	ld a, (_RAM_C308_)
	or a
	jr z, +
	srl h
	rr l
+:
	ld a, l
	cpl
	ld l, a
	ld a, h
	cpl
	ld h, a
	inc hl
	ex de, hl
	ld hl, (_RAM_C30E_)
	add hl, de
	ld (_RAM_C30E_), hl
_LABEL_CB2_:
	ld hl, (_RAM_C30E_)
	ex de, hl
	ld l, (ix+30)
	ld a, (_RAM_C013_)
	ld h, a
	add hl, de
	ld a, h
	cp $C0
	jr nc, +
	cp $A9
	jr c, ++
	ld hl, $A800
	jr ++

+:
	ld hl, $0000
++:
	ld (ix+30), l
	ld a, h
	ld (_RAM_C013_), a
	ld a, $01
	ld (_RAM_C033_), a
_LABEL_CDB_:
	ld (ix+2), $B6
	ld a, (_RAM_C013_)
	cp $12
	jr c, +
	cp $97
	jr c, _LABEL_D5D_
+:
	ld de, $FFB4
	ld a, (_RAM_C318_Gear)
	or a
	jr z, +
	sla e
	rl d
	dec a
	jr z, +
	sla e
	rl d
+:
	ld hl, (_RAM_C319_SpeedLo)
	add hl, de
	ld (_RAM_C319_SpeedLo), hl
	ld a, (_RAM_C31B_SpeedHi)
	adc a, $FF
	ld (_RAM_C31B_SpeedHi), a
	jr c, +
	ld hl, $0000
	ld (_RAM_C319_SpeedLo), hl
	ld (_RAM_C31A_SpeedMiddle), hl
	ld (_RAM_C31C_), hl
	jr _LABEL_D5D_

+:
	ld a, (_RAM_C313_)
	or a
	jr nz, +
	ld a, (_RAM_C300_Player + 2)
	sub $02
	ld (_RAM_C300_Player + 2), a
	ld a, $81
	ld (_RAM_C100_SoundTrigger), a
	ld hl, _LABEL_40B0_SoundFunction_Bump
	ld (_RAM_C101_SoundFunctionPointer), hl
	xor a
+:
	ld b, a
	ld d, $07
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld a, h
	or a
	jr nz, +
	ld a, l
	cp $3C
	jr nc, +
	ld d, $0A
	cp $1E
	jr nc, +
	ld d, $0F
	cp $0D
	jr nc, +
	ld d, $17
+:
	ld a, b
	inc a
	cp d
	jr c, +
	xor a
+:
	ld (_RAM_C313_), a
_LABEL_D5D_:
	ld a, (ix+21)
	or a
	jr nz, _LABEL_DB0_
	ld a, (_RAM_C30C_)
	or a
	jp z, _LABEL_DB0_
	cp $03
	jp z, _LABEL_DB0_
	cp $04
	jp z, _LABEL_DB0_
	ld de, $FEE3
	cp $02
	jr z, +
	cp $05
	jr z, +
	ld de, $FF08
+:
	ld hl, (_RAM_C31A_SpeedMiddle)
	add hl, de
	jp nc, _LABEL_DB0_
	cp $04
	ld a, (_RAM_C316_PlayerControls)
	ld b, (ix+13)
	jr c, +
	bit 3, a
	jp nz, _LABEL_DB0_
	ld a, b
	cp $02
	jr nz, _LABEL_DB0_
	ld (ix+21), $02
	jr _LABEL_DB0_

+:
	bit 2, a
	jp nz, _LABEL_DB0_
	ld a, b
	dec a
	jr nz, _LABEL_DB0_
	ld (ix+21), $01
_LABEL_DB0_:
	ld a, (_RAM_C30A_PlayerAnimationFrame)
	add a, a
	ld c, a
	ld b, $00
	ld hl, _DATA_1006_
	add hl, bc
	ld a, (_RAM_C306_)
	add a, (hl)
	ld (_RAM_C310_), a
	inc hl
	add a, (hl)
	ld (_RAM_C311_), a
	ld a, (_RAM_C316_PlayerControls)
	ld (_RAM_C317_), a
	ld a, (_RAM_C312_)
	or a
	ret z
	ld a, $0E
	ld (_RAM_C069_ReloadBikeSprites), a
	ld a, $01
	ld (_RAM_C06E_), a
	ld a, $0B
	ld (_RAM_C300_Player), a
	ld a, $00
	ld (_RAM_C300_Player + 1), a
	ret

_LABEL_DE7_:
	xor a
	ld (_RAM_C300_Player + 4), a
	ld a, (_RAM_C30D_)
	or a
	jr z, +
	dec a
	jr z, +
	ld a, (_RAM_C30C_)
	cp $05
	jr nc, ++
	jp _LABEL_C25_

+:
	ld (ix+13), $01
	ld b, $02
	ld a, (_RAM_C30B_)
	inc a
	cp $19
	jr c, +
	dec a
	dec b
+:
	ld (_RAM_C30B_), a
	ld a, b
	ld (_RAM_C30A_PlayerAnimationFrame), a
++:
	ld (ix+28), $00
	ld a, (_RAM_C30C_)
	ld de, $0200
	or a
	jr z, ++
	cp $04
	jr nc, +
	dec d
	dec a
	jr z, ++
	ld e, $80
	jr ++

+:
	ld (ix+28), $FF
	ld a, (_RAM_C30A_PlayerAnimationFrame)
	inc d
	cp $03
	jr c, ++
	ld a, (_RAM_C30C_)
	dec d
	cp $06
	jr z, ++
	ld de, $0180
++:
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld a, h
	or a
	jr nz, +
	ld a, l
	or a
	jp z, _LABEL_CDB_
	cp $46
	jr nc, +
	srl d
	rr e
	cp $28
	jr nc, +
	srl d
	rr e
	cp $14
	jr nc, +
	srl e
	cp $0A
	jr nc, +
	srl e
+:
	ex de, hl
	ld (_RAM_C30E_), hl
	ld a, (_RAM_C31C_)
	or a
	jp z, _LABEL_CB2_
	jp _LABEL_C57_

_LABEL_E7B_:
	xor a
	ld (_RAM_C300_Player + 4), a
	ld a, (_RAM_C30D_)
	or a
	jr z, +
	dec a
	jr nz, +
	ld a, (_RAM_C30C_)
	dec a
	jr z, ++
	dec a
	jr z, ++
	jp _LABEL_C25_

+:
	ld (ix+13), $02
	ld b, $04
	ld a, (_RAM_C30B_)
	inc a
	cp $19
	jr c, +
	dec a
	inc b
+:
	ld (_RAM_C30B_), a
	ld a, b
	ld (_RAM_C30A_PlayerAnimationFrame), a
++:
	ld (ix+28), $00
	ld a, (_RAM_C30C_)
	ld de, $0200
	or a
	jr z, ++
	cp $03
	jr c, +
	dec d
	cp $06
	jr z, ++
	ld e, $80
	jr ++

+:
	ld (ix+28), $FF
	ld a, (_RAM_C30A_PlayerAnimationFrame)
	inc d
	cp $03
	jr nc, ++
	ld a, (_RAM_C30C_)
	dec d
	dec a
	jr z, ++
	ld de, $0180
++:
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld a, h
	or a
	jr nz, +
	ld a, l
	or a
	jp z, _LABEL_CDB_
	cp $46
	jr nc, +
	srl d
	rr e
	cp $28
	jr nc, +
	srl d
	rr e
	cp $14
	jr nc, +
	srl e
	cp $0A
	jr nc, +
	srl e
+:
	ex de, hl
	ld a, l
	cpl
	ld l, a
	ld a, h
	cpl
	ld h, a
	inc hl
	ld (_RAM_C30E_), hl
	ld a, (_RAM_C31C_)
	or a
	jp z, _LABEL_CB2_
	jp _LABEL_C57_

_LABEL_F18_:
	ld a, (_RAM_C000_GameState)
	bit 2, a
	jr z, +
	ld a, $FF
	ld (_RAM_C015_HaveDoneColdStart), a
	ret

+:
	ld a, (_RAM_C013_)
	cp $54
	jr z, ++
	jr c, +
	sub $02
+:
	inc a
	ld (_RAM_C013_), a
	ld a, $01
	ld (_RAM_C048_), a
	ld a, $FF
	ld (_RAM_C067_), a
	ret

++:
	ld (ix+1), $00
	ld a, (_RAM_C000_GameState)
	bit 5, a
	ret nz
	ld a, $81
	ld (_RAM_C100_SoundTrigger), a
	ld hl, _LABEL_4111_SoundFunction_Engine ; after a crash
	ld (_RAM_C101_SoundFunctionPointer), hl
	ret

_LABEL_F55_:
	ld (ix+1), $80
	ld (ix+10), $03
	ld a, (_RAM_C013_)
	cp $54
	jr z, ++
	jr c, +
	sub $02
+:
	inc a
	ld (_RAM_C013_), a
	ld a, $01
	ld (_RAM_C048_), a
	ret

++:
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld de, $FFFE
	add hl, de
	jr c, +
	ld hl, $0000
+:
	ld (_RAM_C31A_SpeedMiddle), hl
	ret

_LABEL_F82_:
	ld hl, $0000
	ld (_RAM_C30E_), hl
	ld hl, (_RAM_C319_SpeedLo)
	ld a, (_RAM_C31B_SpeedHi)
	ld de, $FFCD
	add hl, de
	ld (_RAM_C319_SpeedLo), hl
	adc a, $FF
	ld (_RAM_C31B_SpeedHi), a
	ld bc, $01FF
	ld a, (_RAM_C30D_)
	dec a
	jr z, +
	ld bc, $0501
+:
	ld (ix+10), b
	ld a, (_RAM_C314_)
	ld d, a
	bit 1, a
	jr nz, +
	ld a, b
	add a, c
	ld (_RAM_C30A_PlayerAnimationFrame), a
	ld a, d
	or a
	jr nz, +
	ld a, $81
	ld (_RAM_C100_SoundTrigger), a
	ld hl, _LABEL_40CA_SoundFunction_Skid
	ld (_RAM_C101_SoundFunctionPointer), hl
	xor a
	ld (_RAM_C308_), a
+:
	inc a
	cp $0F
	jr c, +++
	ld a, (_RAM_C30C_)
	or a
	jr z, ++ ; 0
	cp $03
	jr z, ++ ; 3
	cp $04
	jr z, ++ ; 4
	ld de, -248 ; $FF08
	cp $06
	jr z, + ; 6
	dec a
	jr z, + ; 1
	ld de, -285 ; $FEE3
+:
	ld hl, (_RAM_C31A_SpeedMiddle)
	add hl, de
	jr nc, ++
	xor a
	jr +++

++:
	ld (ix+11), $18
	xor a
	ld (_RAM_C300_Player + 4), a
	ld (_RAM_C31C_), a
	ld (_RAM_C315_), a
+++:
	ld (_RAM_C314_), a
	jp _LABEL_C57_

; Data from 1006 to 1013 (14 bytes)
_DATA_1006_:
.dw $0FEC, $0FEC, $0DF1, $0CFA, $0D03, $0F06, $0F06

; Data from 1014 to 1032 (31 bytes)
_DATA_1014_: ; Player struct data
.db $80, $B6, $57, $00, $00, $7C, $00, $00, $00, $03, $00, $00, $00, $00, $00, $80
.db $80
.dsb 14, $00

; Data from 1033 to 108C (90 bytes)
AccelerationTable:
; Indexed by the "whole number" speed in km/h
; (_RAM_C31A_SpeedMiddle and _RAM_C31B_SpeedHi)
; Each gear starts at a different point to move the "peak"
; to a certain speed range, and each has a different 
; maximum point at which you don't accelerate.
; The values are in units of 1/256 km/h per frame.
; Thus for example:
; Value km/h/f  m/s^2   g
;   20  0.078    1.30   0.133
;   66  0.258    4.30   0.438
;  128  0.5      8.33   0.849
;  179  0.699   11.65   1.188
; The data is very coarse, though.
_DATA_1033_Acceleration_TopGear:
.dsb 60, 20 ;  0..59 km/h: 20/256 km/h/frame
.dsb 30, 35 ; 60..89 km/h: 35/256 km/h/frame
; runs into
_DATA_108D_Acceleration_MiddleGear:
.dsb 20, $23
.dsb 40, $42
.dsb 30, $61
; runs into
_DATA_10E7_Acceleration_LowGear:
.dsb 20, $80
.dsb 70, $B3
.db $80, $80, $80, $80, $80, $66, $66, $66, $66, $66, $4C, $4C, $4C, $4C, $33, $33
.db $33, $33, $19, $19, $19, $19, $0C, $0C, $06, $04, $02, $02, $01, $01

; Data from 115F to 1249 (235 bytes)
_DATA_115F_RPM_Lo:
; Maps speed/2 to RPM for SFX only
.db $01, $02, $03, $04, $04, $05, $06, $07, $08, $08, $09, $0A, $0B, $0C, $0C, $0D
.db $0E, $0F, $0F, $10, $11, $12, $13, $14, $14, $15, $16, $17, $18, $19, $19, $1A
.db $1B, $1C, $1D, $1D, $1E, $1F, $20, $21, $22, $22, $23, $24, $25, $26, $26, $27
.db $28, $29, $2A, $2B, $2B, $2C, $2D, $2E, $2F, $2F, $30, $30, $31, $31, $31, $32
.db $32, $33, $33, $33, $34, $34, $35, $35, $35, $36, $36, $37, $37, $37, $38, $38
.db $39, $39, $39, $3A, $3A, $3B, $3B, $3B, $3C, $3C, $3D, $3D, $3D, $3E, $3E, 

_DATA_11BE_RPM_Middle:
.db $01
.db $01, $02, $02, $03, $03, $04, $04, $04, $05, $05, $06, $06, $07, $07, $08, $08
.db $08, $09, $09, $0A, $0A, $0B, $0B, $0C, $0C, $0C, $0D, $0D, $0E, $0E, $0F, $0F
.db $0F, $10, $10, $11, $11, $12, $12, $13, $13, $14, $14, $15, $15, $16, $16, $16
.db $17, $17, $18, $18, $19, $19, $1A, $1A, $1B, $1B, $1C, $1C, $1C, $1D, $1D, $1E
.db $1E, $1F, $1F, $20, $20, $21, $21, $22, $22, $23, $23, $23, $24, $24, $25, $25
.db $26, $26, $27, $27, $28, $28, $29, $29, $29, $2A, $2A, $2B, $2B, $2C, $2C, $2D
.db $2D, $2E, $2E, $2F, $2F, $2F, $30, $30, $31, $31, $31, $32, $32, $33, $33, $33
.db $34, $34, $35, $35, $35, $36, $36, $37, $37, $37, $38, $38, $39, $39, $39, $3A
.db $3A, $3B, $3B, $3B, $3C, $3C, $3D, $3D, $3D, $3E, $3E

_DATA_124A_RPM_Hi:
.db $01, $01, $01, $02, $02, $02, $03, $03, $03, $03, $04, $04, $04, $05, $05, $05
.db $06, $06, $06, $06, $07, $07, $07, $08, $08, $08, $09, $09, $09, $09, $0A, $0A
.db $0A, $0B, $0B, $0B, $0C, $0C, $0C, $0C, $0D, $0D, $0D, $0E, $0E, $0E, $0F, $0F
.db $0F, $0F, $10, $10, $10, $11, $11, $11, $12, $12, $12, $13, $13, $13, $14, $14
.db $14, $15, $15, $15, $16, $16, $16, $17, $17, $17, $17, $18, $18, $18, $19, $19
.db $19, $1A, $1A, $1A, $1B, $1B, $1B, $1C, $1C, $1C, $1D, $1D, $1D, $1E, $1E, $1E
.db $1F, $1F, $1F, $1F, $20, $20, $20, $21, $21, $21, $22, $22, $22, $23, $23, $23
.db $24, $24, $24, $25, $25, $25, $26, $26, $26, $27, $27, $27, $27, $28, $28, $28
.db $29, $29, $29, $2A, $2A, $2A, $2B, $2B, $2B, $2C, $2C, $2C, $2D, $2D, $2D, $2E
.db $2E, $2E, $2F, $2F, $2F, $2F, $30

_LABEL_12E1_UpdateRoadCurve:
	ld hl, _RAM_C048_
	ld a, (hl)
	or a
	ret z
	ld (hl), $00
	ld d, $00
	ld a, (_RAM_C013_)
	sub $54
	ld c, a
	or a
	jp p, +
	ld d, $FF
	neg
+:
	add a, a
	ld l, a
	ld h, $00
	add hl, hl
	ld a, c
	or a
	jp p, +
	ld a, l
	cpl
	ld l, a
	ld a, h
	cpl
	ld h, a
	inc hl
+:
	ex de, hl
	ld hl, $0000
	ld bc, _RAM_C600_RoadCurvature
	exx
	ld de, _RAM_C55F_
	ld b, $88
-:
	exx
	add hl, de
	ld a, (bc)
	inc bc
	add a, h
	exx
	ld (de), a
	inc de
	djnz -
	ret

_LABEL_1322_DrawSpeed:
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld (_RAM_C02A_SpeedCopy), hl
	call _LABEL_379E_
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld e, l
	ld d, h
	srl d
	rr e
	add hl, de
	ex de, hl
	ld a, e
	or d
	ret z
	ld hl, (_RAM_C030_)
	add hl, de
	ld a, h
	cp $08
	jr c, +
	sub $08
	ld h, a
+:
	ld (_RAM_C030_), hl
	ld de, $0000
	or a
	jr z, +
	neg
	ld e, a
	ld d, $FF
+:
	push de
	ld hl, _DATA_137E_RoadEdgesPaletteData
	add hl, de
	ld de, $C004
	ld b, $04
	rst $20	; WriteDataToVDP
	pop de
	push de
	ld hl, _DATA_138D_WhiteLinesPaletteData
	add hl, de
	ld de, $C008
	ld b, $08
	rst $20	; WriteDataToVDP
	pop de
	ld hl, _DATA_139C_TyrePaletteData
	add hl, de
	ld de, $C011
	ld b, $02
	jp WriteDataToVDP

; Pointers here are in the middle of the data, and index to the left
.db $FF, $FF, $03, $03, $FF, $FF, $03
_DATA_137E_RoadEdgesPaletteData: ; Red and white
.db $03, $FF, $FF, $03, $03, $FF, $FF, $03 

.db $3F, $3F, $3F, $3F, $14, $14, $14
_DATA_138D_WhiteLinesPaletteData: ; Road and white
.db $14, $3F, $3F, $3F, $3F, $14, $14, $14

.db $00, $2A, $00, $2A, $00, $2A, $00
_DATA_139C_TyrePaletteData: ; Black and light grey
.db $2A, $00, $2A, $00, $2A, $00, $2A, $00

_LABEL_13A4_:
	ld a, (_RAM_C048_)
	or a
	ret nz
	ld ix, _RAM_C2F0_CurrentCourseSegment
	ld a, (_RAM_C2F0_CurrentCourseSegment)
	or a
	call nz, +
	ld a, $01
	ld (_RAM_C048_), a
	ret

+:
	add a, a
	and $3E
	ld l, a
	ld h, $00
	ld de, _DATA_13C9_ - 2
	add hl, de
	ld e, (hl)
	inc hl
	ld d, (hl)
	ex de, hl
	jp (hl)

; Jump Table from 13C9 to 1406 (31 entries, indexed by _RAM_C2F0_CurrentCourseSegment)
_DATA_13C9_:
.dw _LABEL_1407_, _LABEL_141E_, _LABEL_141E_, _LABEL_1442_, _LABEL_1442_, _LABEL_14C9_, _LABEL_14C9_, _LABEL_1507_
.dw _LABEL_1507_, _LABEL_1574_, _LABEL_141E_, _LABEL_141E_, _LABEL_141E_, _LABEL_141E_, _LABEL_141E_, _LABEL_141E_
.dw _LABEL_141E_, _LABEL_141E_, _LABEL_141E_, _LABEL_1442_, _LABEL_1442_, _LABEL_15FC_, _LABEL_15FC_, _LABEL_1507_
.dw _LABEL_1507_, _LABEL_1574_, _LABEL_141E_, _LABEL_141E_, _LABEL_141E_, _LABEL_141E_, _LABEL_141E_

; 1st entry of Jump Table from 13C9 (indexed by _RAM_C2F0_CurrentCourseSegment)
_LABEL_1407_:
	bit 0, (ix+8)
	jr nz, _LABEL_141E_
	ld (ix+8), $01
	ld hl, _RAM_C600_RoadCurvature
	ld de, _RAM_C600_RoadCurvature + 1
	ld bc, $005F
	ld (hl), $00
	ldir
; 2nd entry of Jump Table from 13C9 (indexed by _RAM_C2F0_CurrentCourseSegment)
_LABEL_141E_:
	call _LABEL_1434_
	sub $10
	ret c
	ld (_RAM_C2F4_), a
	dec (ix+1)
	ret nz
	ld (ix+2), $00
	ld (ix+8), $00
	ret

_LABEL_1434_:
	ld hl, (_RAM_C02A_SpeedCopy)
	ld de, (_RAM_C2F3_)
	add hl, de
	ld (_RAM_C2F3_), hl
	ld a, h
	cp d
	ret

; 4th entry of Jump Table from 13C9 (indexed by _RAM_C2F0_CurrentCourseSegment)
_LABEL_1442_:
	call _LABEL_1434_
	ret z
	ld b, $7E
	cp b
	call nc, _LABEL_149E_
	cp $60
	call nc, _LABEL_14A8_
	ld l, a
	ld h, $00
	ld de, _DATA_23C6_
	add hl, de
	ld a, (hl)
	ex af, af'
	ld hl, _DATA_163E_
	ld a, (ix+0)
	ld b, a
	and $0F
	cp $04
	jr z, +
	ld hl, _DATA_16FE_
+:
	ld a, b
	and $10
	jp nz, +
	ex af, af'
	neg
	add a, $BF
	ld e, a
	ld d, $00
	add hl, de
	ld de, _RAM_C65F_
	ex de, hl
	ld b, $60
-:
	ld a, (de)
	ld (hl), a
	dec de
	dec hl
	djnz -
	ret

+:
	ex af, af'
	neg
	add a, $BF
	ld e, a
	ld d, $00
	add hl, de
	ld de, _RAM_C65F_
	ex de, hl
	ld b, $60
-:
	ld a, (de)
	neg
	ld (hl), a
	dec de
	dec hl
	djnz -
	ret

_LABEL_149E_:
	sub b
	ld (_RAM_C2F7_), a
	ld (ix+2), $00
	ld a, b
	ret

_LABEL_14A8_:
	ld c, a
	ld hl, (_RAM_C2F5_)
	ld a, (_RAM_C2F0_CurrentCourseSegment)
	cp $04
	ld a, $10
	jr z, +
	ld a, $0A
+:
	ld d, $00
	bit 4, (ix+0)
	jr z, +
	neg
	dec d
+:
	ld e, a
	add hl, de
	ld (_RAM_C2F5_), hl
	ld a, c
	ret

; 6th entry of Jump Table from 13C9 (indexed by _RAM_C2F0_CurrentCourseSegment)
_LABEL_14C9_:
	call _LABEL_1434_
	ret z
	ld b, $3F
	cp b
	call nc, _LABEL_149E_
	rrca
	and $1E
	ld l, a
	ld h, $00
	ld de, _DATA_1E66_
	ld a, (ix+0)
	cp $06
	jr z, +
	ld de, _DATA_1E46_
+:
	add hl, de
	ld e, (hl)
	inc hl
	ld d, (hl)
	ld hl, _RAM_C600_RoadCurvature
	ld bc, $0060
	ex de, hl
	ldir
	ld hl, (_RAM_C2F5_)
	ld de, $0002
	bit 0, (ix+0)
	jr nz, +
	ld de, $FFFE
+:
	add hl, de
	ld (_RAM_C2F5_), hl
	ret

; 8th entry of Jump Table from 13C9 (indexed by _RAM_C2F0_CurrentCourseSegment)
_LABEL_1507_:
	call _LABEL_1434_
	ret z
	ld b, $5F
	cp b
	call nc, _LABEL_149E_
	cp $40
	call nc, _LABEL_1554_
	ld e, a
	ld d, $00
	ld hl, _RAM_C600_RoadCurvature
	add hl, de
	push hl
	ld b, (hl)
	ld hl, _DATA_17BE_
	ld a, (ix+0)
	and $0F
	cp $08
	jr z, +
	ld hl, _DATA_187E_
+:
	add hl, de
	add hl, de
	ld a, e
	ld e, (hl)
	inc hl
	ld d, (hl)
	bit 4, (ix+0)
	jr z, +
	ex af, af'
	ld a, e
	cpl
	ld e, a
	ld a, d
	cpl
	ld d, a
	inc de
	ex af, af'
+:
	ld h, b
	ld l, $00
	pop bc
	exx
	ld b, a
	inc b
-:
	exx
	ld a, h
	ld (bc), a
	add hl, de
	dec bc
	exx
	djnz -
	exx
	ret

_LABEL_1554_:
	ld c, a
	ld de, $0010
	bit 0, (ix+0)
	jr z, +
	ld e, $0A
+:
	bit 4, (ix+0)
	jr nz, +
	ld a, e
	neg
	ld e, a
	dec d
+:
	ld hl, (_RAM_C2F5_)
	add hl, de
	ld (_RAM_C2F5_), hl
	ld a, c
	ret

; 10th entry of Jump Table from 13C9 (indexed by _RAM_C2F0_CurrentCourseSegment)
_LABEL_1574_:
	call _LABEL_1434_
	ret z
	ld b, $5F
	cp b
	call nc, _LABEL_149E_
	cp $40
	call nc, _LABEL_15E4_
	push af
	ld e, a
	ld d, $00
	ld hl, _RAM_C600_RoadCurvature
	add hl, de
	push hl
	ld b, (hl)
	ld hl, _DATA_17BE_
	add hl, de
	add hl, de
	ld a, e
	ld e, (hl)
	inc hl
	ld d, (hl)
	bit 4, (ix+0)
	jr z, +
	ex af, af'
	ld a, e
	cpl
	ld e, a
	ld a, d
	cpl
	ld d, a
	inc de
	ex af, af'
+:
	ld h, b
	ld l, $00
	pop bc
	exx
	ld b, a
	inc b
-:
	exx
	ld a, h
	ld (bc), a
	add hl, de
	dec bc
	exx
	djnz -
	exx
	pop af
	cp $04
	ret c
	and $FC
	ld b, a
	rrca
	and $3E
	ld l, a
	ld h, $00
	ld de, _DATA_193E_ - 2
	add hl, de
	ld a, (hl)
	inc hl
	ld h, (hl)
	ld l, a
	ld de, _RAM_C600_RoadCurvature
	bit 4, (ix+0)
	jp nz, _LABEL_15DC_
-:
	ld a, (de)
	sub (hl)
	ld (de), a
	inc hl
	inc de
	djnz -
	ret

_LABEL_15DC_:
	ld a, (de)
	add a, (hl)
	ld (de), a
	inc hl
	inc de
	djnz _LABEL_15DC_
	ret

_LABEL_15E4_:
	ld c, a
	ld de, $0020
	bit 4, (ix+0)
	jr nz, +
	dec d
	ld a, e
	neg
	ld e, a
+:
	ld hl, (_RAM_C2F5_)
	add hl, de
	ld (_RAM_C2F5_), hl
	ld a, c
	ret

; 22nd entry of Jump Table from 13C9 (indexed by _RAM_C2F0_CurrentCourseSegment)
_LABEL_15FC_:
	call _LABEL_1434_
	ret z
	ld b, $3F
	cp b
	call nc, _LABEL_149E_
	rrca
	and $1E
	ld l, a
	ld h, $00
	ld de, _DATA_1E66_
	ld a, (ix+0)
	cp $16
	jr z, +
	ld de, _DATA_1E46_
+:
	add hl, de
	ld e, (hl)
	inc hl
	ld d, (hl)
	ld hl, _RAM_C600_RoadCurvature
	ld b, $60
-:
	ld a, (de)
	neg
	ld (hl), a
	inc hl
	inc de
	djnz -
	ld hl, (_RAM_C2F5_)
	ld de, $0002
	bit 0, (ix+0)
	jr z, +
	ld de, $FFFE
+:
	add hl, de
	ld (_RAM_C2F5_), hl
	ret

; 15th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 163E to 16FD (192 bytes)
_DATA_163E_:
.db $7E, $77, $71, $6C, $67, $63, $5F, $5B, $58, $55, $52, $4F, $4C, $49, $47, $45
.db $42, $40, $3E, $3C, $3A, $38, $36, $34, $32, $31, $2F, $2D, $2C, $2A, $29, $27
.db $26, $24, $23, $22, $21, $1F, $1E, $1D, $1C, $1B, $1A, $19, $18, $17, $16, $15
.db $14, $13, $12, $11, $10, $10, $0F, $0E, $0D, $0D, $0C, $0B, $0B, $0A, $09, $09
.db $08, $08, $07, $07, $06, $06, $05, $05, $04, $04, $04, $03, $03, $02, $02, $02
.db $02, $01, $01, $01, $01
.dsb 107, $00

; 15th entry of Pointer Table from 1E66 (indexed by unknown)
; Data from 16FE to 17BD (192 bytes)
_DATA_16FE_:
.db $43, $3F, $3B, $38, $35, $33, $31, $2F, $2D, $2C, $2A, $28, $27, $26, $24, $23
.db $22, $21, $20, $1E, $1D, $1C, $1B, $1A, $1A, $19, $18, $17, $16, $15, $15, $14
.db $13, $12, $12, $11, $10, $10, $0F, $0F, $0E, $0D, $0D, $0C, $0C, $0B, $0B, $0A
.db $0A, $09, $09, $09, $08, $08, $07, $07, $07, $06, $06, $05, $05, $05, $05, $04
.db $04, $04, $03, $03, $03, $03, $02, $02, $02, $02, $02, $01, $01, $01, $01, $01
.db $01
.dsb 111, $00

; Data from 17BE to 187D (192 bytes)
_DATA_17BE_:
.db $DC, $07, $5E, $06, $78, $05, $DA, $04, $65, $04, $09, $04, $BE, $03, $7F, $03
.db $4A, $03, $1C, $03, $F3, $02, $CF, $02, $AF, $02, $91, $02, $77, $02, $5E, $02
.db $47, $02, $32, $02, $1F, $02, $0C, $02, $FB, $01, $EB, $01, $DB, $01, $CD, $01
.db $BF, $01, $B2, $01, $A5, $01, $99, $01, $8E, $01, $83, $01, $78, $01, $6E, $01
.db $64, $01, $5A, $01, $51, $01, $48, $01, $40, $01, $37, $01, $2F, $01, $27, $01
.db $1F, $01, $18, $01, $11, $01, $09, $01, $02, $01, $FC, $00, $F5, $00, $EE, $00
.db $E8, $00, $E2, $00, $DB, $00, $D5, $00, $CF, $00, $CA, $00, $C4, $00, $BE, $00
.db $B9, $00, $B3, $00, $AE, $00, $A8, $00, $A3, $00, $9E, $00, $99, $00, $94, $00
.db $8F, $00, $8A, $00, $85, $00, $80, $00, $7B, $00, $76, $00, $72, $00, $6D, $00
.db $68, $00, $64, $00, $5F, $00, $5B, $00, $56, $00, $52, $00, $4D, $00, $49, $00
.db $44, $00, $40, $00, $3C, $00, $37, $00, $33, $00, $2F, $00, $2A, $00, $26, $00
.db $22, $00, $1E, $00, $19, $00, $15, $00, $11, $00, $0D, $00, $08, $00, $04, $00

; Data from 187E to 193D (192 bytes)
_DATA_187E_:
.db $A1, $05, $F3, $03, $33, $03, $BF, $02, $70, $02, $35, $02, $07, $02, $E1, $01
.db $C2, $01, $A7, $01, $90, $01, $7B, $01, $69, $01, $59, $01, $4A, $01, $3C, $01
.db $30, $01, $25, $01, $1A, $01, $10, $01, $07, $01, $FE, $00, $F6, $00, $EE, $00
.db $E7, $00, $E0, $00, $D9, $00, $D3, $00, $CD, $00, $C7, $00, $C2, $00, $BC, $00
.db $B7, $00, $B2, $00, $AD, $00, $A9, $00, $A4, $00, $A0, $00, $9C, $00, $97, $00
.db $93, $00, $90, $00, $8C, $00, $88, $00, $84, $00, $81, $00, $7D, $00, $7A, $00
.db $77, $00, $73, $00, $70, $00, $6D, $00, $6A, $00, $67, $00, $64, $00, $61, $00
.db $5E, $00, $5C, $00, $59, $00, $56, $00, $53, $00, $51, $00, $4E, $00, $4B, $00
.db $49, $00, $46, $00, $44, $00, $41, $00, $3F, $00, $3C, $00, $3A, $00, $38, $00
.db $35, $00, $33, $00, $31, $00, $2E, $00, $2C, $00, $2A, $00, $27, $00, $25, $00
.db $23, $00, $21, $00, $1E, $00, $1C, $00, $1A, $00, $18, $00, $16, $00, $13, $00
.db $11, $00, $0F, $00, $0D, $00, $0B, $00, $09, $00, $06, $00, $04, $00, $02, $00

; Pointer Table from 193E to 196D (24 entries, indexed by unknown)
_DATA_193E_:
.dw _DATA_196E_, _DATA_1976_, _DATA_1986_, _DATA_1996_, _DATA_19AE_, _DATA_19C6_, _DATA_19E6_, _DATA_1A06_
.dw _DATA_1A2E_, _DATA_1A56_, _DATA_1A86_, _DATA_1AB6_, _DATA_1AEE_, _DATA_1B26_, _DATA_1B66_, _DATA_1BA6_
.dw _DATA_1BEE_, _DATA_1C36_, _DATA_1C86_, _DATA_1CD6_, _DATA_1D2E_, _DATA_1D86_, _DATA_1DE6_, _DATA_163E_

; 1st entry of Pointer Table from 193E (indexed by unknown)
; Data from 196E to 1975 (8 bytes)
_DATA_196E_:
.db $02, $01, $00, $00, $00, $00, $00, $01

; 2nd entry of Pointer Table from 193E (indexed by unknown)
; Data from 1976 to 1985 (16 bytes)
_DATA_1976_:
.db $06, $04, $03, $02, $01, $00, $00, $00, $00, $00, $00, $00, $01, $02, $03, $04

; 3rd entry of Pointer Table from 193E (indexed by unknown)
; Data from 1986 to 1995 (16 bytes)
_DATA_1986_:
.db $0A, $08, $06, $05, $04, $03, $02, $01, $00, $00, $00, $00, $00, $00, $00, $00

; 4th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1996 to 19AD (24 bytes)
_DATA_1996_:
.db $0F, $0C, $0A, $08, $07, $06, $04, $03, $03, $02, $01, $01
.dsb 9, $00
.db $01, $01, $02

; 5th entry of Pointer Table from 193E (indexed by unknown)
; Data from 19AE to 19C5 (24 bytes)
_DATA_19AE_:
.db $14, $11, $0F, $0C, $0B, $09, $08, $06, $05, $04, $03, $03, $02, $01, $01
.dsb 9, $00

; 6th entry of Pointer Table from 193E (indexed by unknown)
; Data from 19C6 to 19E5 (32 bytes)
_DATA_19C6_:
.db $19, $16, $13, $11, $0F, $0D, $0B, $0A, $08, $07, $06, $05, $04, $03, $03, $02
.db $02, $01, $01
.dsb 11, $00
.db $01, $01

; 7th entry of Pointer Table from 193E (indexed by unknown)
; Data from 19E6 to 1A05 (32 bytes)
_DATA_19E6_:
.db $1F, $1B, $18, $15, $13, $11, $0F, $0D, $0C, $0A, $09, $08, $07, $06, $05, $04
.db $04, $03, $02, $02, $01, $01
.dsb 10, $00

; 8th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1A06 to 1A2D (40 bytes)
_DATA_1A06_:
.db $24, $20, $1D, $1A, $17, $15, $13, $11, $0F, $0E, $0D, $0B, $0A, $09, $08, $07
.db $06, $05, $04, $04, $03, $02, $02, $01, $01, $01
.dsb 13, $00
.db $01

; 9th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1A2E to 1A55 (40 bytes)
_DATA_1A2E_:
.db $29, $25, $21, $1E, $1C, $19, $17, $15, $13, $12, $10, $0F, $0D, $0C, $0B, $0A
.db $09, $08, $07, $06, $05, $04, $04, $03, $03, $02, $02, $01, $01, $01
.dsb 10, $00

; 10th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1A56 to 1A85 (48 bytes)
_DATA_1A56_:
.db $2F, $2A, $26, $23, $20, $1E, $1B, $19, $17, $16, $14, $12, $11, $0F, $0E, $0D
.db $0C, $0B, $0A, $09, $08, $07, $06, $05, $05, $04, $03, $03, $02, $02, $01, $01
.db $01
.dsb 15, $00

; 11th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1A86 to 1AB5 (48 bytes)
_DATA_1A86_:
.db $34, $2F, $2B, $28, $25, $22, $20, $1E, $1B, $1A, $18, $16, $14, $13, $11, $10
.db $0F, $0E, $0C, $0B, $0A, $09, $09, $08, $07, $06, $05, $05, $04, $04, $03, $03
.db $02, $02, $01, $01, $01
.dsb 11, $00

; 12th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1AB6 to 1AED (56 bytes)
_DATA_1AB6_:
.db $3A, $35, $31, $2D, $2A, $27, $24, $22, $20, $1E, $1C, $1A, $18, $17, $15, $14
.db $12, $11, $10, $0E, $0D, $0C, $0B, $0A, $09, $09, $08, $07, $06, $06, $05, $04
.db $04, $03, $03, $02, $02, $01, $01, $01, $01
.dsb 15, $00

; 13th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1AEE to 1B25 (56 bytes)
_DATA_1AEE_:
.db $3F, $3A, $36, $32, $2F, $2C, $29, $26, $24, $22, $20, $1E, $1C, $1A, $19, $17
.db $16, $14, $13, $12, $10, $0F, $0E, $0D, $0C, $0B, $0A, $09, $09, $08, $07, $06
.db $06, $05, $04, $04, $03, $03, $02, $02, $02, $01, $01, $01
.dsb 12, $00

; 14th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1B26 to 1B65 (64 bytes)
_DATA_1B26_:
.db $45, $3F, $3B, $37, $34, $30, $2E, $2B, $29, $26, $24, $22, $20, $1E, $1D, $1B
.db $19, $18, $16, $15, $14, $12, $11, $10, $0F, $0E, $0D, $0C, $0B, $0A, $09, $09
.db $08, $07, $06, $06, $05, $05, $04, $04, $03, $03, $02, $02, $02, $01, $01, $01
.dsb 16, $00

; 15th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1B66 to 1BA5 (64 bytes)
_DATA_1B66_:
.db $4A, $45, $40, $3C, $39, $35, $32, $30, $2D, $2B, $28, $26, $24, $22, $20, $1F
.db $1D, $1B, $1A, $18, $17, $16, $14, $13, $12, $11, $10, $0F, $0E, $0D, $0C, $0B
.db $0A, $09, $09, $08, $07, $07, $06, $05, $05, $04, $04, $03, $03, $02, $02, $02
.db $01, $01, $01, $01
.dsb 12, $00

; 16th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1BA6 to 1BED (72 bytes)
_DATA_1BA6_:
.db $50, $4A, $45, $41, $3E, $3A, $37, $34, $32, $2F, $2D, $2A, $28, $26, $24, $23
.db $21, $1F, $1E, $1C, $1B, $19, $18, $17, $15, $14, $13, $12, $11, $10, $0F, $0E
.db $0D, $0C, $0B, $0A, $0A, $09, $08, $07, $07, $06, $06, $05, $05, $04, $04, $03
.db $03, $02, $02, $02, $01, $01, $01
.dsb 17, $00

; 17th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1BEE to 1C35 (72 bytes)
_DATA_1BEE_:
.db $56, $50, $4B, $46, $43, $3F, $3C, $39, $36, $34, $31, $2F, $2D, $2B, $29, $27
.db $25, $23, $21, $20, $1E, $1D, $1B, $1A, $19, $17, $16, $15, $14, $13, $12, $11
.db $10, $0F, $0E, $0D, $0C, $0B, $0A, $0A, $09, $08, $08, $07, $06, $06, $05, $05
.db $04, $04, $03, $03, $02, $02, $02, $01, $01, $01, $01
.dsb 13, $00

; 18th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1C36 to 1C85 (80 bytes)
_DATA_1C36_:
.db $5B, $55, $50, $4C, $48, $44, $41, $3E, $3B, $38, $36, $33, $31, $2F, $2D, $2B
.db $29, $27, $25, $24, $22, $20, $1F, $1D, $1C, $1B, $19, $18, $17, $16, $15, $13
.db $12, $11, $10, $0F, $0F, $0E, $0D, $0C, $0B, $0A, $0A, $09, $08, $08, $07, $07
.db $06, $05, $05, $04, $04, $03, $03, $03, $02, $02, $02, $01, $01, $01, $01
.dsb 17, $00

; 19th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1C86 to 1CD5 (80 bytes)
_DATA_1C86_:
.db $61, $5B, $56, $51, $4D, $49, $46, $43, $40, $3D, $3A, $38, $35, $33, $31, $2F
.db $2D, $2B, $29, $27, $26, $24, $23, $21, $20, $1E, $1D, $1B, $1A, $19, $18, $17
.db $15, $14, $13, $12, $11, $10, $0F, $0F, $0E, $0D, $0C, $0B, $0B, $0A, $09, $09
.db $08, $07, $07, $06, $06, $05, $05, $04, $04, $03, $03, $03, $02, $02, $02, $01
.db $01, $01, $01
.dsb 13, $00

; 20th entry of Pointer Table from 193E (indexed by unknown)
; Data from 1CD6 to 1D2D (88 bytes)
_DATA_1CD6_:
.db $67, $60, $5B, $56, $52, $4E, $4B, $47, $44, $42, $3F, $3C, $3A, $37, $35, $33
.db $31, $2F, $2D, $2B, $2A, $28, $26, $25, $23, $22, $20, $1F, $1D, $1C, $1B, $1A
.db $19, $17, $16, $15, $14, $13, $12, $11, $10, $0F, $0F, $0E, $0D, $0C, $0B, $0B
.db $0A, $09, $09, $08, $07, $07, $06, $06, $05, $05, $04, $04, $03, $03, $03, $02
.db $02, $02, $01, $01, $01, $01
.dsb 18, $00

; 21st entry of Pointer Table from 193E (indexed by unknown)
; Data from 1D2E to 1D85 (88 bytes)
_DATA_1D2E_:
.db $6C, $66, $60, $5C, $57, $53, $50, $4C, $49, $46, $44, $41, $3E, $3C, $3A, $37
.db $35, $33, $31, $2F, $2E, $2C, $2A, $28, $27, $25, $24, $22, $21, $20, $1E, $1D
.db $1C, $1B, $19, $18, $17, $16, $15, $14, $13, $12, $11, $10, $0F, $0F, $0E, $0D
.db $0C, $0C, $0B, $0A, $09, $09, $08, $08, $07, $07, $06, $05, $05, $05, $04, $04
.db $03, $03, $03, $02, $02, $02, $01, $01, $01, $01
.dsb 14, $00

; 22nd entry of Pointer Table from 193E (indexed by unknown)
; Data from 1D86 to 1DE5 (96 bytes)
_DATA_1D86_:
.db $72, $6B, $66, $61, $5D, $58, $55, $51, $4E, $4B, $48, $45, $43, $40, $3E, $3C
.db $3A, $37, $35, $33, $32, $30, $2E, $2C, $2B, $29, $27, $26, $24, $23, $22, $20
.db $1F, $1E, $1D, $1B, $1A, $19, $18, $17, $16, $15, $14, $13, $12, $11, $10, $0F
.db $0F, $0E, $0D, $0C, $0C, $0B, $0A, $0A, $09, $08, $08, $07, $07, $06, $06, $05
.db $05, $04, $04, $04, $03, $03, $02, $02, $02, $02, $01, $01, $01, $01
.dsb 18, $00

; 23rd entry of Pointer Table from 193E (indexed by unknown)
; Data from 1DE6 to 1E45 (96 bytes)
_DATA_1DE6_:
.db $78, $71, $6B, $66, $62, $5E, $5A, $56, $53, $50, $4D, $4A, $47, $45, $42, $40
.db $3E, $3C, $3A, $38, $36, $34, $32, $30, $2E, $2D, $2B, $2A, $28, $27, $25, $24
.db $22, $21, $20, $1F, $1D, $1C, $1B, $1A, $19, $18, $17, $16, $15, $14, $13, $12
.db $11, $10, $0F, $0F, $0E, $0D, $0C, $0C, $0B, $0A, $0A, $09, $09, $08, $07, $07
.db $06, $06, $05, $05, $05, $04, $04, $03, $03, $03, $02, $02, $02, $01, $01, $01
.db $01, $01
.dsb 14, $00

; Pointer Table from 1E46 to 1E65 (16 entries, indexed by unknown)
_DATA_1E46_:
.dw _DATA_1E86_, _DATA_1EE6_, _DATA_1F46_, _DATA_1FA6_, _DATA_2006_, _DATA_2066_, _DATA_20C6_, _DATA_2126_
.dw _DATA_2186_, _DATA_21E6_, _DATA_2246_, _DATA_22A6_, _DATA_2306_, _DATA_2366_, _DATA_163E_, _DATA_163E_

; Pointer Table from 1E66 to 1E85 (16 entries, indexed by unknown)
_DATA_1E66_:
.dw _DATA_2366_, _DATA_2306_, _DATA_22A6_, _DATA_2246_, _DATA_21E6_, _DATA_2186_, _DATA_2126_, _DATA_20C6_
.dw _DATA_2066_, _DATA_2006_, _DATA_1FA6_, _DATA_1F46_, _DATA_1EE6_, _DATA_1E86_, _DATA_16FE_, _DATA_16FE_

; 1st entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 1E86 to 1EE5 (96 bytes)
_DATA_1E86_:
.db $47, $43, $3F, $3C, $39, $36, $34, $32, $30, $2E, $2D, $2B, $29, $28, $27, $25
.db $24, $23, $22, $20, $1F, $1E, $1D, $1C, $1B, $1A, $19, $18, $18, $17, $16, $15
.db $14, $14, $13, $12, $11, $11, $10, $10, $0F, $0E, $0E, $0D, $0D, $0C, $0C, $0B
.db $0B, $0A, $0A, $09, $09, $08, $08, $07, $07, $07, $06, $06, $05, $05, $05, $05
.db $04, $04, $04, $03, $03, $03, $03, $02, $02, $02, $02, $01, $01, $01, $01, $01
.db $01, $01
.dsb 14, $00

; 2nd entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 1EE6 to 1F45 (96 bytes)
_DATA_1EE6_:
.db $4B, $46, $42, $3E, $3C, $39, $37, $35, $32, $31, $2F, $2D, $2B, $2A, $28, $27
.db $26, $24, $23, $22, $21, $20, $1F, $1E, $1D, $1C, $1B, $1A, $19, $18, $17, $16
.db $15, $15, $14, $13, $12, $12, $11, $10, $10, $0F, $0E, $0E, $0D, $0D, $0C, $0C
.db $0B, $0B, $0A, $0A, $09, $09, $08, $08, $07, $07, $07, $06, $06, $05, $05, $05
.db $04, $04, $04, $04, $03, $03, $03, $02, $02, $02, $02, $02, $01, $01, $01, $01
.db $01, $01
.dsb 14, $00

; 3rd entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 1F46 to 1FA5 (96 bytes)
_DATA_1F46_:
.db $4F, $4A, $46, $42, $3F, $3C, $3A, $38, $35, $33, $31, $30, $2E, $2C, $2B, $29
.db $28, $27, $25, $24, $23, $22, $20, $1F, $1E, $1D, $1C, $1B, $1A, $19, $18, $17
.db $17, $16, $15, $14, $13, $13, $12, $11, $11, $10, $0F, $0F, $0E, $0D, $0D, $0C
.db $0C, $0B, $0B, $0A, $0A, $09, $09, $08, $08, $07, $07, $07, $06, $06, $05, $05
.db $05, $04, $04, $04, $03, $03, $03, $03, $02, $02, $02, $02, $01, $01, $01, $01
.db $01, $01
.dsb 14, $00

; 4th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 1FA6 to 2005 (96 bytes)
_DATA_1FA6_:
.db $53, $4D, $49, $45, $42, $3F, $3C, $3A, $38, $36, $34, $32, $30, $2E, $2D, $2B
.db $2A, $28, $27, $26, $24, $23, $22, $21, $20, $1E, $1D, $1C, $1B, $1A, $19, $19
.db $18, $17, $16, $15, $14, $14, $13, $12, $11, $11, $10, $0F, $0F, $0E, $0D, $0D
.db $0C, $0C, $0B, $0B, $0A, $0A, $09, $09, $08, $08, $07, $07, $06, $06, $06, $05
.db $05, $05, $04, $04, $04, $03, $03, $03, $03, $02, $02, $02, $02, $01, $01, $01
.db $01, $01, $01
.dsb 13, $00

; 5th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 2006 to 2065 (96 bytes)
_DATA_2006_:
.db $57, $51, $4C, $49, $45, $42, $3F, $3D, $3B, $38, $36, $34, $32, $31, $2F, $2D
.db $2C, $2A, $29, $27, $26, $25, $24, $22, $21, $20, $1F, $1E, $1D, $1C, $1B, $1A
.db $19, $18, $17, $16, $15, $15, $14, $13, $12, $11, $11, $10, $0F, $0F, $0E, $0D
.db $0D, $0C, $0C, $0B, $0B, $0A, $0A, $09, $09, $08, $08, $07, $07, $06, $06, $06
.db $05, $05, $05, $04, $04, $04, $03, $03, $03, $02, $02, $02, $02, $01, $01, $01
.db $01, $01, $01
.dsb 13, $00

; 6th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 2066 to 20C5 (96 bytes)
_DATA_2066_:
.db $5B, $55, $50, $4C, $49, $45, $43, $40, $3D, $3B, $39, $37, $35, $33, $31, $30
.db $2E, $2C, $2B, $29, $28, $27, $25, $24, $23, $22, $20, $1F, $1E, $1D, $1C, $1B
.db $1A, $19, $18, $17, $16, $16, $15, $14, $13, $12, $12, $11, $10, $0F, $0F, $0E
.db $0E, $0D, $0C, $0C, $0B, $0B, $0A, $0A, $09, $09, $08, $08, $07, $07, $06, $06
.db $05, $05, $05, $04, $04, $04, $03, $03, $03, $03, $02, $02, $02, $02, $01, $01
.db $01, $01, $01
.dsb 13, $00

; 7th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 20C6 to 2125 (96 bytes)
_DATA_20C6_:
.db $5F, $58, $53, $4F, $4B, $48, $45, $42, $40, $3D, $3B, $39, $37, $35, $33, $31
.db $30, $2E, $2D, $2B, $2A, $28, $27, $25, $24, $23, $22, $20, $1F, $1E, $1D, $1C
.db $1B, $1A, $19, $18, $17, $16, $16, $15, $14, $13, $12, $12, $11, $10, $0F, $0F
.db $0E, $0D, $0D, $0C, $0C, $0B, $0A, $0A, $09, $09, $08, $08, $07, $07, $07, $06
.db $06, $05, $05, $05, $04, $04, $04, $03, $03, $03, $02, $02, $02, $02, $01, $01
.db $01, $01, $01, $01
.dsb 12, $00

; 8th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 2126 to 2185 (96 bytes)
_DATA_2126_:
.db $63, $5C, $57, $53, $4F, $4B, $48, $45, $43, $40, $3E, $3C, $39, $37, $36, $34
.db $32, $30, $2F, $2D, $2B, $2A, $29, $27, $26, $24, $23, $22, $21, $20, $1E, $1D
.db $1C, $1B, $1A, $19, $18, $17, $17, $16, $15, $14, $13, $12, $12, $11, $10, $0F
.db $0F, $0E, $0D, $0D, $0C, $0C, $0B, $0A, $0A, $09, $09, $08, $08, $07, $07, $06
.db $06, $06, $05, $05, $04, $04, $04, $03, $03, $03, $03, $02, $02, $02, $02, $01
.db $01, $01, $01, $01
.dsb 12, $00

; 9th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 2186 to 21E5 (96 bytes)
_DATA_2186_:
.db $67, $60, $5B, $56, $52, $4F, $4B, $48, $46, $43, $41, $3E, $3C, $3A, $38, $36
.db $34, $32, $31, $2F, $2D, $2C, $2A, $29, $27, $26, $25, $23, $22, $21, $20, $1F
.db $1E, $1C, $1B, $1A, $19, $18, $18, $17, $16, $15, $14, $13, $12, $12, $11, $10
.db $0F, $0F, $0E, $0D, $0D, $0C, $0B, $0B, $0A, $0A, $09, $09, $08, $08, $07, $07
.db $06, $06, $05, $05, $05, $04, $04, $04, $03, $03, $03, $02, $02, $02, $02, $01
.db $01, $01, $01, $01
.dsb 12, $00

; 10th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 21E6 to 2245 (96 bytes)
_DATA_21E6_:
.db $6B, $64, $5E, $5A, $56, $52, $4F, $4B, $48, $46, $43, $41, $3E, $3C, $3A, $38
.db $36, $34, $33, $31, $2F, $2E, $2C, $2B, $29, $28, $26, $25, $24, $22, $21, $20
.db $1F, $1E, $1D, $1C, $1A, $19, $19, $18, $17, $16, $15, $14, $13, $12, $12, $11
.db $10, $0F, $0F, $0E, $0D, $0D, $0C, $0B, $0B, $0A, $0A, $09, $08, $08, $07, $07
.db $07, $06, $06, $05, $05, $04, $04, $04, $03, $03, $03, $02, $02, $02, $02, $01
.db $01, $01, $01, $01
.dsb 12, $00

; 11th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 2246 to 22A5 (96 bytes)
_DATA_2246_:
.db $6F, $67, $61, $5D, $58, $54, $51, $4E, $4B, $48, $45, $43, $40, $3E, $3C, $3A
.db $38, $36, $34, $32, $31, $2F, $2D, $2C, $2A, $29, $28, $26, $25, $23, $22, $21
.db $20, $1F, $1E, $1C, $1B, $1A, $19, $18, $17, $16, $16, $15, $14, $13, $12, $11
.db $11, $10, $0F, $0E, $0E, $0D, $0C, $0C, $0B, $0A, $0A, $09, $09, $08, $08, $07
.db $07, $06, $06, $05, $05, $05, $04, $04, $04, $03, $03, $03, $02, $02, $02, $02
.db $01, $01, $01, $01
.dsb 12, $00

; 12th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 22A6 to 2305 (96 bytes)
_DATA_22A6_:
.db $73, $6B, $65, $60, $5C, $58, $54, $51, $4E, $4B, $48, $45, $43, $41, $3E, $3C
.db $3A, $38, $36, $34, $33, $31, $2F, $2E, $2C, $2B, $29, $28, $26, $25, $24, $22
.db $21, $20, $1F, $1E, $1C, $1B, $1A, $19, $18, $17, $16, $15, $15, $14, $13, $12
.db $11, $10, $10, $0F, $0E, $0D, $0D, $0C, $0C, $0B, $0A, $0A, $09, $09, $08, $08
.db $07, $07, $06, $06, $05, $05, $04, $04, $04, $03, $03, $03, $02, $02, $02, $02
.db $01, $01, $01, $01, $01
.dsb 11, $00

; 13th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 2306 to 2365 (96 bytes)
_DATA_2306_:
.db $77, $6F, $69, $64, $5F, $5B, $57, $54, $51, $4E, $4B, $48, $45, $43, $41, $3E
.db $3C, $3A, $38, $36, $35, $33, $31, $2F, $2E, $2C, $2B, $29, $28, $26, $25, $24
.db $22, $21, $20, $1F, $1D, $1C, $1B, $1A, $19, $18, $17, $16, $15, $14, $14, $13
.db $12, $11, $10, $0F, $0F, $0E, $0D, $0D, $0C, $0B, $0B, $0A, $09, $09, $08, $08
.db $07, $07, $06, $06, $05, $05, $05, $04, $04, $03, $03, $03, $03, $02, $02, $02
.db $01, $01, $01, $01, $01
.dsb 11, $00

; 14th entry of Pointer Table from 1E46 (indexed by unknown)
; Data from 2366 to 23C5 (96 bytes)
_DATA_2366_:
.db $7B, $72, $6C, $67, $62, $5E, $5A, $56, $53, $50, $4D, $4A, $47, $45, $43, $40
.db $3E, $3C, $3A, $38, $36, $34, $32, $31, $2F, $2D, $2C, $2A, $29, $27, $26, $25
.db $23, $22, $21, $20, $1E, $1D, $1C, $1B, $1A, $19, $18, $17, $16, $15, $14, $13
.db $12, $12, $11, $10, $0F, $0E, $0E, $0D, $0C, $0C, $0B, $0A, $0A, $09, $09, $08
.db $08, $07, $07, $06, $06, $05, $05, $04, $04, $04, $03, $03, $03, $02, $02, $02
.db $01, $01, $01, $01, $01
.dsb 11, $00

; Data from 23C6 to 2445 (128 bytes)
_DATA_23C6_:
.db $00, $0B, $0F, $13, $16, $18, $1A, $1C, $1E, $20, $22, $23, $25, $26, $28, $29
.db $2B, $2C, $2D, $2E, $2F, $30, $31, $32, $33, $34, $35, $36, $37, $38, $39, $3A
.db $3A, $3B, $3C, $3D, $3E, $3E, $3F, $40, $40, $41, $42, $42, $43, $44, $44, $45
.db $45, $46, $47, $47, $48, $48, $49, $49, $4A, $4A, $4B, $4B, $4C, $4C, $4D, $4D
.db $4E, $4E, $4F, $4F, $4F, $50, $50, $51, $51, $52, $52, $52, $53, $53, $53, $54
.db $54, $54, $55, $55, $55, $56, $56, $56, $57, $57, $57, $58, $58, $58, $58, $59
.db $59, $59, $59, $5A, $5A, $5A, $5A, $5B, $5B, $5B, $5B, $5B, $5C, $5C, $5C, $5C
.db $5C, $5D, $5D, $5D, $5D, $5D, $5D, $5E, $5E, $5E, $5E, $5E, $5E, $5E, $5F, $5F

_LABEL_2446_UpdateSpeedDisplay:
	ld hl, $784E
	call VDPAddressToHL
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld de, $0064 ; 100
	ld b, $FF
	and a
-:
	sbc hl, de
	inc b
	jr nc, -
	call _LABEL_24F0_WriteDigitBToVDP
	ld de, $0064 ; Add it back on
	add hl, de
	ld e, $0A ; Now tens
	ld b, $FF
	ld a, l
-:
	sub e
	inc b
	jr nc, -
	push af
	call _LABEL_24F0_WriteDigitBToVDP
	pop af
	add a, $0A
	ld b, a ; And units
	jp _LABEL_24F0_WriteDigitBToVDP

_LABEL_2475_UpdateTimeLeft:
	ld hl, _RAM_C00D_TimeLeft
	ld a, (_RAM_C000_GameState)
	bit 5, a
	jr nz, +
	dec hl ; point to _RAM_C00C_TimeLeftFrameCounter
	ld a, (_RAM_C049_StartLightPhase)
	or a
	ret nz
	dec (hl)
	ret nz
	ld (hl), 60 ; frames per second ; $3C
	inc hl
	dec (hl) ; and decrement seconds
	jp p, + ; Update time display
	inc (hl)
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld a, l
	or h
	ret nz ; Check for speed >0
	ld a, (_RAM_C300_Player)
	cp $01
	ret nz
	ld a, (_RAM_C300_Player + 1)
	or a
	ret p
	ld hl, _RAM_C000_GameState
	set 6, (hl)
	ret

+:
	ld a, (hl)
	ld b, $FF
	ld e, $0A ; Count tens
-:
	sub e
	inc b
	jr nc, -
	ld de, $381C ; Left digit
	call +
	add a, $0A
	ld b, a
	ld de, $381E ; Right digit
	call +
	ret

+:
	push hl
	push af
    sla b
    ld h, $00
    ld l, b
    ld bc, _DATA_24DC_TimeDisplayTileIndices
    add hl, bc
    ld a, (hl)
    inc hl
    ld b, (hl)
    call _LABEL_24FC_WriteAToVRAMDE
    ld hl, $0040 ; One row down
    add hl, de
    ex de, hl
    ld a, b
    call _LABEL_24FC_WriteAToVRAMDE
	pop af
	pop hl
	ret

; Data from 24DC to 24EF (20 bytes)
_DATA_24DC_TimeDisplayTileIndices:
.db $3E, $3F ; 0
.db $60, $61 ; 1
.db $62, $63 ; etc
.db $62, $64
.db $65, $61
.db $66, $64
.db $66, $3F
.db $67, $61
.db $68, $3F
.db $68, $64

_LABEL_24F0_WriteDigitBToVDP:
	ld a, b
	add a, '0' ; $30
	out (Port_VDPData), a
	push af
	pop af
	ld a, $09 ; Sprite palette + high tiles
	out (Port_VDPData), a
	ret

_LABEL_24FC_WriteAToVRAMDE:
	push af
    ld a, e
    out (Port_VDPAddress), a
    ld a, d
    or $40
    out (Port_VDPAddress), a
	pop af
	out (Port_VDPData), a
	ret

_LABEL_2509_:
	ld a, (_RAM_C045_)
	or a
	ret nz
	ld ix, _RAM_C300_Player
	ld b, $08
-:
	push bc
	ld a, (ix+0)
	or a
	jr z, _LABEL_252E_
	ld hl, _LABEL_252E_	; Overriding return address
	push hl
	add a, a
	and $1E
	ld d, $00
	ld e, a
	ld hl, _DATA_25B0_ - 2
	add hl, de
	ld e, (hl)
	inc hl
	ld d, (hl)
	ex de, hl
	jp (hl)

_LABEL_252E_:
	ld de, $0020
	add ix, de
	pop bc
	djnz -
	ld iy, _RAM_C442_
	ld ix, _RAM_C300_Player
	ld b, $08
-:
	bit 7, (ix+1)
	call nz, +
	ld de, $0020
	add ix, de
	djnz -
	ld (iy+0), $D0
	ld a, $FF
	ld (_RAM_C045_), a
	ret

_LABEL_2558_:
	pop af
	ld (ix+0), $00
	ld (ix+1), $00
	jp _LABEL_252E_

+:
	push bc
	ld a, (ix+10) ; Look up ?
	add a, a ; Look up word in table but offset by one byte
	ld hl, _data_25c7_sprite_layouts
	ld e, a
	ld d, $00
	add hl, de
	ld e, (hl)
	inc hl
	ld h, (hl)
	ld l, e
	ld e, (ix+2)
	ld b, (ix+7)
	ld c, (ix+6)
-:
	ld a, (hl) ; Read byte
	cp $80 ; $80 = end
	jr z, ++
	add a, e ; Else it's a delta Y?
	cp 200 ; $C8 ; Offscreen?
	jr nc, ++ ; Then done
	ld (iy+0), a
	inc hl
	ld a, (hl) ; Next byte = delta X?
	add a, c
	ld d, a
	ld a, $00
	bit 7, (hl)
	jr z, +
	dec a
+:
	adc a, b
	or a
	jr nz, +
	inc iy
	ld (iy+0), d
	inc iy
	inc hl
	ld a, (hl) ; Next byte = tile index?
	ld (iy+0), a
	inc iy
	inc hl
	jr -

+:
	inc hl
	inc hl
	jr -

++:
	pop bc
	ret

; Jump Table from 25B0 to 25C7 (12 entries, indexed by _RAM_C320_)
_DATA_25B0_:
.dw _LABEL_A26_, _LABEL_2AD0_, _LABEL_4D51_, _LABEL_4D51_, _LABEL_4D51_, _LABEL_4D51_, _LABEL_4D51_, _LABEL_4D51_
.dw _LABEL_4D51_, _LABEL_4D51_, _LABEL_4EBF_
  ret ; dangling?
_data_25c7_sprite_layouts:
.dw _sprite_274F_, _sprite_2771_, _sprite_278D_, _sprite_27A6_, _sprite_27B9_, _sprite_27D2_, _sprite_27EE_, _sprite_269D_, _sprite_26A1_, _sprite_26AD_, _sprite_26BF_, _sprite_26D7_, _sprite_2704_, _sprite_269D_, _sprite_26A5_, _sprite_26B4_, _sprite_26C6_, _sprite_26E7_, _sprite_2720_, _sprite_269D_, _sprite_26A9_, _sprite_26B8_, _sprite_26D0_, _sprite_26F4_, _sprite_2733_, _sprite_2810_, _sprite_2811_, _sprite_2815_, _sprite_2819_, _sprite_281D_, _sprite_2824_, _sprite_2810_, _sprite_282B_, _sprite_282F_, _sprite_2833_, _sprite_2837_, _sprite_283E_, _sprite_2810_, _sprite_2845_, _sprite_2849_, _sprite_284D_, _sprite_2854_, _sprite_285B_, _sprite_2810_, _sprite_2862_, _sprite_2866_, _sprite_286A_, _sprite_2871_, _sprite_2878_, _sprite_2810_, _sprite_287F_, _sprite_2883_, _sprite_2887_, _sprite_288E_, _sprite_2898_, _sprite_2810_, _sprite_28A5_, _sprite_28A9_, _sprite_28AD_, _sprite_28B4_, _sprite_28BE_, _sprite_28CB_, _sprite_28CF_, _sprite_28D6_, _sprite_28E0_, _sprite_28ED_, _sprite_2900_, _sprite_2916_, _sprite_291A_, _sprite_2921_, _sprite_292B_, _sprite_2938_, _sprite_294B_, _sprite_2810_, _sprite_29CB_, _sprite_29CF_, _sprite_29D3_, _sprite_29D7_, _sprite_29E7_, _sprite_2810_, _sprite_29FA_, _sprite_29FE_, _sprite_2A02_, _sprite_2A06_, _sprite_2A16_, _sprite_2810_, _sprite_2961_, _sprite_2965_, _sprite_2969_, _sprite_2973_, _sprite_2983_, _sprite_2810_, _sprite_2996_, _sprite_299A_, _sprite_299E_, _sprite_29A8_, _sprite_29B8_, _sprite_2A29_, _sprite_2A29_, _sprite_2A30_, _sprite_2A49_, _sprite_2A30_, _sprite_2A49_, _sprite_2A62_, _sprite_2A99_, _sprite_2A99_, _sprite_2A62_

.define 🔚 $80
; Data is (dy, dx, n)*, 🔚
_sprite_269D_: .db -16,  -4, $0E, 🔚 ; Opponent, distance 5 (shared tile with roadside items)
_sprite_26A1_: .db -16,  -6, $60, 🔚 ; Opponent lean left, distance 4
_sprite_26A5_: .db -16,  -3, $0C, 🔚 ; Opponent upright, distance 4
_sprite_26A9_: .db -16,  -1, $AE, 🔚 ; Opponent lean right, distance 4

_sprite_26AD_: .db -16, -15, $5C, -16,  -7, $5E, 🔚  ; Opponent lean left, distance 3
_sprite_26B4_: .db -16,  -4, $0A, 🔚                 ; Opponent upright, distance 3
_sprite_26B8_: .db -16,  -1, $B0, -16,  +7, $B2, 🔚  ; Opponent lean right, distance 3

_sprite_26BF_: .db -18, -15, $56, -16,  -7, $58, 🔚  ; Opponent lean left, distance 2
_sprite_26C6_: .db -24,  -8, $5A, -24,  +0, $B4
               .db  -8,  -4, $08, 🔚                 ; Opponent upright, distance 2
_sprite_26D0_: .db -16,  -1, $B6, -18,  +7, $B8, 🔚  ; Opponent lean right, distance 2

_sprite_26D7_: .db -32, -19, $48, -32, -11, $4A
               .db -16, -22, $4C, -16, -14, $4E, -16,  -6, $50, 🔚 ; Opponent lean left, distance 1
_sprite_26E7_: .db -32,  -8, $52, -32,  +0, $BC
               .db -16,  -8, $54, -16,  +0, $BA, 🔚                ; Opponent upright, distance 1
_sprite_26F4_: .db -32,  +4, $C4, -32, +12, $C6
               .db -16,  -1, $BE, -16,  +7, $C0, -16, +15, $C2, 🔚 ; Opponent lean right, distance 1

_sprite_2704_: .db -40, -13, $38, -40, -21, $36, -39, -29, $34
               .db -24, -17, $3C, -24,  -9, $3E, -24, -25, $3A
               .db  -9,  -5, $62,  -8, -13, $42,  -8, -21, $40, 🔚 ; Opponent max lean left
_sprite_2720_: .db -40, -12, $44, -40,  -4, $06, -40,  +4, $CA
               .db -24,  -8, $46, -24,  +0, $C8
               .db  -8,  -4, $04, 🔚                               ; Opponent upright
_sprite_2733_: .db -40,  +6, $D6, -40, +14, $D8, -39, +22, $DA
               .db -24, +10, $D2, -24,  +2, $D0, -24, +18, $D4
               .db  -9,  -2, $AC,  -8,  +6, $CC,  -8, +14, $CE, 🔚 ; Opponent max lean right
_sprite_274F_: .db -41, -13, $6A, -41, -21, $68, -40, -29, $66
               .db -25, -17, $6E, -25,  -9, $70, -25, -25, $6C
               .db -16, -18, $DC, -16, -10, $DE
               .db -10,  -5, $62,  -9, -13, $74,  -9, -21, $72, 🔚 ; Player max lean left, skidding
_sprite_2771_: .db -40, -13, $6A, -40, -21, $68, -39, -29, $66
               .db -24, -17, $6E, -24,  -9, $70, -24, -25, $6C
               .db  -9,  -5, $62,  -8, -13, $74,  -8, -21, $72, 🔚 ; Player max lean left
_sprite_278D_: .db -40, -20, $76, -40, -12, $78, -40,  -4, $7A
               .db -24,  -4, $80, -24, -12, $7E, -24, -20, $7C
               .db  -8,  -4, $64,  -8, -12, $82, 🔚                ; Player lean left
_sprite_27A6_: .db -40, -12, $84, -40,  -4, $02, -40,  +4, $8A
               .db -24,  -8, $86, -24,  +0, $88
               .db  -8,  -4, $04, 🔚                               ; Player upright
_sprite_27B9_: .db -40, +13, $98, -40,  +5, $96, -40,  -3, $94
               .db -24,  -3, $8E, -24,  +5, $90, -24, +13, $92
               .db  -8,  -3, $AA,  -8,  +5, $8C, 🔚                ; Player lean right
_sprite_27D2_: .db -40,  +6, $A4, -40, +14, $A6, -39, +22, $A8
               .db -24, +10, $A0, -24,  +2, $9E, -24, +18, $A2
               .db  -9,  -2, $AC,  -8,  +6, $9A,  -8, +14, $9C, 🔚 ; Player max lean right
_sprite_27EE_: .db -41,  +6, $A4, -41, +14, $A6, -40, +22, $A8
               .db -25, +10, $A0, -25,  +2, $9E, -25, +18, $A2
               .db -16,  +3, $30, -16, +11, $32
               .db -10,  -2, $AC,  -9,  +6, $9A,  -9, +14, $9C, 🔚 ; Player max lean right skidding

_sprite_2810_: .db 🔚                                              ; Nothing!
_sprite_2811_: .db -16,  -2, $0E, 🔚 ; Roadside pole, distance 4
_sprite_2815_: .db -16,  -2, $EA, 🔚 ; Roadside pole, distance 3
_sprite_2819_: .db -16,  -1, $EC, 🔚 ; Roadside pole, distance 2
_sprite_281D_: .db -32,  +0, $F0
               .db -16,  +0, $EE, 🔚 ; Roadside pole, distance 1
_sprite_2824_: .db -32,  +1, $F4
               .db -16,  +1, $F2, 🔚 ; Roadside pole, distance 0
               
_sprite_282B_: .db -16,  -6, $0E, 🔚 ; Repeat of above for left side?
_sprite_282F_: .db -16,  -6, $EA, 🔚 ; Same tiles, but further left
_sprite_2833_: .db -16,  -7, $EC, 🔚
_sprite_2837_: .db -32,  -8, $F0
               .db -16,  -8, $EE, 🔚
_sprite_283E_: .db -32,  -9, $F4
               .db -16,  -9, $F2, 🔚
               
_sprite_2845_: .db -16,  -1, $EA, 🔚 ; Roadside bushes?
_sprite_2849_: .db -16,  +0, $EC, 🔚
_sprite_284D_: .db -16,  -1, $F0, -16,  +7, $EE, 🔚
_sprite_2854_: .db -16,  +0, $F4, -16,  +8, $F2, 🔚
_sprite_285B_: .db -16,  +1, $F8, -16,  +9, $F6, 🔚
_sprite_2862_: .db -16,  -7, $EA, 🔚 ; Repeat
_sprite_2866_: .db -16,  -8, $EC, 🔚
_sprite_286A_: .db -16,  -6, $EE, -16, -14, $F0, 🔚
_sprite_2871_: .db -16,  -8, $F2, -16, -16, $F4, 🔚
_sprite_2878_: .db -16,  -9, $F6, -16, -17, $F8, 🔚

_sprite_287F_: .db -16,  -1, $EA, 🔚 ; Cacti?
_sprite_2883_: .db -16,  +0, $EC, 🔚
_sprite_2887_: .db -16,  -1, $F0, -16,  +7, $EE, 🔚
_sprite_288E_: .db -24,  +0, $F4, -24,  +8, $F2
               .db  -8,  +4, $F6, 🔚
_sprite_2898_: .db -32,  +8, $F8
               .db -24,  +0, $FC, -24, +16, $FE
               .db -16,  +8, $FA, 🔚
_sprite_28A5_: .db -16,  -6, $EA, 🔚 ; Repeat
_sprite_28A9_: .db -16,  -8, $EC, 🔚
_sprite_28AD_: .db -16,  -7, $EE, -16, -15, $F0, 🔚
_sprite_28B4_: .db -24,  -9, $F2, -24, -17, $F4
               .db  -8, -13, $F6, 🔚
_sprite_28BE_: .db -32, -17, $F8
               .db -24,  -9, $FE, -24, -25, $FC
               .db -16, -17, $FA, 🔚
               
_sprite_28CB_: .db -16,  -5, $EC, 🔚 ; Streetlights
_sprite_28CF_: .db -24,  -5, $EC
               .db  -8,  -2, $EE, 🔚
_sprite_28D6_: .db -40,  -4, $F2
               .db -24,  -1, $F4
               .db -16,  -1, $F4, 🔚
_sprite_28E0_: .db -56,  -4, $F2
               .db -40,  -1, $F4
               .db -32,  -1, $F4
               .db -16,  -1, $F4, 🔚
_sprite_28ED_: .db -68, -11, $FA, -68,  -3, $FC
               .db -52,  -1, $FE
               .db -36,  -1, $FE
               .db -24,  -1, $FE
               .db -16,  -1, $FE, 🔚
_sprite_2900_: .db -84, -11, $FA, -84,  -3, $FC
               .db -68,  -1, $FE
               .db -52,  -1, $FE
               .db -36,  -1, $FE
               .db -24,  -1, $FE
               .db -16,  -1, $FE, 🔚
_sprite_2916_: .db -16,  -3, $EA, 🔚 ; Repeat
_sprite_291A_: .db -24,  -3, $EA
               .db  -8,  -6, $EE, 🔚
_sprite_2921_: .db -40,  -4, $F0
               .db -24,  -6, $F4
               .db -16,  -6, $F4, 🔚
_sprite_292B_: .db -56,  -4, $F0
               .db -40,  -6, $F4
               .db -32,  -6, $F4
               .db -16,  -6, $F4, 🔚
_sprite_2938_: .db -68,  +3, $F8, -68,  -5, $F6
               .db -52,  -7, $FE
               .db -36,  -7, $FE
               .db -24,  -7, $FE
               .db -16,  -7, $FE, 🔚
_sprite_294B_: .db -84,  +3, $F8, -84,  -5, $F6
               .db -68,  -7, $FE
               .db -52,  -7, $FE
               .db -36,  -7, $FE
               .db -24,  -7, $FE
               .db -16,  -7, $FE, 🔚
               
_sprite_2961_: .db -16,  -2, $1A, 🔚 ; Left turn sign, distance 4
_sprite_2965_: .db -16,  +0, $2E, 🔚 ; Left turn sign, distance 3
_sprite_2969_: .db -12,  +2, $2C, -16,  +0, $16, -16,  +5, $16, 🔚 ; Left turn sign, distance 2
_sprite_2973_: .db -15,  +5, $2A, -17,  +1, $18, -17,  +9, $18, -16,  -2, $0E, -16, +12, $0E, 🔚 ; Left turn sign, distance 1
_sprite_2983_: .db -18,  +5, $26, -18, +13, $28, -18,  +1, $14, -18, +17, $14, -16,  -2, $0E, -16, +20, $0E, 🔚 ; Left turn sign, distance 0
_sprite_2996_: .db -16,  -6, $1A, 🔚 ; Right turn sign, distance 4
_sprite_299A_: .db -16,  -8, $E0, 🔚 ; Right turn sign, distance 3
_sprite_299E_: .db -12, -10, $E2, -16,  -7, $16, -16, -12, $16, 🔚 ; Right turn sign, distance 2
_sprite_29A8_: .db -15, -13, $E4, -17,  -9, $18, -17, -17, $18, -16,  -6, $0E, -16, -20, $0E, 🔚 ; Right turn sign, distance 1
_sprite_29B8_: .db -18, -13, $E8, -18, -21, $E6, -18,  -9, $14, -18, -25, $14, -16,  -6, $0E, -16, -28, $0E, 🔚 ; Right turn sign, distance 0

_sprite_29CB_: .db -16,  -2, $1A, 🔚 ; GO! sign, distance 4
_sprite_29CF_: .db -16,  -1, $1E, 🔚 ; GO! sign, distance 3
_sprite_29D3_: .db -16,  +1, $24, 🔚 ; GO! sign, distance 2
_sprite_29D7_: .db -20,  +3, $22, -24,  +1, $14, -16,  +1, $14, -24,  +5, $14, -16,  +5, $14, 🔚 ; GO! sign, distance 1
_sprite_29E7_: .db -31,  +5, $1C, -15,  +5, $20, -32,  +1, $14, -16,  +1, $14, -32,  +9, $14, -16,  +9, $14, 🔚 ; GO! sign, distance 0

_sprite_29FA_: .db -16,  -6, $1A, 🔚 ; GO! sign, other side as above...
_sprite_29FE_: .db -16,  -8, $1E, 🔚
_sprite_2A02_: .db -16,  -9, $24, 🔚
_sprite_2A06_: .db -20, -11, $22, -24,  -9, $14, -16,  -9, $14, -24, -13, $14, -16, -13, $14, 🔚
_sprite_2A16_: .db -31, -13, $1C, -15, -13, $20, -32,  -9, $14, -16,  -9, $14, -32, -17, $14, -16, -17, $14, 🔚

_sprite_2A29_: .db -20,  -8, $10, -20,  +0, $12, 🔚 ; Explosion, frame 1
_sprite_2A30_: .db -16,  +5, $9C, -16, -13, $96, -16,  +0, $9A, -16,  -8, $98
               .db -24,  +5, $94, -24, -13, $8E, -24,  +0, $92, -24,  -8, $90, 🔚 ; Explosion, frame 2 - overlapped sprites
_sprite_2A49_: .db -16,  +8, $9C, -16, -16, $96, -16,  +0, $9A, -16,  -8, $98
               .db -32,  +8, $94, -32, -16, $8E, -32,  +0, $92, -32,  -8, $90, 🔚 ; Explosion, frame 3 - unoverlapped               
_sprite_2A62_: .db  -8, +12, $66,  -8,  +4, $68,  -8,  +0, $6A,  -8,  -4, $6C,  -8, -12, $6E,  -8, -20, $70
               .db -24, +12, $72, -24,  +4, $74, -24,  +0, $76, -24,  -4, $78, -24, -12, $7A, -24, -20, $7C
               .db -32, +12, $7E, -32,  +4, $80, -32,  +0, $82, -32,  -4, $84, -32, -12, $86, -32, -20, $88, 🔚 ; Explosion, frame 4
_sprite_2A99_: .db  -8, +16, $66,  -8,  +8, $68,  -8,  +0, $6A,  -8,  -8, $6C,  -8, -16, $6E,  -8, -24, $70
               .db -24, +16, $72, -24,  +8, $74, -24,  +0, $76, -24,  -8, $78, -24, -16, $7A, -24, -24, $7C
               .db -40, +16, $7E, -40,  +8, $80, -40,  +0, $82, -40,  -8, $84, -40, -16, $86, -40, -24, $88, 🔚 ; Explosion, frame 5

; 2nd entry of Jump Table from 25B0 (indexed by _RAM_C320_)
_LABEL_2AD0_:
	bit 7, (ix+1)
	jr nz, _LABEL_2B4D_
	ld a, (_RAM_C073_VBlankCounter)
	rlca ; Rotate bits around
	rlca
	rlca
	rlca
	and $7F ; Discard one
	sub $40
	ld e, a
	ld a, r ; Get some randomness from r
	and $3F
	sub $20
	add a, e ; Add together
	ld (ix+8), a ; and save
	ld e, a
	ld a, (_RAM_C4C0_Level)
	cp $02
	ld a, e
	jr c, +
	neg
+:
	ld (ix+19), a
	ld (ix+9), $1C
	ld (ix+11), $06
	ld (ix+12), $01
	ld (ix+20), $08
	xor a
	ld (ix+24), a
	ld (ix+25), a
	ld b, a
	ld c, a
	ld a, (_RAM_C31B_SpeedHi)
	or a
	jr nz, ++
	ld a, (_RAM_C31A_SpeedMiddle)
	cp $C8
	jr nc, ++
	ld (ix+25), $01
	ld hl, _DATA_2D3E_
	ld a, (_RAM_C013_)
	cp $7E
	jr nc, +
	inc hl
	inc hl
	cp $54
	jr nc, +
	inc hl
	inc hl
	cp $2A
	jr nc, +
	inc hl
	inc hl
+:
	ld a, r
	and (hl)
	inc hl
	add a, (hl)
	ld (ix+8), a
	ld bc, $8600
++:
	ld (ix+3), b
	ld (ix+4), c
_LABEL_2B4D_:
	ld c, $00
	ld a, (ix+3)
	ld b, a
	cp $41
	jr c, +
	cp $5F
	jr nc, +
	ld c, $01
+:
	ld a, (ix+24)
	xor c
	jr z, ++
	ld a, c
	or a
	ld hl, _LABEL_4088_SoundFunction_OvertakeHi
	jr nz, +
	ld hl, _LABEL_40A2_SoundFunction_OvertakeLo
+:
	ld (_RAM_C101_SoundFunctionPointer), hl
	ld (ix+24), c
	ld a, b
	cp $5F
	jr c, ++
	ld a, (ix+25)
	or a
	jr nz, ++
	ld a, $06
	ld (ix+25), a
	call _LABEL_35C6_
++:
	ld a, (ix+3)
	call _LABEL_4CF4_
	cp $FF
	jr nz, +
	ld b, (ix+12)
	jr ++

+:
	ld b, a
	ld (ix+12), a
	add a, a
	ld c, a
	add a, a
	add a, c
	ld (ix+11), a
++:
	ld a, (_RAM_C4C0_Level)
	or a
	jr nz, ++
	dec (ix+20)
	jr nz, ++
	ld (ix+20), $08
	ld c, $1D
	ld a, b
	cp $01
	jr z, +
	ld c, $1B
	ld a, (_RAM_C2F0_CurrentCourseSegment)
	and $0F
	cp $02
	jr nz, +
	ld c, $19
+:
	ld a, (ix+9)
	cp c
	jr z, ++
	inc a
	jr c, +
	dec a
	dec a
+:
	ld (ix+9), a
++:
	ld a, (ix+3)
	cp $10
	jr c, +++
	cp $50
	jr nc, +++
	ld a, b
	dec a
	jr z, ++
	ld b, a
	ld a, (_RAM_C010_Course)
	cp $02
	jr c, ++
	ld a, (ix+8)
	sub b
	cp $60
	jr c, +
	cp $A0
	jr c, ++
+:
	ld (ix+8), a
++:
	ld b, (ix+8)
	ld a, (ix+19)
	cp b
	jr z, +++
	ld e, $FF
	jr c, +
	ld e, $01
+:
	xor b
	ld a, e
	jp p, +
	ld a, e
	neg
+:
	add a, b
	ld (ix+8), a
+++:
	ld (ix+1), $80
	ld a, (_RAM_C31B_SpeedHi)
	rrca
	ld a, (_RAM_C31A_SpeedMiddle)
	rra
	or a
	rra
	or a
	rra
	ld c, (ix+3)
	ld b, $00
	ld hl, _DATA_2DCE_
	add hl, bc
	ld h, (hl)
	ld c, $00
	sub (ix+9)
	jr nc, +
	neg
	inc c
+:
	ld e, a
	call _LABEL_623_Multiply
	dec c
	jr nz, +
	ld a, l
	cpl
	ld l, a
	ld a, h
	cpl
	ld h, a
	inc hl
+:
	ld a, l
	add a, (ix+4)
	ld (ix+4), a
	ld a, h
	adc a, (ix+3)
	ld (ix+3), a
	ld c, a
	add a, $5F
	ld (ix+2), a
	ld a, c
	cp $87
	jp nc, _LABEL_2558_
	cp $60
	jp nc, _LABEL_2CEB_
	ld b, $00
	ld hl, _DATA_2D48_ - 2
	add hl, bc
	ld h, (hl)
	ld c, $00
	ld a, (ix+8)
	or a
	jp p, +
	inc c
	neg
+:
	ld e, a
	call _LABEL_623_Multiply
	ld a, h
	ld b, $00
	dec c
	jr nz, +
	cpl
	ld h, a
	ld a, l
	cpl
	ld l, a
	inc hl
	ld a, h
	dec b
+:
	add a, $7C
	ld (ix+6), a
	ld a, $00
	adc a, b
	ld (ix+7), a
	ld c, (ix+3)
	ld b, $00
	ld hl, _RAM_C55F_
	add hl, bc
	ld a, (hl)
	ld e, $00
	or a
	jp p, _LABEL_2CA4_
	dec e
_LABEL_2CA4_:
	add a, (ix+6)
	ld (ix+6), a
	ld a, e
	adc a, (ix+7)
	ld (ix+7), a
	ld hl, _DATA_2E56_
	add hl, bc
	ld a, (hl)
	add a, $07
	add a, (ix+11)
	ld (ix+10), a
	ld a, (ix+7)
	or a
	ret nz
	ld a, (ix+3)
	cp $4C
	ret c
	cp $64
	ret nc
	ld a, (ix+12)
	add a, a
	ld c, a
	ld b, $00
	ld hl, _DATA_2D38_
	add hl, bc
	ld a, (ix+6)
	add a, (hl)
	ld b, a
	inc hl
	add a, (hl)
	ld hl, $C310
	cp (hl)
	ret c
	inc hl
	ld a, b
	cp (hl)
	ret nc
	inc hl
	ld (hl), $01
	ret

_LABEL_2CEB_:
	ld b, $00
	ld hl, _DATA_2D48_ - 2
	add hl, bc
	ld h, (hl)
	ld c, $00
	ld a, (ix+8)
	or a
	jp p, +
	inc c
	neg
+:
	ld e, a
	push de
	call _LABEL_623_Multiply
	pop de
	ld a, h
	add a, e
	ld b, $00
	dec c
	jr nz, +
	cpl
	ld h, a
	ld a, l
	cpl
	ld l, a
	inc hl
	ld a, h
	dec b
+:
	add a, $7C
	ld (ix+6), a
	ld a, $00
	adc a, b
	ld (ix+7), a
	ld c, (ix+3)
	ld b, $00
	ld hl, _RAM_C55F_
	add hl, bc
	ld a, (hl)
	ld d, a
	ld e, $00
	ld a, (_RAM_C013_)
	cp $54
	ld a, d
	jp nc, _LABEL_2CA4_
	dec e
	jp _LABEL_2CA4_

; Data from 2D38 to 2D3D (6 bytes)
_DATA_2D38_:
.db $EC, $10, $F8, $10, $04, $10

; Data from 2D3E to 2D47 (10 bytes)
_DATA_2D3E_:
.db $3F, $00, $1F, $20, $1F, $C1, $3F, $C1, $0C, $0E

; Data from 2D48 to 2DCD (134 bytes)
_DATA_2D48_:
.db $11, $13, $15, $18, $1A, $1C, $1F, $24, $26, $28, $2B, $2D, $2F, $32, $34, $37
.db $39, $3B, $40, $42, $45, $47, $49, $4C, $4E, $51, $53, $55, $58, $5C, $5F, $61
.db $64, $66, $68, $6B, $6D, $6F, $72, $74, $79, $7B, $7E, $80, $82, $85, $87, $89
.db $8C, $8E, $91, $95, $98, $9A, $9C, $9F, $A1, $A4, $A6, $A8, $AB, $AD, $B2, $B4
.db $B7, $B9, $BB, $BE, $C0, $C2, $C5, $C7, $C9, $CE, $D1, $D3, $D5, $D8, $DA, $DC
.db $DF, $E1, $E4, $E6, $EB, $ED, $EF, $F2, $F4, $F7, $F9, $FB, $FE, $FF, $02, $07
.db $09, $0C, $0E, $11, $13, $15, $18, $1A, $1C, $1F, $24, $26, $28, $2B, $2D, $2F
.db $32, $34, $37, $39, $3B, $40, $42, $45, $47, $49, $4C, $4E, $51, $53, $55, $58
.db $5C, $5F, $61, $64, $66, $68

; Data from 2DCE to 2E55 (136 bytes)
_DATA_2DCE_:
.db $01, $02, $03, $04, $05, $06, $07, $08, $09, $0A, $0B, $0B, $0C, $0D, $0E, $0F
.db $10, $11, $12, $12, $13, $14, $15, $16, $17, $17, $18, $19, $1A, $1B, $1B, $1C
.db $1D, $1E, $1E, $1F, $20, $20, $21, $22, $22, $23, $24, $24, $25, $26, $26, $27
.db $28, $28, $29, $29, $2A, $2B, $2B, $2C, $2C, $2D, $2D, $2E, $2E, $2F, $2F, $30
.db $30, $31, $31, $32, $32, $33, $33, $34, $34, $34, $35, $35, $36, $36, $36, $37
.db $37, $37, $38, $38, $38, $39, $39, $39, $3A, $3A, $3A, $3B, $3B, $3B, $3B
.dsb 41, $3C

; Data from 2E56 to 2EDE (137 bytes)
_DATA_2E56_:
.db $00, $00, $00, $00, $01, $01, $01, $01, $01, $01
.dsb 11, $02
.dsb 15, $03
.dsb 26, $04
.dsb 74, $05
.db $04

; Data from 2EDF to 2F65 (135 bytes)
_DATA_2EDF_:
.db $05, $06, $07, $08, $0A, $0B, $0C, $0D, $0E, $10, $11, $12, $13, $14, $16, $17
.db $18, $19, $1B, $1C, $1D, $1E, $1F, $21, $22, $23, $24, $25, $27, $28, $29, $2A
.db $2B, $2D, $2E, $2F, $30, $32, $33, $34, $35, $36, $38, $39, $3A, $3B, $3C, $3E
.db $3F, $40, $41, $42, $44, $45, $46, $47, $49, $4A, $4B, $4C, $4D, $4F, $50, $51
.db $52, $53, $55, $56, $57, $58, $59, $5B, $5C, $5D, $5E, $60, $61, $62, $63, $64
.db $66, $67, $68, $69, $6A, $6C, $6D, $6E, $6F, $70, $72, $73, $74, $75, $77, $78
.db $79, $7A, $7B, $7D, $7E, $7F, $80, $81, $83, $84, $85, $86, $87, $89, $8A, $8B
.db $8C, $8E, $8F, $90, $91, $92, $94, $95, $96, $97, $98, $9A, $9B, $9C, $9D, $9E
.db $A0, $A1, $A2, $A3, $A5, $A6, $A7

_LABEL_2F66_:
	ld hl, _RAM_C066_
	bit 0, (hl)
	jp nz, _LABEL_2FF5_
	ld hl, _RAM_C067_
	ld a, (hl)
	or a
	jr z, +
	dec (hl)
	ret

+:
	ld hl, _RAM_C044_
	dec (hl)
	jr nz, ++
	ld b, $03
	ld a, (_RAM_C4C0_Level)
	or a
	jr nz, +
	dec b
+:
	ld a, (_RAM_C000_GameState)
	and $04
	jr z, +
	ld b, $03
+:
	ld de, _DATA_30D3_
	ld hl, (_RAM_C31A_SpeedMiddle)
	srl h
	rr l
	srl l
	srl l
	add hl, de
	ld a, (hl)
	ld (_RAM_C044_), a
	ld a, b
	or a
	jr z, ++
	ld hl, _RAM_C320_
	ld c, $02
	call _LABEL_3040_
++:
	ld hl, _RAM_C06C_CourseFlag5_LeftArrowSigns
	ld a, (hl)
	or a
	jp nz, _LABEL_3011_
	inc hl
	ld a, (hl)
	or a
	jp nz, _LABEL_3015_
	ld hl, (_RAM_C06F_)
	ld de, (_RAM_C31A_SpeedMiddle)
	add hl, de
	ld a, h
	sub $1B
	jr nc, +
	ld (_RAM_C06F_), hl
	ret

+:
	ld h, a
	ld (_RAM_C06F_), hl
	ld b, $02
	ld hl, (_RAM_C060_LeftDistanceBCD)
	ld a, l
	or a
	jr nz, +
	ld a, h
	cp $08
	ret c
+:
	ld hl, _RAM_C380_
	ld a, (_RAM_C065_)
	inc a
	and $01
	add a, $03
	ld c, a
	call _LABEL_3040_
	ret nc
	ld a, c
	sub $03
	ld (_RAM_C065_), a
	ret

_LABEL_2FF5_:
	res 0, (hl)
	ld hl, _RAM_C380_
	ld c, $05
	ld b, $04
	call _LABEL_3040_
	ld hl, _RAM_C3C0_
	ld c, $06
	ld b, $03
	call _LABEL_3040_
	ld a, $78
	ld (_RAM_C067_), a
	ret

_LABEL_3011_:
	ld c, $09
	jr +

_LABEL_3015_:
	ld c, $0A
+:
	push hl
	ld hl, (_RAM_C06F_)
	ld de, (_RAM_C31A_SpeedMiddle)
	add hl, de
	ld a, h
	sub $1B
	jr nc, +
	ld (_RAM_C06F_), hl
	pop hl
	ret

+:
	ld h, a
	ld (_RAM_C06F_), hl
	pop hl
	ld de, _RAM_C3C0_
	ld a, (de)
	or a
	jr z, +
	ld de, _RAM_C3E0_
	ld a, (de)
	or a
	ret nz
+:
	ld a, c
	ld (de), a
	dec (hl)
	ret

_LABEL_3040_:
	ld de, $0020
-:
	ld a, (hl)
	or a
	jp z, +
	add hl, de
	djnz -
	and a
	ret

+:
	ld (hl), c
	scf
	ret

; Data from 3050 to 30D2 (131 bytes)
.db $58, $30, $81, $30, $AA, $30, $D3, $30, $01
.dsb 40, $FF
.db $02
.dsb 13, $78
.db $7D, $82, $87, $8C, $91, $96, $9B, $A0, $A5, $AA, $B4, $C8, $FF, $C8, $B4, $A0
.db $8C
.dsb 10, $78
.db $02
.dsb 13, $64
.db $69, $6E, $73, $78, $7D, $82, $87, $8C, $91, $96, $9B, $A0, $FF, $B4, $78, $8C
.db $78, $6E, $64, $50, $46, $3C, $32, $2D, $2B, $28, $1E

; Data from 30D3 to 30FA (40 bytes)
_DATA_30D3_:
.dsb 13, $64
.db $69, $6E, $73, $78, $7D, $82, $87, $8C, $91, $96, $9B, $A0, $FF, $B4, $78, $8C
.db $78, $6E, $64, $50, $46, $3C, $32, $2D, $2B, $28, $1E

_LABEL_30FB_PatchRoadTilemap:
	ld iy, _RAM_C57E_
	ld de, _RAM_C034_
	ld ix, _DATA_31A9_
	ld hl, _DATA_31BB_RoadTilemapPatchData
	exx
	ld b, $09
_LABEL_310C_:
	exx
	push hl
	ld a, (iy+0)
	or a
	jp m, _LABEL_317F_
	rrca
	rrca
	rrca
	and $1F
	sub (ix+0)
	ld b, a
	jp c, _LABEL_319C_
	ld a, (de)
	sub b
	jp z, _LABEL_316D_
	jp p, _LABEL_314F_
_LABEL_3129_:
	neg
	ld c, b
	ld b, a
	ld a, c
	dec c
	ld (de), a
	push de
-:
	ld a, c
	add a, a
	add a, c
	ld c, $00
	ld d, c
	ld e, a
	add hl, de
	ld a, (hl)
	out (Port_VDPAddress), a
	inc hl
	ld a, (hl)
	out (Port_VDPAddress), a
	dec hl
	xor a
	push af
	pop af
	out (Port_VDPData), a
	dec hl
	dec hl
	dec hl
	djnz -
	pop de
	jp _LABEL_316D_

_LABEL_314F_:
	ld c, b
	ld b, a
	ld a, c
	ld (de), a
	push de
_LABEL_3154_:
	ld a, c
	add a, a
	add a, c
	ld c, $00
	ld d, c
	ld e, a
	add hl, de
	ld a, (hl)
	out (Port_VDPAddress), a
	inc hl
	ld a, (hl)
	out (Port_VDPAddress), a
	inc hl
	ld a, (hl)
	push af
	pop af
	out (Port_VDPData), a
	inc hl
	djnz _LABEL_3154_
	pop de
_LABEL_316D_:
	pop hl
	ld bc, $0008
	add iy, bc
	ld c, $4E
	add hl, bc
	inc ix
	inc ix
	inc de
	exx
	djnz _LABEL_310C_
	ret

_LABEL_317F_:
	neg
	ld bc, $0027
	add hl, bc
	rrca
	rrca
	rrca
	and $1F
	sub (ix+1)
	ld b, a
	jp c, _LABEL_319C_
	ld a, (de)
	sub b
	jp z, _LABEL_316D_
	jp p, _LABEL_314F_
	jp _LABEL_3129_

_LABEL_319C_:
	ld a, (de)
	or a
	jp z, _LABEL_316D_
	ld b, a
	xor a
	ld c, a
	ld (de), a
	push de
	jp _LABEL_3154_

; Data from 31A9 to 31BA (18 bytes)
_DATA_31A9_:
.db $0A, $0A, $09, $09, $08, $08, $07, $07, $06, $06, $05, $05, $04, $04, $03, $03
.db $02, $02

; Data from 31BB to 3478 (702 bytes)
_DATA_31BB_RoadTilemapPatchData:
; Seems to consist of pairs of
; (VRAM address), (byte to write)
.macro TilemapPatch args address, value
.dw address
.db value
.endm

  TilemapPatch($7BE8, $0C)
  TilemapPatch($7BE6, $0D)
  TilemapPatch($7BE4, $20)
  TilemapPatch($7BE2, $20)
  TilemapPatch($7BE0, $20)
  TilemapPatch($7BDE, $20)
  TilemapPatch($7BDC, $20)
  TilemapPatch($7BDA, $20)
  TilemapPatch($7BD8, $20)
  TilemapPatch($7BD6, $0D)
  TilemapPatch($7BD4, $0C)
  TilemapPatch($7BD2, $01)
  TilemapPatch($7BD0, $01)
  TilemapPatch($7BD4, $0C)
  TilemapPatch($7BD6, $0D)
  TilemapPatch($7BD8, $20)
  TilemapPatch($7BDA, $20)
  TilemapPatch($7BDC, $20)
  TilemapPatch($7BDE, $20)
  TilemapPatch($7BE0, $20)
  TilemapPatch($7BE2, $20)
  TilemapPatch($7BE4, $20)
  TilemapPatch($7BE6, $0D)
  TilemapPatch($7BE8, $0C)
  TilemapPatch($7BEA, $01)
  TilemapPatch($7BEC, $01)
  TilemapPatch($7C2A, $0F)
  TilemapPatch($7C28, $10)
  TilemapPatch($7C26, $20)
  TilemapPatch($7C24, $20)
  TilemapPatch($7C22, $20)
  TilemapPatch($7C20, $20)
  TilemapPatch($7C1E, $20)
  TilemapPatch($7C1C, $20)
  TilemapPatch($7C1A, $20)
  TilemapPatch($7C18, $20)
  TilemapPatch($7C16, $20)
  TilemapPatch($7C14, $10)
  TilemapPatch($7C12, $0F)
  TilemapPatch($7C12, $0F)
  TilemapPatch($7C14, $10)
  TilemapPatch($7C16, $20)
  TilemapPatch($7C18, $20)
  TilemapPatch($7C1A, $20)
  TilemapPatch($7C1C, $20)
  TilemapPatch($7C1E, $20)
  TilemapPatch($7C20, $20)
  TilemapPatch($7C22, $20)
  TilemapPatch($7C24, $20)
  TilemapPatch($7C26, $20)
  TilemapPatch($7C28, $10)
  TilemapPatch($7C2A, $0F)
  TilemapPatch($7C6C, $12)
  TilemapPatch($7C6A, $13)
  TilemapPatch($7C68, $20)
  TilemapPatch($7C66, $20)
  TilemapPatch($7C64, $20)
  TilemapPatch($7C62, $20)
  TilemapPatch($7C60, $20)
  TilemapPatch($7C5E, $20)
  TilemapPatch($7C5C, $20)
  TilemapPatch($7C5A, $20)
  TilemapPatch($7C58, $20)
  TilemapPatch($7C56, $20)
  TilemapPatch($7C54, $20)
  TilemapPatch($7C50, $12)
  TilemapPatch($7C52, $13)
  TilemapPatch($7C54, $20)
  TilemapPatch($7C56, $20)
  TilemapPatch($7C58, $20)
  TilemapPatch($7C5A, $20)
  TilemapPatch($7C5C, $20)
  TilemapPatch($7C5E, $20)
  TilemapPatch($7C60, $20)
  TilemapPatch($7C62, $20)
  TilemapPatch($7C64, $20)
  TilemapPatch($7C66, $20)
  TilemapPatch($7C68, $20)
  TilemapPatch($7CB0, $15)
  TilemapPatch($7CAE, $16)
  TilemapPatch($7CAC, $17)
  TilemapPatch($7CAA, $20)
  TilemapPatch($7CA8, $20)
  TilemapPatch($7CA6, $20)
  TilemapPatch($7CA4, $20)
  TilemapPatch($7CA2, $20)
  TilemapPatch($7CA0, $20)
  TilemapPatch($7C9E, $20)
  TilemapPatch($7C9C, $20)
  TilemapPatch($7C9A, $20)
  TilemapPatch($7C98, $20)
  TilemapPatch($7C8C, $15)
  TilemapPatch($7C8E, $16)
  TilemapPatch($7C90, $17)
  TilemapPatch($7C92, $20)
  TilemapPatch($7C94, $20)
  TilemapPatch($7C96, $20)
  TilemapPatch($7C98, $20)
  TilemapPatch($7C9A, $20)
  TilemapPatch($7C9C, $20)
  TilemapPatch($7C9E, $20)
  TilemapPatch($7CA0, $20)
  TilemapPatch($7CA2, $20)
  TilemapPatch($7CA4, $20)
  TilemapPatch($7CF2, $19)
  TilemapPatch($7CF0, $1A)
  TilemapPatch($7CEE, $1B)
  TilemapPatch($7CEC, $20)
  TilemapPatch($7CEA, $20)
  TilemapPatch($7CE8, $20)
  TilemapPatch($7CE6, $20)
  TilemapPatch($7CE4, $20)
  TilemapPatch($7CE2, $20)
  TilemapPatch($7CE0, $20)
  TilemapPatch($7CDE, $20)
  TilemapPatch($7CDC, $20)
  TilemapPatch($7CDA, $20)
  TilemapPatch($7CCA, $19)
  TilemapPatch($7CCC, $1A)
  TilemapPatch($7CCE, $1B)
  TilemapPatch($7CD0, $20)
  TilemapPatch($7CD2, $20)
  TilemapPatch($7CD4, $20)
  TilemapPatch($7CD6, $20)
  TilemapPatch($7CD8, $20)
  TilemapPatch($7CDA, $20)
  TilemapPatch($7CDC, $20)
  TilemapPatch($7CDE, $20)
  TilemapPatch($7CE0, $20)
  TilemapPatch($7CE2, $20)
  TilemapPatch($7D34, $1D)
  TilemapPatch($7D32, $1E)
  TilemapPatch($7D30, $1F)
  TilemapPatch($7D2E, $20)
  TilemapPatch($7D2C, $20)
  TilemapPatch($7D2A, $20)
  TilemapPatch($7D28, $20)
  TilemapPatch($7D26, $20)
  TilemapPatch($7D24, $20)
  TilemapPatch($7D22, $20)
  TilemapPatch($7D20, $20)
  TilemapPatch($7D1E, $20)
  TilemapPatch($7D1C, $20)
  TilemapPatch($7D08, $1D)
  TilemapPatch($7D0A, $1E)
  TilemapPatch($7D0C, $1F)
  TilemapPatch($7D0E, $20)
  TilemapPatch($7D10, $20)
  TilemapPatch($7D12, $20)
  TilemapPatch($7D14, $20)
  TilemapPatch($7D16, $20)
  TilemapPatch($7D18, $20)
  TilemapPatch($7D1A, $20)
  TilemapPatch($7D1C, $20)
  TilemapPatch($7D1E, $20)
  TilemapPatch($7D20, $20)
  TilemapPatch($7D76, $22)
  TilemapPatch($7D74, $23)
  TilemapPatch($7D72, $24)
  TilemapPatch($7D70, $20)
  TilemapPatch($7D6E, $20)
  TilemapPatch($7D6C, $20)
  TilemapPatch($7D6A, $20)
  TilemapPatch($7D68, $20)
  TilemapPatch($7D66, $20)
  TilemapPatch($7D64, $20)
  TilemapPatch($7D62, $20)
  TilemapPatch($7D60, $20)
  TilemapPatch($7D5E, $20)
  TilemapPatch($7D46, $22)
  TilemapPatch($7D48, $23)
  TilemapPatch($7D4A, $24)
  TilemapPatch($7D4C, $20)
  TilemapPatch($7D4E, $20)
  TilemapPatch($7D50, $20)
  TilemapPatch($7D52, $20)
  TilemapPatch($7D54, $20)
  TilemapPatch($7D56, $20)
  TilemapPatch($7D58, $20)
  TilemapPatch($7D5A, $20)
  TilemapPatch($7D5C, $20)
  TilemapPatch($7D5E, $20)
  TilemapPatch($7DB8, $26)
  TilemapPatch($7DB6, $27)
  TilemapPatch($7DB4, $28)
  TilemapPatch($7DB2, $20)
  TilemapPatch($7DB0, $20)
  TilemapPatch($7DAE, $20)
  TilemapPatch($7DAC, $20)
  TilemapPatch($7DAA, $20)
  TilemapPatch($7DA8, $20)
  TilemapPatch($7DA6, $20)
  TilemapPatch($7DA4, $20)
  TilemapPatch($7DA2, $20)
  TilemapPatch($7DA0, $20)
  TilemapPatch($7D84, $26)
  TilemapPatch($7D86, $27)
  TilemapPatch($7D88, $28)
  TilemapPatch($7D8A, $20)
  TilemapPatch($7D8C, $20)
  TilemapPatch($7D8E, $20)
  TilemapPatch($7D90, $20)
  TilemapPatch($7D92, $20)
  TilemapPatch($7D94, $20)
  TilemapPatch($7D96, $20)
  TilemapPatch($7D98, $20)
  TilemapPatch($7D9A, $20)
  TilemapPatch($7D9C, $20)
  TilemapPatch($7DFA, $2A)
  TilemapPatch($7DF8, $2B)
  TilemapPatch($7DF6, $2C)
  TilemapPatch($7DF4, $20)
  TilemapPatch($7DF2, $20)
  TilemapPatch($7DF0, $20)
  TilemapPatch($7DEE, $20)
  TilemapPatch($7DEC, $20)
  TilemapPatch($7DEA, $20)
  TilemapPatch($7DE8, $20)
  TilemapPatch($7DE6, $20)
  TilemapPatch($7DE4, $20)
  TilemapPatch($7DE2, $20)
  TilemapPatch($7DC2, $2A)
  TilemapPatch($7DC4, $2B)
  TilemapPatch($7DC6, $2C)
  TilemapPatch($7DC8, $20)
  TilemapPatch($7DCA, $20)
  TilemapPatch($7DCC, $20)
  TilemapPatch($7DCE, $20)
  TilemapPatch($7DD0, $20)
  TilemapPatch($7DD2, $20)
  TilemapPatch($7DD4, $20)
  TilemapPatch($7DD6, $20)
  TilemapPatch($7DD8, $20)
  TilemapPatch($7DDA, $20)

_LABEL_3479_:
	ld hl, _RAM_C2F2_
	ld a, (hl)
	or a
	ret nz
	ld hl, $0000
	ld a, (_RAM_C010_Course)
	add a, a
	add a, l
	ld l, a
	ld de, _DATA_78D5_CourseDataTable
	add hl, de ; Offset hl = pointer to start of course data
	ld e, (hl)
	inc hl
	ld d, (hl)
	ld a, (_RAM_C011_CourseDataIndex) ; Course segment? Counts up as we go
-:
	ld h, $00
	ld l, a
	ld c, a
	add hl, de ; Add to hl => hl points within the course data
	ld a, (hl)
	cp $FF ; Never happens?
	jp nz, +
	xor a
	ld (_RAM_C011_CourseDataIndex), a ; Reset counter when we get to $ff
	jp -

+:
	ld e, c ; Course segment index
	inc e
	ld d, a ; Looked up value in data
	and $0F ; Low nibble is >=4?
	cp $04
	jr nc, +
	inc hl ; If so, increment hl again
	inc e
	ld c, (hl) ; And read a byte to _RAM_C2F1_
	ld hl, _RAM_C2F1_
	ld (hl), c
+:
	ld hl, _RAM_C2F0_CurrentCourseSegment ; Save segment data here
	ld (hl), d
	ld hl, $0000
	ld a, (_RAM_C2F7_)
	ld (_RAM_C2F4_), a
	nop
	nop
	nop
	ld a, e
	ld (_RAM_C011_CourseDataIndex), a
	ld a, $FF
	ld (_RAM_C2F2_), a
	ld a, d ; low 5 bits are an index
	and $1F
	ld l, a
	ld h, $00
	add hl, hl
	ld bc, _DATA_34FC_ ; Table of words
	add hl, bc
	ld c, (hl)
	inc hl
	ld b, (hl)
	ld (_RAM_C2F5_), bc ; Value stored here
	bit 5, d ; Remaining bits are flags
	jr nz, +
	bit 7, d
	jr nz, ++
	bit 6, d
	ret z
	ld a, $05
	ld (_RAM_C04B_BackgroundIndex), a
	ret

+:
	ld a, $03
	ld (_RAM_C06C_CourseFlag5_LeftArrowSigns), a
	ret

++:
	ld a, $03
	ld (_RAM_C06D_CourseFlag7_RightArrowSigns), a
	ret

; Data from 34FC to 3531 (54 bytes)
_DATA_34FC_: ; indexed by course data type
.dw $0000, $0000, $0200, $0140, $0000, $0000, $0200, $0140
.dw $0200, $0140, $0200, $0000, $0000, $0000, $0000, $0000
.dw $0000, $0000, $FE00, $FEC0, $0000, $0000, $FE00, $FEC0
.dw $FE00, $FEC0, $FE00

_LABEL_3532_DrawSkyTilemap:
	ld de, _DATA_3544_CloudsTilemap
	ld hl, $7880
	call _LABEL_62F_DrawNullTerminatedTilemap
	ld de, _DATA_3CA9_EmptySkyTilemap
	ld hl, $7980
	jp _LABEL_62F_DrawNullTerminatedTilemap

; Data from 3544 to 35C5 (130 bytes)
_DATA_3544_CloudsTilemap:
.db 9, "   ", $88, $89, $8A, $8B, $8C, $20, $20, $91, $92, $93, $94
.dsb 21, ' '
.db $8D, $8E, $8F, $90, $20, $20, $20, $95, $96, $97, $98, $99, $20, $20, $91, $92
.db $93, $94
.dsb 28, ' '
.db $95, $96, $97, $98, $99, $20, $20, $20, $20, $20, $88, $89, $8A, $8B, $8C
.dsb 27, ' '
.db $8D, $8E, $8F, $90, $20, 0

_LABEL_35C6_:
	ld c, a
	ld a, (_RAM_C000_GameState)
	and $04
	ret nz
	ld a, c
	add a, a
	add a, c
	ld c, a
	ld b, $00
	ld hl, _DATA_3646_
	add hl, bc
	ld de, _RAM_C004_Score_BCD+2
	ld b, $03
	or a
-:
	ld a, (de)
	adc a, (hl)
	daa
	ld (de), a
	dec de
	dec hl
	djnz -
	ld a, $FF
	ld (_RAM_C072_), a
	ret

_LABEL_35EB_UpdateHighScore:
  ; Point at score and high score
	ld de, _RAM_C004_Score_BCD+2
	ld hl, _RAM_C4C1_HighScore_BCD+2
	ld b, $03 ; Bytes to compare
	xor a ; clear carry
-:
	ld a, (de)
	sbc a, (hl)
	dec hl
	dec de
	djnz -
	ret c ; Carry means score was less than the high score
	inc de
	inc hl
	ex de, hl
	ld bc, $0003
	ldir
	ret

_LABEL_3604_DrawScore:
	ld hl, _RAM_C072_
	ld a, (hl)
	or a
	ret z
	ld (hl), $00
	ld hl, $780C
	call VDPAddressToHL
	ld hl, _RAM_C004_Score_BCD
  ; fall through
  
_LABEL_3615_DrawBCDThreeBytes:
	ld bc, $0300 ; 3 bytes, leading blanks
_LABEL_3618_DrawBCD:
-:ld a, (hl)
	rrca ; First digit
	rrca
	rrca
	rrca
	call ++
	ld a, b
	dec a
	jr nz, +
	ld c, b
+:
	ld a, (hl)
	call ++
	inc hl
	djnz -
	ret

++:
	and $0F
	jr nz, +
	cp c
	jr nz, +
	ld a, ' ' ; $20
	jr ++

+:
	add a, '0' ; $30
	ld c, a
++:
	out (Port_VDPData), a
	ld a, $09
	push af
	pop af
	out (Port_VDPData), a
	ret

; Data from 3644 to 3645 (2 bytes)
.db $00, $00

; Data from 3646 to 3658 (19 bytes)
_DATA_3646_: ; Score bonuses?
.db $01, $00, $00
.db $02, $00, $00
.db $03, $00, $00
.db $04, $00, $01
.db $00, $00, $01
.db $00, $00, $00, $30

_LABEL_3659_DrawStartLights:
	ld hl, $7B84
	ld de, _DATA_36DD_Tilemap_StartLights
	ld bc, $0207
	call _LABEL_3708_EmitTilemapRectangle
	ld hl, $7BB6
	ld de, _DATA_36DD_Tilemap_StartLights
	ld bc, $0207
	call _LABEL_3708_EmitTilemapRectangle
	ld a, $04
	ld (_RAM_C049_StartLightPhase), a
	ld a, $AE ; Initial counter before lights come on
	ld (_RAM_C04A_StartLightTimer), a
	ld a, $05 ; Stage 1
	ld (_RAM_C064_TextTrigger), a
	ld a, $86 ; race start
	ld (_RAM_C100_SoundTrigger), a
	ret

_LABEL_3686_UpdateStartLights:
	ld a, (_RAM_C049_StartLightPhase)
	or a
	ret z
	ld hl, _RAM_C04A_StartLightTimer
	dec (hl)
	ret nz
	ld (hl), $30 ; Time between light changes
	dec a
	ld (_RAM_C049_StartLightPhase), a
	jp z, +
	dec a
	ld c, a
	add a, a
	add a, a
	add a, c
	ld l, a
	ld h, $00
	ld de, _DATA_36F9_LightTilemaps
	add hl, de
	ld c, (hl)
	inc hl
	ld e, (hl)
	inc hl
	ld d, (hl)
	inc hl
	ld a, (hl)
	inc hl
	ld h, (hl)
	ld l, a
	ld b, $02
	push hl
	push de
	push bc
	call _LABEL_3708_EmitTilemapRectangle
	pop bc
	pop de
	pop hl
	ld a, l
	add a, $32
	ld l, a
	call _LABEL_3708_EmitTilemapRectangle
	ret

+:; Counter got to 0, clear the items
	ld hl, $7B84
	ld de, $0100
	ld bc, $0207
	call _LABEL_3723_FillTilemapRect
	ld hl, $7BB6
	ld bc, $0207
	call _LABEL_3723_FillTilemapRect
	ld a, $0A ; 27 spaces
	ld (_RAM_C064_TextTrigger), a
	ret

; Data from 36DD to 36F2 (22 bytes)
_DATA_36DD_Tilemap_StartLights:
.db $74, $75 ; top
.db $78, $79 ; top light off
.db $7E, $7F ; middle light top off
.db $80, $81 ; middle light bottom off
.db $78, $79 ; bottom light off
.db $84, $85 ; leg
.db $86, $87 ; foot

_DATA_36EB_TilemapLight1:
.db $76, $77 ; top light on

_DATA_36ED_TilemapLight2:
.db $78, $79 ; top light off
.db $7A, $7B ; middle light top on
.db $7C, $7D ; middle light bottom on

_DATA_36F3_TilemapLight3:
.db $7E, $7F ; middle light top off
.db $80, $81 ; middle light bottom off
.db $82, $83 ; blue light on

; Data from 36F9 to 36F9 (1 bytes)
_DATA_36F9_LightTilemaps:
.table byte, word, byte, byte
.row 3, _DATA_36F3_TilemapLight3, $04, $7C ; Middle light off + bottom light on
.row 3, _DATA_36ED_TilemapLight2, $C4, $7B ; Top light off + middle light on
.row 1, _DATA_36EB_TilemapLight1, $C4, $7B ; Top light on

_LABEL_3708_EmitTilemapRectangle:
  ; Emit b bytes from de to VRAM address hl
	push bc
    rst $18	; VDPAddressToHL
-:
    ld a, (de) ; Emit a byte from de
    out (Port_VDPData), a
    ld a, $09 ; High byte of name table entry is sprite palette + high tileset
    push af
    pop af
    out (Port_VDPData), a
    inc de
    djnz -
	pop bc
  ; Then move down a row and repeat c times
	ld a, l
	add a, $40
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	dec c
	jr nz, _LABEL_3708_EmitTilemapRectangle
	ret

_LABEL_3723_FillTilemapRect:
	push bc
	rst $18	; VDPAddressToHL
-:
	ld a, e
	out (Port_VDPData), a
	ld a, d
	push af
	pop af
	out (Port_VDPData), a
	djnz -
	pop bc
	ld a, l
	add a, $40
	ld l, a
	ld a, h
	adc a, $00
	ld h, a
	dec c
	jr nz, _LABEL_3723_FillTilemapRect
	ret

_LABEL_373C_UpdateGearDisplay:
	ld hl, _RAM_C071_
	ld a, (_RAM_C318_Gear)
	cp (hl)
	ret z
	ld (hl), a
	add a, a
	add a, a
	ld l, a
	ld h, $00
	ld de, _DATA_376B_GearTiles
	add hl, de
	ex de, hl
	ld hl, $7822
	rst $18	; VDPAddressToHL
	ld a, (de)
	out (Port_VDPData), a
	inc de
	push af
	pop af
	ld a, (de)
	out (Port_VDPData), a
	inc de
	ld hl, $7862
	rst $18	; VDPAddressToHL
	ld a, (de)
	out (Port_VDPData), a
	inc de
	push af
	pop af
	ld a, (de)
	out (Port_VDPData), a
	ret

; Data from 376B to 3776 (12 bytes)
_DATA_376B_GearTiles:
.db $70, $09, $72, $0D, $71, $09, $71, $0D, $72, $09, $70, $0D

_LABEL_3777_UpdateLeftDistanceDisplay:
	ld hl, $7874
	rst $18	; VDPAddressToHL
	ld hl, _RAM_C060_LeftDistanceBCD
	ld a, (hl) ; Assume it's single-digit
	or $30 ; So this is the same as add a, $30
	out (Port_VDPData), a
	ld a, $09
	push af ; delay
	pop af
	out (Port_VDPData), a
	ld a, $51 ; decimal
	push af
	pop af
	out (Port_VDPData), a
	ld a, $09
	push af
	pop af
	out (Port_VDPData), a
	ld hl, _RAM_C061_LeftDistanceFractionBCD
	ld bc, $0101 ; 1 byte, leading zeroes
	jp _LABEL_3618_DrawBCD

_LABEL_379E_:
	ld hl, (_RAM_C060_LeftDistanceBCD)
	ld a, l
	or h
	ret z
  ; Add speed onto distance total
	ld hl, (_RAM_C02A_SpeedCopy)
	ld de, (_RAM_C062_DistanceTravelled2)
	add hl, de
	ld (_RAM_C062_DistanceTravelled2), hl
  ; Has it reached $8000?
	ld a, h
	cp $08
	ret c
  ; If so, zero it
	xor a
	ld (_RAM_C062_DistanceTravelled2+1), a
  ; And that takes away 0.01 distance
  ; Maths time...
  ; Speed is in km/h
  ; We add these every 1/60s, so 1 unit represents
  ; 1000/3600 = 0.0046296 metres travelled
  ; 2048 of these is 9.48 metres
  ; So 1 unit of "left" is 100 of these = 948m
  ; Close enough!
	ld hl, _RAM_C061_LeftDistanceFractionBCD
	ld a, (hl)
	sbc a, $01
	daa
	ld (hl), a
	dec hl
	ld a, (hl)
	sbc a, $00
	daa
	ld (hl), a
	or a
	jr nz, +
	inc hl
	ld a, (hl)
	cp $04
	jr nz, +
	ld a, $01
	ld (_RAM_C066_), a
+:
	ld hl, (_RAM_C02A_SpeedCopy)
	ld c, $04
	ld a, h
	or a
	ld a, l
	jr z, +
	cp $2C
	jr nc, ++
	dec c
	cp $15
	jr nc, ++
	dec c
	jr ++

+:
	ld c, $01
	cp $96
	jr nc, ++
	dec c
	or a
	ret z
++:
	ld a, c
	jp _LABEL_35C6_

_LABEL_37F6_MaybeSlowLoadSceneryTiles:
	ld a, (_RAM_C069_ReloadBikeSprites)
	or a
	ret nz
	ld a, (_RAM_C068_RoadsideSceneryLoadIndex)
	or a
	ret z
	dec a
	jr nz, +
	ld a, (_RAM_C007_StageNumber)
	cp $04
	ld a, $00
	jr nz, +
	ld a, $03
	ld (_RAM_C06A_LoadGoSign), a
	xor a
+:
	ld (_RAM_C068_RoadsideSceneryLoadIndex), a
	add a, a ; x16
	add a, a
	add a, a
	add a, a
	ld l, a
	ld h, $00
	add hl, hl ; ...x64 -> offset of target
	add hl, hl
	ex de, hl
	ld a, (_RAM_C007_StageNumber)
	add a, a
	ld l, a
	ld h, $00
	ld bc, _DATA_3839_RoadsideArtLocations
	add hl, bc
	ld c, (hl)
	inc hl
	ld b, (hl) ; bc = source
	ld hl, $5D40 ; start of roadside art tiles
	add hl, de
	ex de, hl
	add hl, bc
	ld bc, $40BE ; 64 bytes = one sprite's pair of tiles
	jp WriteDataToVDP

; Pointer Table from 3839 to 3842 (5 entries, indexed by _RAM_C007_StageNumber)
_DATA_3839_RoadsideArtLocations:
.dw _RAM_C700_RAMTiles+32*0  ; $c700, pillars
.dw _RAM_C700_RAMTiles+32*12 ; $c880, bushes
.dw _RAM_C700_RAMTiles+32*28 ; $ca80, cacti
.dw _RAM_C700_RAMTiles+32*50 ; $cd40, lamp posts
.dw _RAM_C700_RAMTiles+32*0  ; $c700, pillars

_LABEL_3843_MaybeReloadBikeSprites:
	ld a, (_RAM_C069_ReloadBikeSprites)
	or a
	ret z
	dec a
	ld (_RAM_C069_ReloadBikeSprites), a
	add a, a
	add a, a
	add a, a
	add a, a
	ld l, a
	ld h, $00
	add hl, hl
	add hl, hl
	add hl, hl
	ex de, hl
	ld hl, _RAM_D000_
	ld a, (_RAM_C06E_)
	or a
	jr nz, +
	ld hl, _RAM_D8A0_BikeSpriteTiles
+:
	add hl, de
	ex de, hl
	ld bc, $4CC0
	add hl, bc
	ld bc, $80BE
	ex de, hl
	jp WriteDataToVDP

_LABEL_3870_MaybeReloadBikeSprites:
	ld a, (_RAM_C069_ReloadBikeSprites)
	or a
	ret nz
	ld a, (_RAM_C06A_LoadGoSign)
	or a
	ret z
	dec a
	ld (_RAM_C06A_LoadGoSign), a
	add a, a
	add a, a
	add a, a
	add a, a
	ld l, a
	ld h, $00
	add hl, hl
	add hl, hl
	ex de, hl
	ld hl, _RAM_D700_
	ld a, (_RAM_C007_StageNumber)
	cp $04
	jr z, +
	ld hl, _RAM_D7E0_GoSignTiles
+:
	add hl, de
	ex de, hl
	ld bc, $4400
	add hl, bc
	ld bc, $40BE
	ex de, hl
	jp WriteDataToVDP

_LABEL_38A2_UpdateDistance:
	ld hl, (_RAM_C02A_SpeedCopy)
	ld de, (_RAM_C057_DistanceTravelled1)
	add hl, de
	ld (_RAM_C057_DistanceTravelled1), hl
	ld a, h
	cp d
	jr nz, +
	ld hl, (_RAM_C05A_)
	ld de, (_RAM_C05C_)
	add hl, de
	ld (_RAM_C05A_), hl
	ret

+:
	ld hl, (_RAM_C2F5_)
	bit 7, h
	jr z, +
	ld a, l
	cpl
	ld l, a
	ld a, h
	cpl
	ld h, a
	inc hl
	ld a, l
	srl h
	rra
	srl h
	rra
	neg
	ld e, a
	ld d, $FF
	jr nz, ++
	inc d
	jr ++

+:
	ld a, l
	srl h
	rra
	srl h
	rra
	ld d, $00
	ld e, a
++:
	ld hl, (_RAM_C05C_)
	add hl, de
	ld de, (_RAM_C05A_)
	add hl, de
	ld (_RAM_C05A_), hl
	ld hl, (_RAM_C2F5_)
	ld d, l
	ld c, h
	ld a, (_RAM_C053_)
	add a, d
	ld (_RAM_C053_), a
	ld hl, (_RAM_C051_XScroll_BackgroundScenery)
	ld d, h
	ld e, l
	ld b, $00
	bit 7, c
	jr z, +
	ld b, $FF
+:
	adc hl, bc
	or a
	sbc hl, de
	ld a, l
	ld (_RAM_C026_), a
	ld a, (_RAM_C026_)
	or a
	ret z
	ld e, a
	ld d, $00
	jp p, +
	dec d
+:
	ld c, e
	ld hl, (_RAM_C051_XScroll_BackgroundScenery)
	ex de, hl
	add hl, de
	res 1, h
	ld a, h
	cp d
	jr z, +
	push hl
	push de
	ld a, (_RAM_C04B_BackgroundIndex)
	add a, a
	ld e, a
	ld d, $00
	ld hl, _DATA_399D_BackgroundsTable
	add hl, de
	ld e, (hl)
	inc hl
	ld d, (hl)
	ex de, hl
	ld (_RAM_C04D_BackgroundDataPointer), hl
	pop de
	pop hl
+:
	ld (_RAM_C051_XScroll_BackgroundScenery), hl
	ld a, e
	and $F8
	ld b, a
	ld a, l
	and $F8
	cp b
	ret z
	ld a, (_RAM_C026_)
	or a
	ld a, l
	jp p, +
	ld a, e
+:
	rrca
	rrca
	and $3E
	ld c, a
	ld b, $00
	ex de, hl
	ld hl, $7A40
	add hl, bc
	ex de, hl
	srl h
	rr l
	ld a, l
	rra
	rra
	and $3F
	ld c, a
	ld a, (_RAM_C026_)
	or a
	jp p, +
	ld a, c
	add a, $21
	and $3F
	ld c, a
+:
	ld a, c
	add a, a
	add a, c
	ld c, a
	ld b, $00 ; bc = index * 3
	ld hl, (_RAM_C04D_BackgroundDataPointer)
	add hl, bc
	ex de, hl
	rst $18	; VDPAddressToHL
	ld a, (de)
	out (Port_VDPData), a
	inc de
	ld a, l
	add a, $40
	ld l, a
	rst $18	; VDPAddressToHL
	ld a, (de)
	out (Port_VDPData), a
	inc de
	ld a, l
	add a, $40
	ld l, a
	rst $18	; VDPAddressToHL
	ld a, (de)
	out (Port_VDPData), a
	ret

; Data from 399D to 39A8 (12 bytes)
_DATA_399D_BackgroundsTable:
.dw _DATA_39A9_Stage1Background
.dw _DATA_3A69_Stage2Background
.dw _DATA_3B29_Stage3Background
.dw _DATA_3BE9_Stage4Background
.dw _DATA_39A9_Stage1Background
.dw _DATA_3CAA_BlankBackground

; Backgrounds are 192 bytes per stage, column-wise for 3 rows x 64 columns
_DATA_39A9_Stage1Background:
.db " ", " ", " "
.db " ", " ", $9A
.db " ", " ", $9B
.db " ", " ", $9C
.db " ", $A1, $9D
.db " ", $A2, $9E
.db " ", $9C, $9F
.db " ", $A3, $A0
.db " ", $A4, $9E
.db " ", $9C, $9E
.db " ", $9C, $9F
.db " ", $A3, $A0
.db $9A, $9D, $9D
.db $A5, $9D, $9E
.db $A6, $9E, $9F
.db $A7, $9F, $A0
.db " ", $A4, $9E
.db " ", $A5, $9F
.db " ", $A6, $A0
.db " ", $A7, $9D
.db " ", " ", $A0
.db " ", " ", $A4
.db " ", " ", $9C
.db " ", " ", $A3
.db " ", " ", $9D
.db " ", " ", $A4
.db " ", " ", $A5
.db " ", " ", $A6
.db " ", " ", $A7
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", $A8
.db " ", " ", $A8
.db " ", " ", $AA
.db " ", $A9, $AB
.db " ", " ", $AB
.db " ", " ", $AB
.db " ", " ", $AB
.db " ", " ", $A8
.db " ", " ", $A8
.db " ", " ", $A8
.db " ", " ", " "
.db " ", " ", $9A
.db " ", " ", $9B
.db " ", " ", $9C
.db " ", " ", $9D
.db " ", " ", $A4
.db " ", " ", $A5
.db " ", " ", $A6
.db " ", " ", $A7
.db " ", " ", $9A
.db " ", " ", $9B
.db " ", " ", $9C
.db " ", $A1, $9D
.db " ", $A2, $9E
.db " ", $9C, $9F
.db " ", $A3, $9D
.db " ", $A4, $9E
.db " ", $A6, $9F
.db " ", " ", $A4
.db " ", " ", $A6
.db " ", " ", " "

_DATA_3A69_Stage2Background:
.db " ", " ", $B2
.db " ", " ", $9B
.db " ", " ", $9C
.db " ", " ", $9D
.db " ", " ", $A4
.db " ", " ", $A5
.db " ", " ", $A6
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AD
.db " ", " ", $AE
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $B0
.db " ", " ", $AE
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $9A
.db " ", " ", $9B
.db " ", " ", $9C
.db " ", $9A, $9D
.db " ", $A7, $9E
.db " ", " ", $A4
.db " ", " ", $A5
.db " ", " ", $A6
.db " ", " ", $9A
.db " ", " ", $9B
.db " ", " ", $A5
.db " ", " ", $A6
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AF
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AF
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $B1
.db " ", " ", $AE
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $AC
.db " ", " ", $9A
.db " ", " ", $A2
.db " ", " ", $A5
.db " ", " ", $A6
.db " ", " ", $A7

_DATA_3B29_Stage3Background:
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", $B2
.db " ", " ", $B3
.db " ", " ", $B4
.db " ", " ", $B5
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", $B2
.db " ", $B8, $B3
.db $B6, $B9, $BB
.db $B7, $BA, $BC
.db " ", " ", $B4
.db " ", " ", $B5
.db " ", " ", $B2
.db " ", $B8, $B3
.db " ", $B9, $BB
.db " ", $BA, $BC
.db " ", $BB, $BB
.db " ", $BA, $BB
.db " ", $B6, $B9
.db " ", $B7, $BA
.db " ", $B8, $B3
.db " ", $B4, $BB
.db " ", $BA, $BB
.db " ", " ", $B4
.db " ", " ", $B5
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", $B2
.db " ", $B8, $B3
.db " ", $B9, $BB
.db " ", $BA, $BC
.db " ", " ", $B4
.db " ", $B8, $B3
.db " ", $BA, $BB
.db " ", $B4, $BC
.db " ", " ", $B4
.db " ", $B2, $BB
.db " ", $B3, $BC
.db " ", $BA, $BC
.db " ", $B7, $BA
.db " ", " ", $B4
.db " ", " ", $B5
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", " "
.db " ", " ", $B2
.db " ", $B8, $B3
.db $B6, $B9, $BB
.db $B7, $BA, $BC
.db " ", " ", $B4
.db " ", " ", $B5
.db " ", " ", " "
.db " ", " ", $B2
.db " ", $B6, $B9
.db " ", $B7, $BA
.db " ", " ", $B4
.db " ", " ", $B5

_DATA_3BE9_Stage4Background:
.db " ", " ", $BD
.db " ", " ", $BD
.db $BE, $BF, $F0
.db $F5, $F0, $F4
.db $BE, $BF, $F0
.db $F1, $F4, $BF
.db " ", $F3, $F0
.db $F6, $F7, $F2
.db $BE, $F0, $BF
.db " ", " ", $BD
.db " ", $F3, $F0
.db " ", " ", $BD
.db " ", " ", $BD
.db $F6, $F4, $BF
.db $F0, $BF, $F0
.db $F5, $F0, $F4
.db $F0, $BF, $F4
.db $BE, $F0, $F0
.db " ", $F5, $BF
.db $F1, $F0, $F0
.db $F1, $BF, $BF
.db " ", " ", $F5
.db $F6, $F7, $F4
.db $BE, $F0, $BF
.db $F5, $F4, $F4
.db $F3, $BF, $BF
.db $BE, $F0, $F4
.db " ", " ", $BD
.db " ", $F3, $F0
.db " ", " ", $BD
.db " ", " ", $BD
.db " ", " ", $BD
.db " ", " ", $BD
.db $F1, $BF, $BF
.db $BE, $F4, $F0
.db $F1, $F0, $BF
.db $BF, $F0, $F4
.db $F5, $BF, $F0
.db $BE, $F4, $BF
.db $F6, $F0, $BF
.db $F3, $BF, $F0
.db " ", $F3, $F4
.db " ", $F5, $F4
.db " ", " ", $BD
.db " ", " ", $BD
.db " ", $F1, $F0
.db " ", $F5, $BF
.db $BE, $F0, $BF
.db $F1, $F4, $F4
.db $F5, $BF, $BF
.db $F0, $F4, $F4
.db " ", $F3, $F0
.db $F6, $BF, $F4
.db $F5, $BF, $F0
.db " ", $F5, $BF
.db $F1, $BF, $F0
.db $BE, $F4, $F4
.db $F0, $F0, $F0
.db " ", $F3, $BF
.db $BE, $BF, $F0
.db " ", $F5, $BF
.db " ", $F5, $F4
.db $F1, $F0, $BF
.db " ", " ", $BD

_DATA_3CA9_EmptySkyTilemap:
; We frame the 192B of blank tilemap with a high byte and a 0 terminator
.db 9 ; High byte

_DATA_3CAA_BlankBackground:
.dsb 192, ' '

.db 0

_LABEL_3D6B_LoadStagePalette:
	ld a, (_RAM_C05E_LastPaletteLoadStageNmber)
	ld b, a
	ld a, (_RAM_C007_StageNumber)
	cp b
	ret z
	ld (_RAM_C05E_LastPaletteLoadStageNmber), a

_LABEL_3D77_LoadStagePalettes:
  ; a*4
	add a, a
	add a, a
	push af
    add a, a ; x8
    ld l, a
    ld h, $00
    ld de, _DATA_3DDA_SceneryPalettes
    add hl, de
    ld de, $C010
    ld b, $08
    call WriteDataToVDP
	pop af
	ld l, a
	ld h, $00
	ld de, _DATA_3E02_GroundPalettes
	add hl, de
	ld de, $C000
	ld b, $04
	jp WriteDataToVDP

; Data from 3D9A to 3DB9 (32 bytes)
_DATA_3D9A_InGameBasePalette:
.db $14, $04, $08, $0C, $3F, $3F, $03, $03, $3F, $3F, $3F, $3F, $14, $14, $14, $14
.db $38, $00, $00, $2C, $28, $24, $00, $0C, $3F, $27, $30, $08, $00, $03, $0F, $15

; Data from 3DBA to 3DD9 (32 bytes)
_DATA_3DBA_TitleScreenPalette:
.db $00, $04, $08, $0C, $15, $15, $15, $19, $3F, $19, $3F, $3F, $00, $03, $0F, $03
.db $00, $3F, $29, $25, $15, $14, $10, $00, $0F, $27, $30, $08, $00, $03, $3F, $00

; Data from 3DDA to 3E01 (40 bytes)
_DATA_3DDA_SceneryPalettes:
.db $38, $00, $2A, $0C, $08, $04, $3F, $2A
.db $38, $00, $2A, $1C, $18, $14, $3F, $2A
.db $38, $00, $2A, $0B, $0A, $06, $3F, $2A
.db $10, $00, $2A, $15, $26, $00, $10, $10
.db $07, $00, $2A, $0E, $0A, $06, $1F, $1B

_DATA_3E02_GroundPalettes: ; Middle pointer again? Scenery paletes, 7 x 4 bytes
.db $14, $04, $08, $0C
.db $14, $05, $09, $0D
.db $14, $06, $0A, $0E
.db $14, $10, $20, $30
.db $14, $16, $1A, $1B

_LABEL_3E16_:
	ld bc, $003C
	ld a, (_RAM_C000_GameState)
	and $04
	jr nz, _LABEL_3E2D_
	ld a, $01 ; Game Over
	ld (_RAM_C064_TextTrigger), a
	ld bc, $0438 ; time to wait before going back to title screen, 18s
	ld a, $89 ; game over
	ld (_RAM_C100_SoundTrigger), a
_LABEL_3E2D_:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	push bc
	call _LABEL_2509_
	pop bc
	ld a, (_RAM_C001_Buttons)
	cpl
	ld e, a
	ld a, (_RAM_C01A_Buttons_PreviousFrame)
	and e
	and $30
	jr nz, +
	dec bc
	ld a, b
	or c
	jr nz, _LABEL_3E2D_
+:
	call _LABEL_35EB_UpdateHighScore
	jp _LABEL_BE_

_LABEL_3E4B_MaybeDrawText:
	ld hl, _RAM_C064_TextTrigger
	ld a, (hl)
	or a
	ret z
	ld (hl), $00
	add a, a ; Multiply by 4
	add a, a
	ld l, a
	ld h, $00
	ld de, _DATA_3E99_TextTable - 4 ; $3E95
	add hl, de
  ; 4 bytes per entry, read to de, hl
	ld e, (hl)
	inc hl
	ld d, (hl)
	inc hl
	ld a, (hl)
	inc hl
	ld h, (hl)
	ld l, a
	ld a, (_RAM_C051_XScroll_BackgroundScenery)
	rrca
	rrca
	and $3E
	ld c, a
	ld b, $00
	add hl, bc
	ld a, h
	cp $7A
	jr c, +
  ; If past $7a00, subtract 32, to make it wrap
	ld h, $79
	ld a, l
	sub $40
	ld l, a
+:
	call VDPAddressToHL
-:
	ld a, (de)
	or a
	ret z
	out (Port_VDPData), a
	inc de
	inc hl
	inc hl
	push af
	pop af
	ld a, $09
	out (Port_VDPData), a
	ld a, h
	cp $7A
	jr c, -
	ld hl, $79C0
	call VDPAddressToHL
	jr -

; Data from 3E98 to 3E98 (1 bytes)
.db $C9 ; Unused ret?

; Pointer Table from 3E99 to 3EC0 (20 entries, indexed by _RAM_C064_TextTrigger)
_DATA_3E99_TextTable:
; Data address, VDP address
.dw _DATA_3EC1_GameOverText,                TileMapWriteAddress(11, 7)
.dw _DATA_3ECB_CongratulationsText,         TileMapWriteAddress(8, 7)
.dw _DATA_3EDC_ChallengeTheNextCourseText,  TileMapWriteAddress(3, 7)
.dw _DATA_3EF6_32SpacesText,                TileMapWriteAddress(0, 7)
.dw _DATA_3F17_Stage1Text,                  TileMapWriteAddress(6, 7)
.dw _DATA_3F2B_Stage2Text,                  TileMapWriteAddress(6, 7)
.dw _DATA_3F3F_Stage3Text,                  TileMapWriteAddress(3, 7)
.dw _DATA_3F5B_Stage4Text,                  TileMapWriteAddress(5, 7)
.dw _DATA_3F72_Stage5Text,                  TileMapWriteAddress(6, 7)
.dw _DATA_3EFB_27SpacesText,                TileMapWriteAddress(3, 7)

_DATA_3EC1_GameOverText:
.asc "GAME OVER", 0
_DATA_3ECB_CongratulationsText:
.asc "CONGRATULATIONS!", 0
_DATA_3EDC_ChallengeTheNextCourseText:
.asc "CHALLENGE THE NEXT COURSE", 0
_DATA_3EF6_32SpacesText:
.asc "     " ; Runs into
_DATA_3EFB_27SpacesText:
.asc "                           ", 0
_DATA_3F17_Stage1Text:
.db $2e ; '1'
.asc "st STAGE -CIRCUIT-", 0
_DATA_3F2B_Stage2Text:
.db $2f ; '2'
.asc "nd STAGE -SEASIDE-", 0
_DATA_3F3F_Stage3Text:
.db $3c ;'3'
.asc "rd STAGE -MONUMENT VALLEY-", 0
_DATA_3F5B_Stage4Text:
.db $40 ; '4'
.asc "th STAGE -CITY NIGHT-", 0
_DATA_3F72_Stage5Text:
.asc "LAST STAGE -CIRCUIT-", 0

_LABEL_3F87_:
	ld a, $02 ; Congratulations
	ld (_RAM_C064_TextTrigger), a
	ld hl, _RAM_C380_
	ld de, $001F
	ld b, $04
	xor a
-:
	ld (hl), a
	inc hl
	ld (hl), a
	add hl, de
	djnz -
	ld bc, $012C ; 5s wait
	ld a, $88 ; congratulations
	ld (_RAM_C100_SoundTrigger), a
-:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	push bc
	call _LABEL_2509_
	pop bc
	dec bc
	ld a, c
	or b
	jr nz, -
	ld a, (_RAM_C00D_TimeLeft)
	or a
	jr nz, +
-:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	call _LABEL_2509_
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld a, l
	or h
	jr nz, -
	jr ++

+:
	ld b, $1E
-:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	push bc
	call _LABEL_2509_
	pop bc
	djnz -
	ld hl, $C00D
--:
	push hl
	ld b, $08
-:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	push bc
    call _LABEL_2509_
	pop bc
	djnz -
	ld a, $05
	call _LABEL_35C6_
	ld a, $87 ; time count down
	ld (_RAM_C100_SoundTrigger), a
	pop hl
	dec (hl)
	jr nz, --
++:
	ld b, $78
-:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	push bc
    call _LABEL_2509_
	pop bc
	djnz -
	ld a, $03 ; Challenge the next course
	ld (_RAM_C064_TextTrigger), a
-:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	call _LABEL_2509_
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld a, l
	or h
	jr nz, -
	ld b, $B4
-:
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	push bc
    call _LABEL_2509_
	pop bc
	djnz -
	ld a, $04 ; 32 spaces
	ld (_RAM_C064_TextTrigger), a
	ld hl, _RAM_C010_Course
	ld a, (hl)
	inc a
	cp $08
	jr c, +++
	ld a, (_RAM_C4C0_Level)
	inc a
	cp $03
	jr c, +
	ld a, (_RAM_C074_TimePerStage)
	sub $02
	cp $32
	jr c, ++
	ld (_RAM_C074_TimePerStage), a
	jr ++

+:
	ld (_RAM_C4C0_Level), a
++:
	xor a
+++:
	ld (hl), a
	ld a, 60 ; $3C
	ld (_RAM_C00D_TimeLeft), a
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	ld a, $80
	ld (_RAM_C000_GameState), a
	ld a, $64
	ld (_RAM_C067_), a
	ld a, $03
	ld (_RAM_C06A_LoadGoSign), a
	jp _LABEL_10D_



_LABEL_404C_:	; unused
	jp _LABEL_4131_InitialiseLow10VoiceData

_LABEL_404F_SoundUpdate:
; Called once per frame

  ; Check for a new trigger
	ld a, (_RAM_C100_SoundTrigger)
	cp $81
	jr z, _Sound81
  ; Not $81
  ; Check trigger
	call _LABEL_43C0_CheckForNewSoundTrigger
  ; Update engine sounds even when not active
	call _LABEL_4239_UpdateEngineSounds
	ld ix, _RAM_C110_Voices.3 ; $c150 ; Do not process voices 1 and 2 = engine tones
	ld b, 12 ; $0C ; channel count
	jp _LABEL_4469_UpdateSoundLoop

_Sound81:
  ; In-game motorcycle engine noise mode
	call _LABEL_4081_CallSoundFunctionPointerIfNotZero
	call _LABEL_4239_UpdateEngineSounds
	ld ix, (_RAM_C108_VoicePointer1)
	call _LABEL_413C_UpdateVoice_SFX
	ld ix, (_RAM_C10A_VoicePointer2)
	call _LABEL_413C_UpdateVoice_SFX
	ld ix, _RAM_C110_Voices.3 ; $c150
	call _LABEL_41D1_SFXAndMusicSharedSoundCode
	ret

+:
_LABEL_4081_CallSoundFunctionPointerIfNotZero
	ld hl, (_RAM_C101_SoundFunctionPointer)
	ld a, l
	or h
	ret z
	jp (hl)

_LABEL_4088_SoundFunction_OvertakeHi:
	ld bc, $0003
	call _LABEL_40F5_CheckFlagsMask
	ld hl, _DATA_4728_OvertakeHi1
	ld (_RAM_C110_Voices.4.dataPtr), hl
	ld hl, _DATA_4770_OvertakeHi2
	ld (_RAM_C110_Voices.5.dataPtr), hl
	ld hl, _RAM_C110_Voices.4 ; $C170
	ld de, _RAM_C110_Voices.5 ; $C190
	jr _LABEL_4103_SetSFXVoicePointers

_LABEL_40A2_SoundFunction_OvertakeLo:
	ld hl, _DATA_474F_OvertakeLo1
	ld (_RAM_C110_Voices.4.dataPtr), hl
	ld hl, _DATA_4794_OvertakeLo2
	ld (_RAM_C110_Voices.5.dataPtr), hl
	jr _LABEL_410A_SoundFunctionEnd

_LABEL_40B0_SoundFunction_Bump:	
	ld bc, $0102 ; If flags & 2, flags |= 1, else return
	call _LABEL_40F5_CheckFlagsMask
	ld hl, _DATA_47B5_Bump1
	ld (_RAM_C110_Voices.6.dataPtr), hl ; _RAM_C1B3_
	ld hl, _DATA_47CA_Bump2
	ld (_RAM_C110_Voices.7.dataPtr), hl ; _RAM_C1D3_
	ld hl, _RAM_C110_Voices.6 ; $C1B0
	ld de, _RAM_C110_Voices.7 ; $C1D0
	jr _LABEL_4103_SetSFXVoicePointers

_LABEL_40CA_SoundFunction_Skid:	
	ld bc, $0102 ; If flags & 2, flags |= 1, else return
	call _LABEL_40F5_CheckFlagsMask
  ; These are already set?
	ld hl, _DATA_47E2_Skid1
	ld (_RAM_C110_Voices.8.dataPtr), hl ; _RAM_C1F3_
	ld hl, _DATA_47F5_Skid2
	ld (_RAM_C110_Voices.9.dataPtr), hl ; _RAM_C213_
	ld hl, _RAM_C110_Voices.8 ; $C1F0
	ld de, _RAM_C110_Voices.9 ; $C210
	jr _LABEL_4103_SetSFXVoicePointers

_LABEL_40E4_SoundFunction_GoSign:
	ld bc, $0200
	call _LABEL_40F5_CheckFlagsMask
	ld hl, _DATA_480C_GoSign
	ld (_RAM_C110_Voices.10.dataPtr), hl ; _RAM_C233_
	ld hl, _RAM_C110_Voices.10 ; $c230
	jr ++

_LABEL_40F5_CheckFlagsMask:
	ld a, (_RAM_C107_FlagsMask)
	and c
	jr z, +
	pop af
	jr _LABEL_410A_SoundFunctionEnd

+:
	or b
	ld (_RAM_C107_FlagsMask), a
	ret

_LABEL_4103_SetSFXVoicePointers:
	ld (_RAM_C10A_VoicePointer2), de
++:
	ld (_RAM_C108_VoicePointer1), hl
_LABEL_410A_SoundFunctionEnd:
  ; Clear pointer as we are done
	ld hl, $0000
	ld (_RAM_C101_SoundFunctionPointer), hl
	ret

_LABEL_4111_SoundFunction_Engine:
	call _LABEL_461C_ResetChannels11To14
	ld a, %11100111 ; $E7 ; Channel 3, volume 7
	out (Port_PSG), a
	ld a, $88 ; Enabled
	ld (_RAM_C110_Voices.3.flags), a ; $c150
	ld hl, $0080
	ld (_RAM_C110_Voices.3.PSGTone), hl ; $c15f
	ld hl, $033D
	ld (_RAM_C110_Voices.1.PSGTone), hl ; $c11f
	ld de, _RAM_C110_Voices.2 ; $c130
	ld hl, _RAM_C110_Voices.1 ; $c110
	jr _LABEL_4103_SetSFXVoicePointers

_LABEL_4131_InitialiseLow10VoiceData:
	ld hl, _DATA_46CB_Low10VoiceInitialisationData
	ld de, _RAM_C110_Voices.1 ; $c110
	ld b, $0A ; 10 channels
	jp _LABEL_444B_LoadVoiceData

_LABEL_413C_UpdateVoice_SFX:
	ld a, (ix+Voice.durCounter)
	inc a
	ld (ix+Voice.durCounter), a
	sub (ix+Voice.duration)
	jp nz, _LABEL_41D1_SFXAndMusicSharedSoundCode
  ; Duration expired, reset it
	ld e, (ix+Voice.dataPtr+0)
	ld d, (ix+Voice.dataPtr+1)
_LABEL_414F_GetNextSoundByte2:
	ld a, (de)  ; consume a byte of sound data
	inc de
	cp $E0
	jp nc, _JumpToSoundRoutine ;  if read byte >= $e0: it is a sound routine, so go execute it
  ; Emit data as raw sound tone values, no note lookup!
	ld (ix+Voice.PSGTone+1), a
	ld a, (de)
	inc de
	ld (ix+Voice.PSGTone+0), a
  ; Check for pitch bend
	bit 5, (ix+Voice.flags)
	jr z, +
_readPitchBend:
	ld a, (de)
	inc de
	ld (ix+Voice.pitchBend), a
+:
	ld a, (de)
	inc de
	ld (ix+Voice.duration), a
	ld (ix+Voice.dataPtr+0), e
	ld (ix+Voice.dataPtr+1), d
	xor a
	ld (ix+Voice.durCounter), a
	jp _LABEL_41D1_SFXAndMusicSharedSoundCode

_JumpToSoundRoutine:
	cp $E0
	jr z, +
	cp $E1
	jr z, +++++
	cp $E8
	jr z, ++
	cp $E9
	jr z, +++
	cp $E5
	jr z, ++++
	jp _LABEL_41D1_SFXAndMusicSharedSoundCode

+:
; E0 xx = volume x
	ld a, (de)
	ld (ix+Voice.volume), a
	inc de
	jp _LABEL_414F_GetNextSoundByte2

++:
; E8 = enable pitch bend
	set 5, (ix+Voice.flags)
	jp _LABEL_414F_GetNextSoundByte2

+++:
; E9 = disable pitch bend
	res 5, (ix+Voice.flags)
	jp _LABEL_414F_GetNextSoundByte2

++++:
; E5 xx xx = jump to xx
	ex de, hl
	ld e, (hl)
	inc hl
	ld d, (hl)
	jp _LABEL_414F_GetNextSoundByte2

+++++:
; E1 x = set flags mask x and end?
	call _LABEL_4612_Mute
	ld a, (de)
	ld hl, _DATA_460E_FlagsMaskTable
	ld c, a
	ld b, $00
	add hl, bc
	ld a, (_RAM_C107_FlagsMask)
	and (hl)
	ld (_RAM_C107_FlagsMask), a
	xor a
	ld (ix+Voice.durCounter), a
	ld hl, _RAM_C110_Voices.1 ; $c110
	ld (_RAM_C108_VoicePointer1), hl
	ld hl, _RAM_C110_Voices.2 ; $c130
	ld (_RAM_C10A_VoicePointer2), hl
_LABEL_41D1_SFXAndMusicSharedSoundCode: ; shared between SFX and music from here on
	ld e, (ix+Voice.PSGTone)
	ld d, (ix+Voice.PSGTone+1)
	ld a, e
	or d
	jr nz, +
	ld l, $0F ; if tone = 0, silence the volume
	jp _LABEL_4230_SetAttenuationToL

+:
	bit 5, (ix+Voice.flags)
	jr z, +++
_applyPitchBend:
  ; Apply pitch bend
	ld a, e
	ld c, (ix+Voice.pitchBend)
	sub c ; Subtract it
	bit 7, c ; Was it a negative number?
	jr z, +
	jr c, ++
	inc d ; We subtracted a negative number didn't carry; overflow into high byte
	jr ++

+:jr nc, ++
	dec d ; We subtracted a positive number and carried; overflow into high byte
++:
	ld e, a
	ld (ix+Voice.PSGTone), e
	ld (ix+Voice.PSGTone+1), d
+++:
	ld a, (ix+Voice.envelope)
	or a
	jr z, +
	ld hl, _DATA_481D_Envelopes
	call _LABEL_4493_ReadFromWordTable
	call _LABEL_44A1_ApplyEnvelope
	jr ++

+:
	ld a, (ix+Voice.volume)
	cpl
	and $0F
	ld l, a
++:
	ld a, (ix+Voice.CommandHighBits)
	cp PSG3 ; channel 3
	jr nz, +
	ld a, PSG2 ; channel 3 tone -> channel 2, assuming we are in periodic/white tone2 mode
+:
	ld c, a
	ld a, e
	and $0F ; Low nibble
	or c  ; add low nibble of tone value to write
	out (Port_PSG), a ; and send to PSG
	ld a, e
	and $F0 ; High nibble
	or d
	rrca  ; swap nibbles
	rrca
	rrca
	rrca  ; so A now contains the high byte of the tone value
	out (Port_PSG), a ; and send to PSG
  ; fall through

_LABEL_4230_SetAttenuationToL:
	ld a, (ix+Voice.CommandHighBits) ; channel number bits + latch bit
	add a, $10  ; Make it an attenuation write
	or l        ; Set the attenuation
	out (Port_PSG), a ; Emit
	ret

_LABEL_4239_UpdateEngineSounds:
	ld a, (_RAM_C104_EngineSoundCounter)
	inc a
	ld (_RAM_C104_EngineSoundCounter), a
	ld a, (_RAM_C110_Voices.13.flags) ; $c290
	or a
	ret nz ; Do nothing if voice 12 is active -> explosion noise

  ; Look up the tone for the bike engine RPM
	ld a, (_RAM_C31D_BikeRPM)
	ld c, a
	ld b, $00
	ld hl, _DATA_433C_BikeRPMToneLookup
	call _LABEL_42B1_LookUpBCthWordAtHL
  
  ; If _RAM_C31F_EngineToneUnknownFlag is non-zero, use its value instead
  ; Seems to always be 0?
	ld a, (_RAM_C31F_EngineToneUnknownFlag) ; ??? Always 0?
	or a
	jr nz, +++ ; Looked up value is the tone
  ; If non-zero, compare this to hl
	ld de, (_RAM_C110_Voices.3.PSGTone) ; $c15f
	sbc hl, de
	jr c, + ; Larger
	jr z, ++ ; Equal: use it as-is
  ; hl > voice 3 tone
	inc de ; use voice 3 tone+1
	jr ++

+:
  ; hl < voice 3 tone
	dec de ; use voice 3 tone-1
++:
	ex de, hl ; ...as our new tone value
  
  ; Then modulate +/-32 based on the counter -> a large vibrato effect
	ld a, (_RAM_C104_EngineSoundCounter)
	and $01
	jr z, +
	ld de, 32 ; $0020
	jr ++

+:
	ld de, -32 ;$FFE0
++:
	add hl, de
  
+++:
  ; Use that as the tone
  ; c15f = voice 3 PSG tone = noise
	ld (_RAM_C110_Voices.3.PSGTone), hl
  ; If voice 11 is enabled (music is playing) then we are done
  ; c250 = voice 11 flags
	ld a, (_RAM_C110_Voices.11.flags)
	or a
	ret nz
  
  ; Else use the other lookup
	ld hl, _DATA_42B8_ToneLookup1
	call _LABEL_42B1_LookUpBCthWordAtHL
  ; Similar modulation/limiting logic again?
	ld a, (_RAM_C31F_EngineToneUnknownFlag)
	or a
	jr z, +
  ; If non-zero then zero it
	xor a
	ld (_RAM_C31F_EngineToneUnknownFlag), a
	jr +++

+:
	ld de, (_RAM_C110_Voices.1.PSGTone)
	sbc hl, de
	jr c, +
	jr z, ++
	inc de ; Double increment/decrement compared to above
	inc de
	jr ++

+:
	dec de
	dec de
++:
	ex de, hl
+++:
	ld (_RAM_C110_Voices.1.PSGTone), hl
	ld a, l
	add a, $64
	ld (_RAM_C110_Voices.2.PSGTone+0), a ; $c13f
	ld a, $00
	adc a, h
	ld (_RAM_C110_Voices.2.PSGTone+1), a ; $c140
	ret

_LABEL_42B1_LookUpBCthWordAtHL:
	add hl, bc
	add hl, bc
	ld a, (hl)
	inc hl
	ld h, (hl)
	ld l, a
	ret

; Data from 42B8 to 433B (132 bytes)
_DATA_42B8_ToneLookup1:
; Lower pitches than the other lookup, but not a multiplier
.dw $034D, $033D, $032D, $031E, $030E, $02FF, $02F0, $02E2
.dw $02D4, $02C7, $02BA, $02AB, $029F, $0292, $0285, $0279
.dw $026D, $0261, $0256, $024A, $023F, $0234, $0229, $021E
.dw $0214, $020A, $0200, $01F7, $01EC, $01E3, $01DA, $01D1
.dw $01C8, $01C0, $01B7, $01AF, $01A7, $019F, $0196, $018F
.dw $0187, $0180, $0179, $0172, $016A, $0164, $015D, $0156
.dw $0150, $0149, $0143, $013D, $0137, $0130, $012D, $0126
.dw $011F, $011A, $0115, $010F, $010A, $0105, $0100, $00FC
.dw $00F8, $00F2

; Data from 433C to 43BF (132 bytes)
_DATA_433C_BikeRPMToneLookup:
.dw $018A, $0182, $017A, $0172, $016A, $0162, $015A, $0153
.dw $014C, $0145, $013E, $0137, $0130, $012A, $0124, $011E
.dw $0118, $0112, $010D, $0109, $0104, $009F, $009A, $0095
.dw $0090, $008C, $0088, $0084, $0080, $007C, $0078, $0074
.dw $0070, $006C, $0068, $0064, $0061, $005E, $005B, $0058
.dw $0055, $0052, $004F, $004C, $0049, $0046, $0043, $0040
.dw $003D, $003A, $0038, $0036, $0034, $0032, $0030, $002E
.dw $002C, $002A, $0028, $0027, $0026, $0025, $0024, $0023
.dw $0022, $0021

_LABEL_43C0_CheckForNewSoundTrigger:
	bit 7, a ; Check high bit
	jp z, _LABEL_461C_ResetChannels11To14 ; 0..7f -> stop sound
	cp $94
	jp nc, _LABEL_461C_ResetChannels11To14 ; 94..ff -> stop sound
	sub $80
	ret z ; 80 -> no trigger
	ld c, a ; bc = index
	ld b, $00
	ld hl, _DATA_43E1_MusicDataLookup ; Look up in here
	add hl, bc
	add hl, bc
	ld c, (hl) ; Store in BC
	inc hl
	ld b, (hl)
	ld de, _DATA_4401_MusicLoadFunctionLookup - _DATA_43E1_MusicDataLookup - 1 ; $001F ; Then in here
	add hl, de
	ld a, (hl)
	inc hl
	ld h, (hl)
	ld l, a
	jp (hl) ; And jump to it

_DATA_43E1_MusicDataLookup:
.dsw 6 _LABEL_4463_NoSongDataToLoad ; $80..85
.dw _DATA_4891_Track86_RaceStart ; $86 = race start
.dw _DATA_48DB_Track87_TimeCountDown ; $87 = time count down
.dw _DATA_48F1_Track88_Congratulations ; $88 = congratulations
.dw _DATA_4977_Track89_GameOver ; $89 = game over
.dw _DATA_4AA8_Track8a_EasterEgg ; $8a = easter egg Hang On theme
.dw _DATA_4C6D_Track8b_Explosion ; $8b = explosion
.dw _DATA_4C99_Track8c_UnusedSFX1 ; $8c = ?
.dw _DATA_4CA9_Track8d_UnusedSFX2 ; $8d = ?
.dw _LABEL_4463_NoSongDataToLoad ; $8e
.dw _DATA_4CB8_Music_TitleScreen ; $8f = title screen music

; Followed by

_DATA_4401_MusicLoadFunctionLookup:
.dsw 5 _LABEL_4463_NoSongDataToLoad ; $80..84
.dw _LABEL_4438_StopMusicAndVoice3 ; 85
.dw _LABEL_4421_LoadMusicVoice11 ; $86
.dw _LABEL_4421_LoadMusicVoice11 ; $87
.dw _LABEL_4426_LoadMusicVoice11AndStopVoice3 ; $88
.dw _LABEL_4426_LoadMusicVoice11AndStopVoice3 ; $89
.dw _LABEL_4426_LoadMusicVoice11AndStopVoice3 ; $8a
.dw _LABEL_442B_LoadMusicVoice12AndStopVoice3 ; $8b
.dw _LABEL_4441_LoadMusicVoice14 ; $8c
.dw _LABEL_4441_LoadMusicVoice14 ; $8d
.dw _LABEL_4463_NoSongDataToLoad ; $8e
.dw _LABEL_4426_LoadMusicVoice11AndStopVoice3 ; $8f

; 7th entry of Jump Table from 4401 (indexed by _RAM_C100_SoundTrigger)
_LABEL_4421_LoadMusicVoice11:
	ld de, _RAM_C110_Voices.11 ; $c250
	jr ++

; 9th entry of Jump Table from 4401 (indexed by _RAM_C100_SoundTrigger)
_LABEL_4426_LoadMusicVoice11AndStopVoice3:
  
	ld de, _RAM_C110_Voices.11 ; $c250
	jr +

; 12th entry of Jump Table from 4401 (indexed by _RAM_C100_SoundTrigger)
_LABEL_442B_LoadMusicVoice12AndStopVoice3:
	ld de, _RAM_C110_Voices.12 ; $c270
+:
	push bc
    xor a
    ld (_RAM_C110_Voices.3.flags), a
    call _LABEL_4629_MutePSG
    jr +++

; 6th entry of Jump Table from 4401 (indexed by _RAM_C100_SoundTrigger)
_LABEL_4438_StopMusicAndVoice3:
	xor a
	ld (_RAM_C110_Voices.3.flags), a
	call _LABEL_4629_MutePSG
	jr _LABEL_4463_NoSongDataToLoad

; 13th entry of Jump Table from 4401 (indexed by _RAM_C100_SoundTrigger)
_LABEL_4441_LoadMusicVoice14:
	call _LABEL_4637_MuteTone3AndNoise
	ld de, _RAM_C110_Voices.14 ; $c2b0
++:
	push bc
+++:
	pop hl
	ld b, (hl) ; B = 1st byte song data = number of voices for this song
	inc hl  ; and now HL points to the data for the first voice in the song data structure
_LABEL_444B_LoadVoiceData:
--:
  push bc
    ld bc, $0009  ; copy 9 bytes of voice data to the start of the voice buffer
    ldir
    ld a, _sizeof_Voice ; Initialise stack offset to end of struct
    ld (de), a
    inc de
    ld a, $01   ; set duration to 1, this
    ld (de), a  ; ensures we will  -2tch the first sound data byte on this update
    inc de      
    xor a
    ld b, _sizeof_Voice - 11 ; $15 ; Set remaining $15 bytes to 0
-:  ld (de), a
    inc de
    djnz -
	pop bc
	djnz -- ; and load data for next voice

_LABEL_4463_NoSongDataToLoad:
	ld a, $80 ; we are done buffering song data for the channels, so set request byte to $80 so we don't reload the song -22ch frame
	ld (_RAM_C100_SoundTrigger), a
	ret

_LABEL_4469_UpdateSoundLoop:
-:push bc ; for each of the b voices:
    bit 7, (ix+Voice.flags) ; update voice if bit 7 of flag byte set
    call nz, UpdateVoice
    ld de, _sizeof_Voice ; $0020 ; move to next voice buffer
    add ix, de
	pop bc
	djnz -
	ret

UpdateVoice:
	ld a, (ix+Voice.durCounter) ; increment and update voice's duration counter
	inc a
	ld (ix+Voice.durCounter), a
	sub (ix+Voice.duration)
	call z, _LABEL_44D6_GetNextSoundDataByte ; if duration counter equals note duration, time to grab next sound data byte!
	bit 2, (ix+Voice.flags)
	jp z, _LABEL_41D1_SFXAndMusicSharedSoundCode
	ld l, $0F ; Mute the voice if bit 2 of the flags is set
	jp _LABEL_4230_SetAttenuationToL

_LABEL_4493_ReadFromWordTable: ; HL = word at offset A-1 in the word table at address HL
	dec a
	ld c, a
	ld b, $00
	add hl, bc
	add hl, bc
	ld a, (hl)
	inc hl
	ld h, (hl)
	ld l, a
	ret

ResetEnvelopeCounter:
	ld (ix+Voice.envCounter), a
  ; fall through
  
_LABEL_44A1_ApplyEnvelope:
	push hl ; HL = address envelope data
    ld a, (ix+Voice.envCounter) ; A = envelope counter
    srl a
    push af ; save flags (Carry = 1 if counter is odd)
      ld c, a   ; envelope data is one nibble/frame, so the envelope data for this frame
      ld b, $00 ; is stored in byte (envelope counter)/2 of the envelope byte array
      add hl, bc
    pop af
    ld a, (hl)  ; a = envelope data byte
	pop hl
	jr c, ++
	rrca        ; if envelope counter was even, swap low and high nibbles of byte read
	rrca
	rrca
	rrca
	or a
	jr z, ResetEnvelopeCounter ; if envelope byte read is 0, end envelope
	cp $10
	jr nz, +
	dec (ix+Voice.envCounter)    ; if envelope byte is $01 ($10 after swap), decrement envelope counter and rerun
	jr _LABEL_44A1_ApplyEnvelope ; (iow, infinite loop on the envelope byte preceding the $01)

+:
	cp $20      ; if envelope byte is $02 ($20 after swap), set voice volume to silence
	jr z, +++   ; and don't increment envelope counter so keep emitting silence -22ch frame
++:
	inc (ix+Voice.envCounter) ; increment envelope counter
	or $F0          ; A = $f in high nibble, envelope nibble in low nibble
	add a, (ix+Voice.volume) ; add base channel attenuation (from song data)
	inc a       ; and add 1
	jr c, ++++  ; if no carry, final volume is too small so set channel volume to silence
+++:
	xor a
++++:
	cpl         ; set final volume by converting internal representation (higher is louder)
	and $0F     ; to the attenuation format expected by PSG (0 = loudest, $f = silence)
	ld l, a
	ret

_LABEL_44D6_GetNextSoundDataByte:
	ld e, (ix+Voice.dataPtr)
	ld d, (ix+Voice.dataPtr+1)  ; DE = current pointer in sound data for that voice
_LABEL_44DC_GetNextSoundByte2:
	ld a, (de)  ; consume a byte of sound data
	inc de
	cp $E0
	jp nc, _LABEL_4532_JumpToSoundRoutine ;  if read byte >= $e0: it is a sound routine, so go execute it
	bit 4, (ix+Voice.flags)
	jp nz, _LABEL_452C_DataByteIsSongTrigger
	or a
	jp p, ProcessDurationValue  ; if byte < $80, it is a duration value
	sub $80 ; else byte is in the [$80-$df] range i.e. a tone index + $80
	jr z, ProcessToneIndex
	add a, (ix+Voice.toneOffset)
ProcessToneIndex:
	ld hl, _DATA_4640_ToneTable
	ld c, a
	ld b, $00
	add hl, bc
	add hl, bc  ;  hl = address of ToneTable[tone index] = address base tone
	ld a, (hl)
	ld (ix+Voice.PSGTone), a
	inc hl
	ld a, (hl)
	ld (ix+Voice.PSGTone+1), a
	bit 5, (ix+Voice.flags)
	jr z, _bit5Zero
_readPitchBend_:
	ld a, (de)  ; Next byte is a bend value, if enabled
	inc de
	ld (ix+Voice.pitchBend), a
---:
	ld a, (de)
--:
	inc de
ProcessDurationValue: ; ++
	ld (ix+Voice.duration), a
-:
ResetVoiceCounters:
	xor a
	ld (ix+Voice.envCounter), a ; reset envelope counter
	ld (ix+Voice.dataPtr+0), e
	ld (ix+Voice.dataPtr+1), d  ; update stored current pointer in sound data for that voice
	xor a
	ld (ix+Voice.durCounter), a 
	ret

_bit5Zero:
	ld a, (de)
	or a
	jp p, -- ; it's a duration
	jr - ; it's something else

_LABEL_452C_DataByteIsSongTrigger:
	ld (_RAM_C100_SoundTrigger), a
	jp ---

_LABEL_4532_JumpToSoundRoutine:
	cp $EE
	ret z
	ld hl, SoundRoutineRetsHere ; push that adress on the stack so that will be where the
	push hl                     ; sound routine returns when it executes the ret instruction
	and $1F ; extract routine number from command byte ($e5 -> 5)
	ld hl, _DATA_454C_SoundRoutineTable
	ld c, a
	ld b, $00
	add hl, bc  ; lookup the corresponding routine address in the table...
	add hl, bc
	ld a, (hl)
	inc hl
	ld h, (hl)
	ld l, a
	jp (hl) ; and jump to it!

SoundRoutineRetsHere:
	inc de
	jp _LABEL_44DC_GetNextSoundByte2

; Jump Table from 454C to 4567 (14 entries, indexed by unknown)
_DATA_454C_SoundRoutineTable:
.dw _LABEL_4570_SoundRoutineE0, _LABEL_45F4_SoundRoutineE1, _LABEL_4575_SoundRoutineE2, _LABEL_457F_SoundRoutineE3, _LABEL_4579_SoundRoutineE4, _LABEL_459C_SoundRoutineE5, _LABEL_45A2_SoundRoutineE6, _LABEL_45BD_SoundRoutineE7
.dw _LABEL_45E8_SoundRoutineE8, _LABEL_45EE_SoundRoutineE9, _LABEL_45D0_SoundRoutineEA, _LABEL_4568_SoundRoutineEB, _LABEL_4584_SoundRoutineEC, _LABEL_458E_SoundRoutineED

_LABEL_4568_SoundRoutineEB:
; EB xx: add xx to tone offset
	ld a, (de)
	add a, (ix+Voice.toneOffset)
	ld (ix+Voice.toneOffset), a
	ret

_LABEL_4570_SoundRoutineE0:
; E0 xx: set channel volume to xx
	ld a, (de)
	ld (ix+Voice.volume), a
	ret

_LABEL_4575_SoundRoutineE2:
; E2: set noise to periodic tone2 mode
	ld a, %11100011 ; $E3
	jr +

_LABEL_4579_SoundRoutineE4:
; E4: set noise to white tone2 mode
	ld a, %11100111 ; $E7
+:
	out (Port_PSG), a
	dec de ; No data byte so undo increment
	ret

_LABEL_457F_SoundRoutineE3: ; changes index of envelope to use for this voice
; E3 xx: set envelope to xx
	ld a, (de)
	ld (ix+Voice.envelope), a
	ret

_LABEL_4584_SoundRoutineEC:
; EC: set flags 4 and 2
	set 4, (ix+Voice.flags)
	set 2, (ix+Voice.flags)
	jr +

_LABEL_458E_SoundRoutineED:
; ED: clear flags 4 and 2, and disable voice 14
	res 4, (ix+Voice.flags)
	res 2, (ix+Voice.flags)
	xor a
	ld (_RAM_C110_Voices.14), a ; $c2b0
+:
	dec de ; No data byte so undo increment
	ret

_LABEL_459C_SoundRoutineE5: ; move current voice data pointer to address in the next two bytes of voice data
; E5 xx xx: jump to xxxx
	ex de, hl
	ld e, (hl)
	inc hl
	ld d, (hl)
	dec de
	ret

_LABEL_45A2_SoundRoutineE6:
; E6 xx xx
; Store the data pointer
; then jump to xxxx, i.e. call
	ld a, (de)
	ld c, a
	inc de
	ld a, (de)
	ld b, a
	push bc
    push ix
    pop hl
    dec (ix+Voice.stackOffset) ; Decrement this twice
    ld c, (ix+Voice.stackOffset)
    dec (ix+Voice.stackOffset)
    ld b, $00
    add hl, bc
    ld (hl), d ; Then save our pointer here
    dec hl
    ld (hl), e
	pop de ; Then goto the data pointer
	dec de
	ret

_LABEL_45BD_SoundRoutineE7:
; E7: pop data pointer, i.e. return
	push ix
	pop hl
  ; read the offset
	ld c, (ix+Voice.stackOffset)
	ld b, $00
	add hl, bc ; compute the address
	ld e, (hl) ; read the pointer
	inc hl
	ld d, (hl)
	inc (ix+Voice.stackOffset) ; and increment the offset
	inc (ix+Voice.stackOffset)
	ret

_LABEL_45D0_SoundRoutineEA:
; EA xx yy zzzz: loop to zzzz y times, using slot x to count
	ld a, (de) ; get byte
	inc de
	add a, Voice.counterSlots ; $12 ; add 18 -> counting slots
	ld c, a
	ld b, $00
	push ix
	pop hl
	add hl, bc  ; index into self at that offset
	ld a, (hl) ; Get current count
	or a
	jr nz, +
	ld a, (de) ; if zero, set to the configured value
	ld (hl), a
+:
	inc de
	dec (hl) ; decrement it
  ; if non-zero, jump
	jp nz, _LABEL_459C_SoundRoutineE5
  ; else skip the address
	inc de
	ret

_LABEL_45E8_SoundRoutineE8:
; E8: set pitch bend flag
	set 5, (ix+Voice.flags)
	dec de
	ret

_LABEL_45EE_SoundRoutineE9:
; E9: clear pitch bend flag
	res 5, (ix+Voice.flags)
	dec de
	ret

_LABEL_45F4_SoundRoutineE1:
; E1 xx: clear bits in _RAM_C107_FlagsMask according to X, and end channel/track?
	call _LABEL_4612_Mute
	ld a, (de)
	ld hl, _DATA_460E_FlagsMaskTable
	ld c, a
	ld b, $00
	add hl, bc
	ld a, (_RAM_C107_FlagsMask)
	and (hl)
	ld (_RAM_C107_FlagsMask), a
	ld a, $00 ; Disable channel
	ld (ix+Voice.flags), a
	pop hl ; Escape from loop?
	pop hl
	ret

; Data from 460E to 4611 (4 bytes)
_DATA_460E_FlagsMaskTable:
; %11111111 = no effect
; %00000000 = clear all
; %11111110 = clear 0
; %11111101 = clear 1
.db $FF, $00, $FE, $FD

_LABEL_4612_Mute:
	ld a, (ix+Voice.CommandHighBits)
	add a, $10 ; Make a volume command
	or $0F ; Mute
	out (Port_PSG), a
	ret

_LABEL_461C_ResetChannels11To14:
	ld hl, _RAM_C110_Voices.11 ; $c250
	ld de, _RAM_C110_Voices.11 + 1
	ld bc, $007F ; Four channels
	ld (hl), $00
	ldir
  ; fall through
_LABEL_4629_MutePSG:
	ld hl, _DATA_4633_PSG_ResetData
	ld c, Port_PSG
	ld b, $04
	otir
	ret

; Data from 4633 to 4636 (4 bytes)
_DATA_4633_PSG_ResetData:
.db $9F, $BF, $DF, $FF

_LABEL_4637_MuteTone3AndNoise:
	ld a, $DF
	out (Port_PSG), a
	ld a, $FF
	out (Port_PSG), a
	ret

.enum $80
  🎵rest db  ; $80
  🎵A2 db
  🎵A♯2 db
  🎵B2 db
  🎵C3 db
  🎵C♯3 db
  🎵D3 db
  🎵D♯3 db 
  🎵E3 db  ; $88
  🎵F3 db  ; $89
  🎵F♯3 db
  🎵G3 db
  🎵G♯3 db 
  🎵A3 db  ; $8d
  🎵A♯3 db
  🎵B3 db  
  🎵C4 db  ; $90
  🎵C♯4 db
  🎵D4 db
  🎵D♯4 db
  🎵E4 db
  🎵F4 db
  🎵F♯4 db
  🎵G4 db  ; $98
  🎵G♯4 db ; $99
  🎵A4 db
  🎵A♯4 db
  🎵B4 db  ; $9c
  🎵C5 db
  🎵C♯5 db
  🎵D5 db
  🎵D♯5 db ; $a0
  🎵E5 db  ; $a1
  🎵F5 db  ; $a2
  🎵F♯5 db
  🎵G5 db
  🎵G♯5 db ;  $a5
  🎵A5 db
  🎵A♯5 db ; $a7
  🎵B5 db  ; $a8
  🎵C6 db
  🎵C♯6 db ; $aa
  🎵D6 db
  🎵D♯6 db ; $ac
  🎵E6 db
  🎵F6 db
  🎵F♯6 db
  🎵G6 db
  🎵G♯6 db
  🎵A6 db
  🎵A♯6 db
  🎵B6 db
  🎵C7 db
  🎵C♯7 db
  🎵D7 db
  🎵D♯7 db
  🎵E7 db
  🎵F7 db
  🎵F♯7 db
  🎵G7 db
  🎵G♯7 db
  🎵A7 db
  🎵A♯7 db
  🎵B7 db
  🎵C8 db
  🎵C♯8 db
  🎵hi1 db ; Not notes
  🎵hi2 db
  🎵hi3 db
.ende

; Data from 4640 to 46CA (139 bytes)
_DATA_4640_ToneTable:
.dw $0000                ; rest   $80
.dw $03ff                ; ~A2    $81
.dw $03c7                ; ~A#2   $82
.dw $0390                ; ~B2    $83
.dw $035d                ; ~C3    $84
.dw $032d                ; ~C#3   $85
.dw $02ff                ; ~D3    $86
.dw $02d4                ; ~D#3   $87
.dw $02ab                ; ~E3    $88
.dw $0285                ; ~F3    $89
.dw $0261                ; ~F#3   $8a
.dw $023f                ; G3     $8b
.dw $021e                ; ~G#3   $8c
.dw $0200                ; ~A3    $8d
.dw $01e3                ; ~A#3   $8e
.dw $01c8                ; ~B3    $8f
.dw $01af                ; ~C4    $90
.dw $0196                ; ~C#4   $91
.dw $0180                ; ~D4    $92
.dw $016a                ; ~D#4   $93
.dw $0156                ; ~E4    $94
.dw $0143                ; ~F4    $95
.dw $0130                ; ~F#4   $96
.dw $011f                ; ~G4    $97
.dw $010f                ; ~G#4   $98
.dw $0100                ; ~A4    $99
.dw $00f2                ; ~A#4   $9a
.dw $00e4                ; ~B4    $9b
.dw $00d7                ; ~C5    $9c
.dw $00cb                ; ~C#5   $9d
.dw $00c0                ; ~D5    $9e
.dw $00b5                ; ~D#5   $9f
.dw $00ab                ; ~E5    $a0
.dw $00a1                ; ~F5    $a1
.dw $0098                ; ~F#5   $a2
.dw $0090                ; ~G5    $a3
.dw $0088                ; ~G#5   $a4
.dw $0080                ; ~A5    $a5
.dw $0079                ; ~A#5   $a6
.dw $0072                ; ~B5    $a7
.dw $006c                ; ~C6    $a8
.dw $0066                ; ~C#6   $a9
.dw $0060                ; ~D6    $aa
.dw $005b                ; ~D#6   $ab
.dw $0055                ; ~E6    $ac
.dw $0051                ; ~F6    $ad
.dw $004c                ; ~F#6   $ae
.dw $0048                ; ~G6    $af
.dw $0044                ; ~G#6   $b0
.dw $0040                ; ~A6    $b1
.dw $003c                ; ~A#6   $b2
.dw $0039                ; ~B6    $b3
.dw $0036                ; ~C7    $b4
.dw $0033                ; ~C#7   $b5
.dw $0030                ; ~D7    $b6
.dw $002d                ; ~D#7   $b7
.dw $002b                ; ~E7    $b8
.dw $0028                ; ~F7    $b9
.dw $0026                ; ~F#7   $ba
.dw $0024                ; ~G7    $bb
.dw $0022                ; ~G#7   $bc
.dw $0020                ; ~A7    $bd
.dw $001e                ; ~A#7   $be
.dw $001c                ; ~B7    $bf
.dw $001b                ; ~C8    $c0
.dw $0019                ; ~C#8   $c1
.dw $0010 ; not in tune here...6991Hz
.dw $000E ; 7990Hz
.dw $0005 ; 22372Hz
.db $ff

.macro ChannelHeader args flags, CommandHighBits, b2, dataPtr, toneOffset, b6, envelope, volume
.db flags, CommandHighBits, b2
.dw dataPtr
.db toneOffset, b6, envelope, volume
.endm

; Macros for the in-track commands

; Set the channel volume
.macro SoundVolume args level
.db $E0, level
.endm

; End the track. Not sure what the mask values mean.
.macro SoundEndMask args mask
.db $E1, mask
.endm

; PSG3 will now play 1/16 bass driven by PSG2
.macro SoundPeriodicTone2
.db $E2
.endm

; Set the volume envelope for the channel
.macro SoundEnvelope args index
.db $E3, index
.endm

; PSG3 will now play noise driven by PSG2
.macro SoundWhiteTone2
.db $E4
.endm

; Do a jump, useful for looping tracks
.macro SoundJump args offset
.db $E5
.dw offset
.endm

; Play a sub-track that is shared in multiple places.
; The sub-track must end with SoundReturn.
; Can be nested, but not too deep!
.macro SoundCall args offset
.db $E6
.dw offset
.endm

; End of a called sub-track
.macro SoundReturn
.db $E7
.endm

; Enable pitch bend
.macro SoundPitchBendOn
.db $E8
.endm

; Disable pitch bend
.macro SoundPitchBendOff
.db $E9
.endm

; Loop a fixed number of times.
; Pick a slot not already in use for looping, start at 0
.macro SoundLoop args slot, count, address
; EA xx yy zzzz: jump to zzzz y times, using slot x to count, then continue
.db $ea, slot, count
.dw address
.endm

; Change track transposition. This adds on to the current transposition.
.macro SoundTranspose args semitones
.db $eb, semitones
.endm

; No macros for ec, ed as I don't know how they work... and the game doesn't use them

; Definitions for the channel high three bits
.define PSG0 %10000000 ; $80
.define PSG1 %10100000 ; $a0
.define PSG2 %11000000 ; $c0
.define PSG3 %11100000 ; $e0

; Data from 46CB to 4727 (93 bytes)
_DATA_46CB_Low10VoiceInitialisationData:
;               flags       b2,     dataPtr                       envelope,
;                ||  CommandHighBits,||||||      toneOffset,  b6,  ||  volume
;                ||  ||||   ||  ,,,,,||||||              ||   ||   ||   ||
  ChannelHeader $08, PSG0, $01, _data_4725_,            $00, $00, $00, $0A ; c110 1
  ChannelHeader $08, PSG1, $01, _data_4726_,            $00, $00, $00, $08 ; c130 2
  ChannelHeader $08, PSG3, $01, _data_4727_,            $00, $00, $00, $09 ; c150 3
  ChannelHeader $08, PSG0, $01, _DATA_4728_OvertakeHi1, $00, $00, $00, $0F ; c170 4
  ChannelHeader $08, PSG1, $01, _DATA_4770_OvertakeHi2, $00, $00, $00, $0E ; c190 5
  ChannelHeader $08, PSG0, $01, _DATA_47B5_Bump1,       $00, $00, $00, $0D ; c1b0 6
  ChannelHeader $08, PSG1, $01, _DATA_47CA_Bump2,       $00, $00, $00, $0C ; c1d0 7
  ChannelHeader $08, PSG0, $01, _DATA_47E2_Skid1,       $00, $00, $00, $0C ; c1f0 8
  ChannelHeader $08, PSG1, $01, _DATA_47F5_Skid2,       $00, $00, $00, $0A ; c210 9
  ChannelHeader $08, PSG0, $01, _DATA_480C_GoSign,      $00, $00, $00, $0F ; c230 10
; Flags $08 = bit 3 -> no effect?
; b2, b4, b6 are all unused too...

; In SFX, data is a mix of commands ($E0+) and 
; PSG raw tone values (big-endian), followed by durations
.macro SFX args tone, duration
  .db >tone, <tone, duration
.endm

.macro SFXBend args tone, bend, duration
  .db >tone, <tone, bend, duration
.endm

_data_4725_:
.db $EE ; No effect?
_data_4726_:
.db $EE
_data_4727_:
.db $EE

; Data from 4728 to 474E (39 bytes)
_DATA_4728_OvertakeHi1:
  SoundPitchBendOff
  SoundVolume(4)
  SFX($000, 3)
  SFX($19d, 2) 
  SoundVolume(6)
  SFX($19c, 4) 
  SoundVolume(9)
  SFX($19c, 4) 
  SoundVolume(11)
  SFX($19c, 4) 
  SoundPitchBendOn
  SFXBend($19f, +1, 4) 
  SoundPitchBendOff
-:SFX($19b, 10) 
  SFX($19c, 10) 
  SoundJump(-)
; data ends at $474e

; Data from 474F to 481C (206 bytes)
_DATA_474F_OvertakeLo1:
  SoundPitchBendOn
  SoundVolume(10)
  SFXBend($191, -5, 8)
  SoundPitchBendOff
  SFX($1b9, 8)
  SoundVolume(8)
  SFX($1b9, 8)
  SoundVolume(6)
  SFX($1b9, 10)
  SoundVolume(4)
  SFX($1b9, 12)
  SoundVolume(2)
  SFX($1b9, 12
  SoundEndMask($02)
; data ends at $476f

_DATA_4770_OvertakeHi2:
  SoundPitchBendOff
  SoundVolume(4)
  SFX($194, 4)
  SoundVolume(6)
  SFX($193, 4)
  SoundVolume(8)
  SFX($193, 4)
  SoundVolume(9)
  SFX($194, 4)
  SoundPitchBendOn
  SFXBend($194, +1, 2)
  SoundPitchBendOff
-:SFX($192, 8)
  SFX($191, 8)
  SoundJump(-)
; data ends at $4793

_DATA_4794_OvertakeLo2:
  SoundPitchBendOn
  SoundVolume(10)
  SFXBend($1a4, -4, 8)
  SoundPitchBendOff
  SFX($1c8, 8)
  SoundVolume(7)
  SFX($1c8, 8)
  SoundVolume(5)
  SFX($1c7, 10)
  SoundVolume(3)
  SFX($1c9, 12)
  SoundVolume(2)
  SFX($1c8, 12)
  SoundEndMask($02)
; data ends at $47b4

_DATA_47B5_Bump1:
  SoundPitchBendOff
  SFX($360, 1)
  SFX($150, 1)
  SFX($140, 1)
  SFX($0a0, 1)
  SFX($3f0, 1)
  SFX($000, 1)
  SoundEndMask($02)
; data ends at $47c9

_DATA_47CA_Bump2:
  SoundPitchBendOff
  SFX($000, 1)
  SFX($362, 1)
  SFX($152, 1)
  SFX($143, 1)
  SFX($0a0, 1)
  SFX($3f3, 1)
  SFX($000, 1)
  SoundEndMask($02)
; data ends at $47e1

_DATA_47E2_Skid1:
  SoundPitchBendOn
  SFXBend($0c2, +12, 4)
  SFXBend($0c1, +15, 3)
  SFXBend($0c0, +12, 4)
  SFXBend($0b9, +15, 3)
  SoundEndMask($02)
; data ends at $47f4

_DATA_47F5_Skid2:
  SoundPitchBendOff
  SFX($000, 1)
  SoundPitchBendOn
  SFXBend($0c5, +12, 4)
  SFXBend($0c3, +15, 3)
  SFXBend($0c1, +12, 4)
  SFXBend($0bf, +15, 3)
  SoundEndMask($02)
; data ends at $480b

_DATA_480C_GoSign:
  SoundPitchBendOff
  SFX($030, 2)
  SoundVolume(13)
  SFX($030, 2)
  SoundVolume(11)
  SFX($030, 3)
  SoundEndMask($03)
; data ends at $481b

.db $FF

; Pointer Table from 481D to 482C (8 entries, indexed by _RAM_C117_)
_DATA_481D_Envelopes:
.dw _DATA_482D_Envelope1, _DATA_484D_Envelope2, _DATA_4850_Envelope3, _DATA_4868_Envelope4, _DATA_4871_Envelope5, _DATA_4878_Envelope6, _DATA_4887_Envelope7, _DATA_488D_Envelope8

.define ENVELOPE_LOOP $00
.define ENVELOPE_STOP $01
.define ENVELOPE_SILENCE $02

_DATA_482D_Envelope1:
.db $FF, $FF, $FF, $EE, $EE, $DD, $DD, $CC, $CC, $BB, $BB, $AA, $AA, $99, $99, $88
.db $88, $77, $77, $77, $66, $66, $66, $55, $55, $55, $44, $43, $33, $32, $22
.db ENVELOPE_SILENCE
; ######
; ##########
; ##############
; ##################
; ######################
; ##########################
; ##############################
; ##################################
; ########################################
; ##############################################
; ####################################################
; #######################################################
; ##########################################################
; #############################################################
; #############################################################

_DATA_484D_Envelope2:
.db $FD, $96
.db ENVELOPE_SILENCE
; #
; #
; ##
; ##
; ##
; ##
; ###
; ###
; ###
; ####
; ####
; ####
; ####
; ####
; ####

_DATA_4850_Envelope3:
.db $FF, $ED, $DC, $BB, $A9, $98, $77, $BB, $AA, $99, $88, $77, $66, $55, $77, $76
.db $66, $55, $54, $44, $33, $22, $11
.db ENVELOPE_SILENCE
; ##
; ###
; ####
; #####
; #######      ##
; ########     ####
; ##########   ######
; ###########  ########
; #######################    ###
; #########################  ######
; ####################################
; #######################################
; #########################################
; ###########################################
; #############################################

_DATA_4868_Envelope4:
.db $ED, $CB, $A9, $87, $76, $54, $32, $21
.db ENVELOPE_SILENCE
; 
; #
; ##
; ###
; ####
; #####
; ######
; #######
; #########
; ##########
; ###########
; ############
; #############
; ###############
; ################

_DATA_4871_Envelope5:
.db $FF, $EE, $DC, $BB, $A9, $87
.db ENVELOPE_STOP
; ##
; ####
; #####
; ######
; ########
; #########
; ##########
; ###########
; ############...
; ############...
; ############...
; ############...
; ############...
; ############...
; ############...

_DATA_4878_Envelope6:
.db $DE, $FF, $FF, $EE, $DD, $CC, $BB, $AA, $99, $88, $77, $66, $55, $44
.db ENVELOPE_STOP
;   ####
;  #######
; ##########
; ############
; ##############
; ################
; ##################
; ####################
; ######################
; ########################
; ##########################
; ############################...
; ############################...
; ############################...
; ############################...

_DATA_4887_Envelope7:
.db $FD, $A8, $64, $33, $21
.db ENVELOPE_SILENCE
; #
; #
; ##
; ##
; ##
; ###
; ###
; ####
; ####
; #####
; #####
; ######
; ########
; #########
; ##########

_DATA_488D_Envelope8:
.db $FF, $EE, $DC
.db ENVELOPE_STOP
; ##
; ####
; #####
; ######...
; ######...
; ######...
; ######...
; ######...
; ######...
; ######...
; ######...
; ######...
; ######...
; ######...
; ######...

_DATA_4891_Track86_RaceStart:
.db 2 ; channels
  ChannelHeader $80, PSG0, $01, MusicData_48a4_Track86ch0, +0, $00, 2, 15
  ChannelHeader $80, PSG1, $01, MusicData_48c6_Track86ch1, +0, $00, 2, 14

MusicData_48a4_Track86ch0:
-:
.db 🎵hi2, 12
  SoundLoop(0, 14, -)
.db 🎵hi2, 6
  SoundEnvelope(1)
.db 🎵A5, 6
  SoundEnvelope(2)
-:
.db 🎵hi2, 12
  SoundLoop(0, 3, -)
.db 🎵hi2, 6
  SoundEnvelope(1)
.db 🎵A5, 6, 🎵rest, 36, 🎵A6, 48
  SoundEndMask($00)

MusicData_48c6_Track86ch1:
-:
.db 🎵rest, 1, 🎵hi1, 11
  SoundLoop(0, 19, -)
.db 🎵rest, 37
  SoundEnvelope(1)
  SoundPitchBendOn
.db 🎵A6, -1, 1
  SoundPitchBendOff
.db 47
  SoundEndMask($00)


_DATA_48DB_Track87_TimeCountDown:
.db 1 ; channels
  ChannelHeader $88, PSG0, $01, MusicData_48e5_Track87ch0, +0, $00, 0, 15

MusicData_48e5_Track87ch0:
.db 🎵D7, 2
  SoundVolume(13)
.db 🎵D7, 2
  SoundVolume(11)
.db 🎵D7, 3
  SoundEndMask($03)


_DATA_48F1_Track88_Congratulations:
.db 3 ; channels
  ChannelHeader $80, PSG0, $01, MusicData_490d_Track88ch0, -12, $00, 3, 12
  ChannelHeader $80, PSG1, $01, MusicData_4930_Track88ch1, -12, $00, 3, 11
  ChannelHeader $80, PSG2, $01, MusicData_4953_Track88ch2, -12, $00, 3, 12

MusicData_490d_Track88ch0:
-:
.db 🎵F♯5, 14, 7, 7, 7, 7, 🎵E5, 14, 7, 🎵A4, 🎵C♯5, 🎵E5
  SoundLoop(0, 2, -)
.db 🎵G5, 14, 7, 🎵B4, 🎵D5, 🎵G5, 🎵A5, 14, 7, 7, 7, 7
  SoundEnvelope(8)
.db 🎵D6, 70
  SoundEndMask($01)

MusicData_4930_Track88ch1:
-:
.db 🎵D5, 14, 7, 7, 7, 7, 🎵C♯5, 14, 7, 7, 7, 7
  SoundLoop(0, 2, -)
.db 🎵D5, 14, 7, 🎵B3, 🎵D4, 🎵G4, 🎵E5, 14, 7, 7, 7, 7
  SoundEnvelope(8)
.db 🎵A5, 70
  SoundEndMask($01)

MusicData_4953_Track88ch2:
-:
.db 🎵A3, 14, 7, 7, 7, 7, 14, 7, 7, 7, 7
  SoundLoop(0, 2, -)
.db 🎵B3, 14, 7, 7, 7, 🎵C♯4, 14, 7, 7, 7, 7, 🎵D4, 21, 🎵A3
  SoundEnvelope(8)
.db 🎵D4, 28
  SoundEndMask($01)


_DATA_4977_Track89_GameOver:
.db 3 ; channels
  ChannelHeader $80, PSG0, $01, MusicData_4993_Track89ch0, -12, $00, 6, 12
  ChannelHeader $80, PSG1, $01, MusicData_49f0_Track89ch1, -12, $00, 6, 12
  ChannelHeader $80, PSG2, $01, MusicData_4a40_Track89ch2, +0, $00, 3, 13

MusicData_4993_Track89ch0:
.db 🎵B5, 21, 7, 🎵A♯5, 🎵B5, 🎵A♯5, 21, 7, 🎵G♯5, 🎵A♯5, 🎵B5, 21, 🎵A♯5, 🎵G♯5, 14, 7, 🎵A♯5, 21, 35, 7, 🎵G♯5, 28, 🎵F♯5, 7, 🎵G♯5, 🎵A♯5, 21, 🎵G♯5, 🎵F♯5, 🎵A♯5, 🎵F♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵G♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵F♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵B5, 21, 🎵A♯5, 🎵F♯5, 🎵G♯5, 🎵F♯5, 28, 7, 7, 🎵G♯5, 14, 🎵A♯5, 🎵B4, 🎵G♯5, 28, 7, 7, 42, 🎵A♯5, 14, 7, 🎵D♯5, 🎵F♯5, 🎵A♯5, 🎵G♯5, 14, 🎵A♯5, 🎵B5
  SoundEnvelope(8)
.db 🎵C♯6, 28
  SoundVolume(11)
  SoundEnvelope(1)
.db 35
  SoundEndMask($01)

SharedSequence_49e7:
.db 7, 7, 7, 7, 7, 21, 14, 7
  SoundReturn


MusicData_49f0_Track89ch1:
.db 🎵C♯5, 21, 7, 7, 7, 21, 7, 7, 7, 🎵C♯5, 21, 21, 14, 7, 21, 🎵C5, 35, 7, 28, 🎵G♯4, 7, 🎵F♯5, 🎵C5, 21, 🎵C5, 🎵C5, 🎵C5, 🎵D♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵F5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵D♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵F5, 21, 🎵F5, 🎵D♯5, 🎵F5, 🎵D♯5, 28, 7, 7, 14, 14, 14, 🎵F5, 28, 7, 7, 42, 🎵F♯5, 14, 7, 🎵F♯4, 🎵A♯4, 🎵C♯5, 🎵F5, 14, 🎵F♯5, 🎵G♯5
  SoundEnvelope(8)
.db 🎵A♯5, 28
  SoundVolume(11)
  SoundEnvelope(1)
.db 35
  SoundEndMask($01)


MusicData_4a40_Track89ch2:
.db 🎵F♯3, 7
  SoundCall(SharedSequence_4a9c)
.db 🎵C♯3, 7, 🎵F♯3, 🎵A♯3, 🎵F♯3, 🎵A♯3, 🎵C♯4, 🎵C♯4, 🎵F♯4, 🎵A♯4, 🎵A♯4, 🎵C♯5, 🎵F♯5, 🎵D♯3, 35, 7, 7, 7, 7, 7, 7, 7, 🎵D♯3, 7, 7, 7, 7, 7, 7, 7, 7, 7, 21, 🎵B2, 7
  SoundCall(SharedSequence_4a9c)
.db 🎵C♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵B2, 7
  SoundCall(SharedSequence_4a9c)
.db 🎵C♯3, 7
  SoundCall(SharedSequence_4a9c)
.db 🎵B2, 28, 7, 7, 🎵B2, 14, 🎵C♯3, 🎵D♯3, 🎵C♯3, 28, 7, 7, 42, 🎵D♯3, 14, 7, 7, 🎵F♯3, 🎵A♯2, 🎵C♯3, 14, 🎵D♯3, 🎵F3
  SoundEnvelope(8)
.db 🎵F♯3, 28
  SoundVolume(11)
  SoundEnvelope(1)
.db 35
  SoundEndMask($01)

SharedSequence_4a9c:
.db 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7
  SoundReturn


_DATA_4AA8_Track8a_EasterEgg:
.db 3 ; channels
  ChannelHeader $80, PSG0, $01, MusicData_4ac4_Track8aCh0, -9, $00, 3, 15
  ChannelHeader $80, PSG1, $01, MusicData_4b40_Track8aCh1, -9, $00, 3, 14
  ChannelHeader $80, PSG2, $01, MusicData_4be0_Track8aCh2, +3, $00, 5, 15

MusicData_4ac4_Track8aCh0:
-:
  SoundCall(SharedSequence_4b31)
  SoundLoop(0, 3, -)
  SoundCall(SharedSequence_4b18)
.db 🎵A4, 72
  SoundVolume(10)
  SoundEnvelope(0)
.db 96
  SoundEnvelope(3)
  SoundVolume(15)
.db 🎵A4, 8, 16, 40, 8, 16, 🎵F5, 40, 16, 16, 🎵G5, 32, 8, 16, 🎵E5, 72, 🎵F5, 32, 16, 16, 🎵D5, 32, 16, 16, 🎵E5, 72, 8, 8, 24, 16, 🎵A4, 40, 16, 🎵F5, 40, 16, 16, 🎵G5, 32, 8, 16, 🎵E5, 40, 16, 16, 🎵F5, 32, 16, 16, 🎵D5, 32, 16, 16, 🎵E5, 72, 16, 24, 8, 8
  SoundJump(MusicData_4ac4_Track8aCh0) ; loop

SharedSequence_4b18: ; Used in multiple tracks
.db 🎵C6, 8, 🎵C6, 🎵B5, 🎵C6, 16, 🎵D6
  SoundEnvelope(5)
.db 🎵E6, 72
  SoundVolume(10)
  SoundEnvelope(0)
.db 40
  SoundEnvelope(5)
  SoundVolume(15)
.db 🎵C5, 8, 🎵rest, 8
  SoundReturn

SharedSequence_4b31: ; Used in multiple tracks
.db 🎵C6, 8, 🎵C6, 🎵B5, 🎵C6, 16, 🎵D6, 🎵C6, 🎵B5, 🎵C6, 🎵B5, 8, 🎵A5, 16
  SoundReturn

MusicData_4b40_Track8aCh1:
  SoundCall(SharedSequence_4bd7)
  SoundCall(SharedSequence_4bcb)
  SoundCall(SharedSequence_4ba9)
.db 🎵A4, 72
  SoundVolume(7)
  SoundEnvelope(0)
.db 96
  SoundEnvelope(5)
  SoundVolume(13)
.db 🎵A4, 8, 🎵B4, 16, 🎵C5, 40, 8, 🎵B4, 16, 🎵A4, 40, 🎵C5, 16, 🎵D5, 🎵B4, 32, 🎵A4, 8, 🎵B4, 16, 🎵G4, 72, 🎵A4, 32, 🎵B4, 16, 🎵C5, 🎵B4, 32, 🎵A4, 16, 🎵G♯4, 🎵B4, 72, 🎵A4, 8, 🎵A4, 🎵G♯4, 24, 🎵A4, 16, 🎵C5, 40, 🎵B4, 16, 🎵A4, 40, 🎵B4, 16, 🎵C5, 🎵B4, 32, 🎵A4, 8, 🎵B4, 16, 🎵G4, 40, 🎵A4, 16, 🎵B4, 🎵A4, 32, 🎵B4, 16, 🎵C5, 🎵B4, 32, 🎵A4, 16, 🎵G♯4, 🎵B4, 64, 🎵rest, 8, 🎵A4, 16, 🎵G♯4, 24, 🎵A4, 8, 🎵B4
  SoundJump(MusicData_4b40_Track8aCh1) ; loop

SharedSequence_4ba9: ; Used in multiple tracks
.db 🎵A5, 8, 8, 8, 16, 16
  SoundEnvelope(5)
.db 🎵A5, 72
  SoundVolume(7)
  SoundEnvelope(0)
.db 40
  SoundEnvelope(5)
  SoundVolume(15)
.db 🎵A4, 16
  SoundReturn

SharedSequence_4bbf: ; Only used once
.db 🎵E5, 8, 8, 8, 16, 16, 16, 16, 16, 8, 16
  SoundReturn

SharedSequence_4bcb: ; Used in multiple tracks
.db 🎵A5, 8, 8, 8, 16, 16, 16, 16, 16, 8, 16
  SoundReturn

SharedSequence_4bd7:
-:SoundCall(SharedSequence_4bbf)
  SoundLoop(0, 2, -)
  SoundReturn


MusicData_4be0_Track8aCh2:
  SoundCall(SharedSequence_4c3d)
-:
.db 🎵A3, 8
  SoundLoop(0, 20, -)
.db 🎵E3, 8, 🎵G3, 16, 🎵A3, 8
--: ; looped here much later
.db 🎵A3, 8
-:
.db 🎵A3, 8
  SoundLoop(0, 6, -)
.db 🎵F3, 16
-:
.db 🎵F3, 8
  SoundLoop(0, 6, -)
.db 🎵G3, 16
-:
.db 🎵G3, 8
  SoundLoop(0, 6, -)
.db 🎵E3, 16
-:
.db 🎵E3, 8
  SoundLoop(0, 7, -)
-:
.db 🎵F3, 8
  SoundLoop(0, 8, -)
-:
.db 🎵D3, 8
  SoundLoop(0, 6, -)
.db 🎵D♯3, 8, 🎵rest
-:
.db 🎵E3, 8
  SoundLoop(0, 7, -)
.db 🎵E3, 16, 16, 8, 8, 🎵G3, 16, 🎵A3, 8
  SoundLoop(1, 2, --)
  SoundJump(MusicData_4be0_Track8aCh2) ; loop whole track

SharedSequence_4c3d: ; only used once
--:
.db 🎵G3, 8
-:
.db 🎵A3, 8
  SoundLoop(0, 15, -)
  SoundLoop(3, 2, --)
  ; falls through to
SharedSequence_4c4b:
--:
.db 🎵E3, 8
-:
.db 🎵F3, 8
  SoundLoop(0, 15, -)
  SoundLoop(3, 2, --)
.db 🎵F3, 8, 8, 8, 16, 🎵C4, 16, 🎵A3, 8
  SoundReturn
; data ends at $4c62

; Unused: sequence of waits at $4c63..c
.db 8, 8, 16, 16, 16, 16, 16, 8, 16
  SoundReturn


_DATA_4C6D_Track8b_Explosion:
.db 2 ; channels
  ChannelHeader $A0, PSG1, $01, MusicData_4c80_Track8bCh1, +0, $00, 3, 12
  ChannelHeader $A0, PSG3, $01, MusicData_4c8b_Track8bCh3, +0, $00, 0, 15


MusicData_4c80_Track8bCh1:
.db 🎵A♯2, $fc, 4, 🎵A2, 16, 31
  SoundPitchBendOff
.db 🎵A3, 50
  SoundEndMask($01)


MusicData_4c8b_Track8bCh3:
  SoundWhiteTone2
.db 🎵A7, $fb, 4, 🎵F♯5, 3, 31
  SoundEnvelope(1)
  SoundPitchBendOff
.db 🎵A♯6, 50
  SoundEndMask($01)


_DATA_4C99_Track8c_UnusedSFX1:
.db 1 ; channels
  ChannelHeader $A0, PSG3, $01, MusicData_4ca3, +0, $00, 7, 15

MusicData_4ca3:
  SoundWhiteTone2
.db 🎵A6, $fd, 12
  SoundEndMask($00)


_DATA_4CA9_Track8d_UnusedSFX2:
.db 1 ; channels
  ChannelHeader $80, PSG3, $01, MusicData_4cb3, +0, $00, 4, 15

MusicData_4cb3:
  SoundWhiteTone2
.db 🎵C8, 12
  SoundEndMask($00)


_DATA_4CB8_Music_TitleScreen:
.db 3 ; channels
  ChannelHeader $80, PSG0, $01, MusicData_4cd4_TitleScreenCh0, -9, $00, 3, 12
  ChannelHeader $80, PSG1, $01, MusicData_4ce0_TitleScreenCh1, -9, $00, 3, 11
  ChannelHeader $80, PSG2, $01, MusicData_4cec_TitleScreenCh2, +3, $00, 5, 12

MusicData_4cd4_TitleScreenCh0:
  SoundCall(SharedSequence_4b31)
  SoundCall(SharedSequence_4b18)
  SoundEnvelope(3)
.db 🎵A4, 32
  SoundEndMask($01)

MusicData_4ce0_TitleScreenCh1:
  SoundCall(SharedSequence_4bcb)
  SoundCall(SharedSequence_4ba9)
  SoundEnvelope(3)
.db 🎵A4, 32
  SoundEndMask($01)

MusicData_4cec_TitleScreenCh2:
  SoundCall(SharedSequence_4c4b)
.db 🎵rest, 24
  SoundEndMask($01)

.db $ff ; unused byte

_LABEL_4CF4_:
	ld c, a
	ld a, (_RAM_C2F0_CurrentCourseSegment)
	and $1F
	ld e, a
	ld d, $00
	ld hl, _DATA_4D32_ - 1
	add hl, de
	ld a, (hl)
	or a
	ret p
	cp $FF
	ret z
	ld d, a
	and $0F
	ld b, a
	bit 6, d
	jr nz, ++
	bit 5, d
	jr nz, +++
	ld a, (_RAM_C2F4_)
	cp c
	jr c, +
-:
	ld a, b
	ret

+:
	ld a, $02
	sub b
	ret

++:
	ld a, (_RAM_C2F4_)
	cp c
	jr nc, -
	ld a, $01
	ret

+++:
	ld a, (_RAM_C2F4_)
	cp c
	jr c, -
	ld a, $01
	ret

; Data from 4D31 to 4D31 (1 bytes)
.db $FF

; Data from 4D32 to 4D50 (31 bytes)
_DATA_4D32_:
.db $01, $02, $02, $C2, $C2, $02, $02, $A2, $A2, $80, $FF, $FF, $FF, $FF, $FF, $FF
.db $FF, $00, $00, $C0, $C0, $00, $00, $A0, $A0, $82, $FF, $FF, $FF, $FF, $FF

; 3rd entry of Jump Table from 25B0 (indexed by _RAM_C320_)
_LABEL_4D51_:
	bit 7, (ix+1)
	jr nz, +++
	xor a
	ld (ix+3), a
	ld (ix+4), a
	ld (ix+16), a
	ld de, $4EAA
	ld a, (ix+0)
	cp $05
	jr nc, ++
	ld a, (_RAM_C007_StageNumber)
	add a, a
	bit 0, (ix+0)
	jr z, +
	inc a
+:
	ld de, _DATA_4EB5_
++:
	ld l, a
	ld h, $00
	add hl, de
	ld a, (hl)
	ld (ix+17), a
+++:
	ld a, (ix+0)
	cp $05
	jr nz, +
	ld a, $3C
	ld (_RAM_C067_), a
+:
	ld (ix+1), $80
	ld a, (_RAM_C31B_SpeedHi)
	rrca
	ld a, (_RAM_C31A_SpeedMiddle)
	rra
	or a
	rra
	ld c, (ix+3)
	ld b, $00
	ld hl, _DATA_2DCE_
	add hl, bc
	ld h, (hl)
	ld e, a
	call _LABEL_623_Multiply
	ld a, h
	or a
	rra
	ld b, a
	ld a, l
	rra
	add a, (ix+4)
	ld (ix+4), a
	ld a, b
	adc a, (ix+3)
	ld (ix+3), a
	ld c, a
	ld a, (ix+0)
	cp $05
	jr nz, _LABEL_4E20_
	ld a, c
	cp $58
	jr c, _LABEL_4E2D_
	ld a, (ix+16)
	or a
	ld a, c
	jr nz, _LABEL_4E20_
	ld (ix+16), a
	ld a, (_RAM_C007_StageNumber)
	inc a
	cp $05
	jr c, +
	ld hl, _RAM_C000_GameState
	set 5, (hl)
	xor a
	ld (_RAM_C011_CourseDataIndex), a
	jr ++

+:
	ld b, a
	ld a, (_RAM_C00D_TimeLeft)
	ld hl, _RAM_C074_TimePerStage
	add a, (hl)
	cp 100 ; $64
	jr c, +
	ld a, 99 ; $63
+:
	ld (_RAM_C00D_TimeLeft), a
	ld a, $01
	ld (_RAM_C00C_TimeLeftFrameCounter), a
	ld hl, $0004
	ld (_RAM_C060_LeftDistanceBCD), hl
	ld a, (_RAM_C011_CourseDataIndex)
	add a, $02
	ld (_RAM_C011_CourseDataIndex), a
	ld a, $14
	ld (_RAM_C078_MessageFlashFrameTimer), a
	ld a, $03
	ld (_RAM_C079_MessageFlashCounter), a
	ld a, b
++:
	ld (_RAM_C007_StageNumber), a
	ld (_RAM_C04B_BackgroundIndex), a
	xor a
	ld (_RAM_C2F2_), a
	ld a, c
_LABEL_4E20_:
	ld a, c
	cp $87
	jr c, _LABEL_4E2D_
	ld hl, _RAM_C068_RoadsideSceneryLoadIndex
	ld (hl), $0B
	jp _LABEL_2558_

_LABEL_4E2D_:
	add a, $5F
	ld (ix+2), a
	ld hl, _DATA_2EDF_ - 1
	ld b, $00
	add hl, bc
	ld a, (hl)
	bit 0, (ix+0)
	jr nz, +
	neg
	dec b
+:
	add a, $7C
	ld (ix+5), a
	ld a, $00
	adc a, b
	ld (ix+8), a
	ld a, c
	cp $60
	jr c, ++
	ld b, $00
	ld hl, $C55F
	add hl, bc
	ld a, (_RAM_C5BF_)
	or a
	jp p, +
	dec b
+:
	ld a, (hl)
	jr +++

++:
	ld b, $00
	ld hl, $C55F
	add hl, bc
	ld a, (hl)
	or a
	jp p, +++
	dec b
+++:
	add a, (ix+5)
	ld (ix+6), a
	ld a, b
	adc a, (ix+8)
	ld (ix+7), a
	ld b, $00
	ld hl, _DATA_2E56_
	add hl, bc
	ld a, (hl)
	add a, (ix+17)
	ld (ix+10), a
	ld a, (ix+7)
	or a
	ret nz
	ld a, (ix+3)
	cp $4C
	ret c
	cp $64
	ret nc
	ld hl, $C310
	ld a, (ix+6)
	bit 0, (ix+0)
	jr nz, +
	cp (hl)
	ret c
	inc hl
	jr ++

+:
	inc hl
	cp (hl)
	ret nc
++:
	inc hl
	ld (hl), $01
	ret

; Data from 4EAF to 4EB4 (6 bytes)
.db $49, $4F, $49, $4F, $55, $5B

; Data from 4EB5 to 4EBE (10 bytes)
_DATA_4EB5_:
.db $1F, $19, $2B, $25, $37, $31, $43, $3D, $1F, $19

; 11th entry of Jump Table from 25B0 (indexed by _RAM_C320_)
_LABEL_4EBF_:
	bit 7, (ix+1)
	jr nz, +
	ld (ix+10), $61
	ld (ix+16), $00
	ld a, $8B ; explosion
	ld (_RAM_C100_SoundTrigger), a
+:
	ld (ix+1), $80
	ld a, $FF
	ld (_RAM_C067_), a
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld de, $FFF8
	add hl, de
	jr c, +
	ld hl, $0000
+:
	ld (_RAM_C31A_SpeedMiddle), hl
	inc (ix+16)
	ld a, (_RAM_C310_)
	cp $09
	ret c
	ld a, $00
	ld (_RAM_C310_), a
	inc (ix+10)
	ld a, (_RAM_C30A_PlayerAnimationFrame)
	cp $6B
	ret c
	ld a, $01
	ld (_RAM_C300_Player), a
	ld a, $41
	ld (_RAM_C300_Player + 1), a
	ld a, $0E
	ld (_RAM_C069_ReloadBikeSprites), a
	xor a
	ld (_RAM_C06E_), a
	ret

_LABEL_4F15_DemoControls:
	ld c, $FF
	ld b, $00
	ld a, (_RAM_C075_)
	or a
	ld a, (_RAM_C013_)
	jr nz, _LABEL_4F8A_
	cp $35
	jr nc, +
	dec b
+:
	cp $73
	jr c, +
	dec b
+:
	ld a, b
	ld (_RAM_C075_), a
	ld hl, (_RAM_C31A_SpeedMiddle)
	ld de, $FF24
	add hl, de
	jr nc, _LABEL_4F9E_
	push bc
	ld ix, _RAM_C320_
	ld de, $0020
	ld b, $03
	ld hl, $0000
	ld c, l
-:
	ld a, (ix+0)
	or a
	jr z, +
	ld a, (ix+3)
	cp c
	jr c, +
	ld c, a
	ld h, (ix+8)
	ld l, $FF
+:
	add ix, de
	djnz -
	ld a, c
	pop bc
	cp $30
	jr c, _LABEL_4F9E_
	ld a, l
	or a
	jr z, _LABEL_4F9E_
	ld a, h
	or a
	jp p, +
	cp $A0
	jr c, _LABEL_4F9E_
	ld a, (_RAM_C013_)
	cp $44
	jr c, _LABEL_4F9E_
	res 3, c
	jr _LABEL_4F9E_

+:
	cp $60
	jr nc, _LABEL_4F9E_
	ld a, (_RAM_C013_)
	cp $64
	jr nc, _LABEL_4F9E_
	res 2, c
	jr _LABEL_4F9E_

_LABEL_4F8A_:
	cp $50
	jr nc, +
	res 2, c
	jr _LABEL_4F9E_

+:
	cp $58
	jr c, +
	res 3, c
	jr _LABEL_4F9E_

+:
	xor a
	ld (_RAM_C075_), a
_LABEL_4F9E_:
	xor a
	ld de, (_RAM_C31A_SpeedMiddle)
	ld hl, $FFA6
	add hl, de
	jr nc, +
	inc a
+:
	ld hl, $FF4C
	add hl, de
	jr nc, +
	inc a
+:
	ld (_RAM_C318_Gear), a
	ld hl, (_RAM_C2F5_)
	bit 7, h
	jr z, +
	ld a, l
	cpl
	ld l, a
	ld a, h
	cpl
	ld h, a
	inc hl
+:
	ld a, l
	or h
	jr z, +++
	ld de, $FE80
; 12th entry of Jump Table from 25B0 (indexed by _RAM_C320_)
_LABEL_4FC9_:
	add hl, de
	jr nc, +
	ld hl, $FF01
	jr ++

+:
	ld hl, $FEED
++:
	ld de, (_RAM_C31A_SpeedMiddle)
	add hl, de
	jr nc, +++
	res 4, c
	jr ++++

+++:
	res 5, c
++++:
	ld a, c
	ret

; Data from 4FE3 to 5F02 (3872 bytes)
_DATA_4FE3_InGameTiles1:
.incbin "DATA_4FE3_InGameTiles1.pscompr"
; Road, font, HUD, clouds, mountains

; Data from 5F03 to 6A47 (2885 bytes)
_DATA_5F03_InGameTiles2:
.incbin "DATA_5F03_InGameTiles2.pscompr"
; Motorcycles, GO!, ..?

; Data from 6A48 to 7588 (2881 bytes)
_DATA_6A48_InGameTiles3:
.incbin "DATA_6A48_InGameTiles3.pscompr"
; Poles, explosion, ..?

; Data from 7589 to 78D4 (844 bytes)
_DATA_7589_TitleScreenTiles:
.incbin "DATA_7589_TitleScreenTiles.pscompr"
; Hang On logo, Mark III logo, Sega logo

; Pointer Table from 78D5 to 7904 (24 entries, indexed by _RAM_C010_Course)
_DATA_78D5_CourseDataTable:
; All three rows are the same! So 8 courses, and the rest is ???
.dw _DATA_7905_, _DATA_79B6_, _DATA_7A7C_, _DATA_7B43_, _DATA_7BF6_, _DATA_7CAF_, _DATA_7D6E_, _DATA_7E34_
.dw _DATA_7905_, _DATA_79B6_, _DATA_7A7C_, _DATA_7B43_, _DATA_7BF6_, _DATA_7CAF_, _DATA_7D6E_, _DATA_7E34_
.dw _DATA_7905_, _DATA_79B6_, _DATA_7A7C_, _DATA_7B43_, _DATA_7BF6_, _DATA_7CAF_, _DATA_7D6E_, _DATA_7E34_

; 1st entry of Pointer Table from 78D5 (indexed by unknown)
; Data from 7905 to 79B5 (177 bytes)

.define ↘ $80
.define ↙ $20
; $40 flag means "blank sky as we scroll" - this is to allow
; the palette/scenery switch to happen

_DATA_7905_:
.db $01, 21        ; 0..20 straight, length 21
.db ↘ + $01, 4     ; 21..24 straight, length 4
.db $05            ; 25 straight -> curve right
.db $03, 20        ; 26..45 curve right, length 20
.db $09            ; 46 curve right -> straight
.db $01, 19        ; 47..65 straight, length 19
.db ↘ + $01, 4     ; 66..69 straight, length 4
.db $05            ; 70 straight -> curve right
.db $03, 22        ; 71..92 curve right, length 22
.db $09            ; 93 curve right -> straight
.db $01, 16        ; 94..109 straight, length 16
.db ↙ + $01, 4     ; 110..113 straight, length 4
.db $15            ; 114 straight -> curve left
.db $40 + $13, 30  ; 115..144 curve left, length 30
.db $19            ; 145 curve left -> straight
.db $01, 200       ; 146..345 straight, length 200 <- Stage 2 starts
.db $01, 14        ; 346..359 straight, length 14
.db ↙ + $01, 8     ; 360..367 straight, length 8
.db $15            ; 368 straight -> curve left
.db $13, 15        ; 369..383 curve left, length 15
.db $17            ; 384 curve left -> tight left
.db $12, 15        ; 385..399 tight left, length 15
.db $16            ; 400 tight left -> curve left
.db $13, 10        ; 401..410 curve left, length 10
.db $19            ; 411 curve left -> straight
.db ↙ + $01, 6     ; 412..417 straight, length 6
.db $15            ; 418 straight -> curve left
.db $13, 4         ; 419..422 curve left, length 4
.db $17            ; 423 curve left -> tight left
.db $12, 10        ; 424..433 tight left, length 10
.db $18            ; 434 tight left -> straight
.db $01, 17        ; 435..451 straight, length 17
.db ↘ + $01, 8     ; 452..459 straight, length 8
.db $05            ; 460 straight -> curve right
.db $03, 18        ; 461..478 curve right, length 18
.db $07            ; 479 curve right -> tight right
.db $40 + $02, 22  ; 480..501 tight right, length 22
.db $08            ; 502 tight right -> straight
.db $01, 200       ; 503..702 straight, length 200 <- Stage 3 starts
.db $01, 11        ; 703..713 straight, length 11
.db ↘ + $01, 6     ; 714..719 straight, length 6
.db $05            ; 720 straight -> curve right
.db $03, 17        ; 721..737 curve right, length 17
.db $09            ; 738 curve right -> straight
.db $01, 9         ; 739..747 straight, length 9
.db ↘ + $01, 6     ; 748..753 straight, length 6
.db $04            ; 754 straight -> tight right
.db $02, 10        ; 755..764 tight right, length 10
.db $06            ; 765 tight right -> curve right
.db $03, 10        ; 766..775 curve right, length 10
.db $09            ; 776 curve right -> straight
.db ↘ + $01, 5     ; 777..781 straight, length 5
.db $04            ; 782 straight -> tight right
.db $02, 11        ; 783..793 tight right, length 11
.db $08            ; 794 tight right -> straight
.db $01, 10        ; 795..804 straight, length 10
.db ↘ + $01, 8     ; 805..812 straight, length 8
.db $05            ; 813 straight -> curve right
.db $03, 10        ; 814..823 curve right, length 10
.db $07            ; 824 curve right -> tight right
.db $40 + $02, 20  ; 825..844 tight right, length 20
.db $08            ; 845 tight right -> straight
.db $01, 200       ; 846..1045 straight, length 200 <- Stage 4 starts
.db $01, 15        ; 1046..1060 straight, length 15
.db ↙ + $01, 9     ; 1061..1069 straight, length 9
.db $14            ; 1070 straight -> tight left
.db $12, 10        ; 1071..1080 tight left, length 10
.db $18            ; 1081 tight left -> straight
.db ↙ + $01, 5     ; 1082..1086 straight, length 5
.db $14            ; 1087 straight -> tight left
.db $12, 10        ; 1088..1097 tight left, length 10
.db $1a            ; 1098 tight left -> tight right
.db $02, 10        ; 1099..1108 tight right, length 10
.db $08            ; 1109 tight right -> straight
.db $05            ; 1110 straight -> curve right
.db $07            ; 1111 curve right -> tight right
.db $02, 15        ; 1112..1126 tight right, length 15
.db $08            ; 1127 tight right -> straight
.db $01, 18        ; 1128..1145 straight, length 18
.db ↙ + $01, 9     ; 1146..1154 straight, length 9
.db $14            ; 1155 straight -> tight left
.db $40 + $12, 30  ; 1156..1185 tight left, length 30
.db $18            ; 1186 tight left -> straight
.db $01, 200       ; 1187..1386 straight, length 200 <- Stage 5 starts
.db $01, 10        ; 1387..1396 straight, length 10
.db ↘ + $01, 4     ; 1397..1400 straight, length 4
.db $04            ; 1401 straight -> tight right
.db $02, 10        ; 1402..1411 tight right, length 10
.db $08            ; 1412 tight right -> straight
.db ↙ + $01, 4     ; 1413..1416 straight, length 4
.db $14            ; 1417 straight -> tight left
.db $12, 10        ; 1418..1427 tight left, length 10
.db ↘ + $12, 6     ; 1428..1433 tight left, length 6
.db $1a            ; 1434 tight left -> tight right
.db $02, 5         ; 1435..1439 tight right, length 5
.db ↙ + $02, 6     ; 1440..1445 tight right, length 6
.db $0a            ; 1446 tight right -> tight left
.db $12, 5         ; 1447..1451 tight left, length 5
.db $16            ; 1452 tight left -> curve left
.db $13, 10        ; 1453..1462 curve left, length 10
.db $19            ; 1463 curve left -> straight
.db $01, 5         ; 1464..1468 straight, length 5
.db ↘ + $01, 6     ; 1469..1474 straight, length 6
.db $05            ; 1475 straight -> curve right
.db $03, 5         ; 1476..1480 curve right, length 5
.db $07            ; 1481 curve right -> tight right
.db $02, 4         ; 1482..1485 tight right, length 4
.db ↙ + $02, 6     ; 1486..1491 tight right, length 6
.db $0a            ; 1492 tight right -> tight left
.db $40 + $12, 18  ; 1493..1510 tight left, length 18
.db $18            ; 1511 tight left -> straight
.db $01, 200       ; 1512..1711 straight, length 200 <- End/start



; 2nd entry of Pointer Table from 78D5 (indexed by unknown)
; Data from 79B6 to 79BF (10 bytes)
_DATA_79B6_:
.db $01, 21        ; 0..20 straight, length 21
.db ↙ + $01, 4     ; 21..24 straight, length 4
.db $15            ; 25 straight -> curve left
.db $13, 20        ; 26..45 curve left, length 20
.db $19            ; 46 curve left -> straight
.db $01, 15        ; 47..61 straight, length 15
.db ↙ + $01, 4     ; 62..65 straight, length 4
.db $15            ; 66 straight -> curve left
.db $13, 22        ; 67..88 curve left, length 22
.db $19            ; 89 curve left -> straight
.db $01, 16        ; 90..105 straight, length 16
.db ↘ + $01, 4     ; 106..109 straight, length 4
.db $05            ; 110 straight -> curve right
.db $40 + $03, 30  ; 111..140 curve right, length 30
.db $09            ; 141 curve right -> straight
.db $01, 200       ; 142..341 straight, length 200
.db $01, 11        ; 342..352 straight, length 11
.db ↙ + $01, 6     ; 353..358 straight, length 6
.db $15            ; 359 straight -> curve left
.db $13, 17        ; 360..376 curve left, length 17
.db $19            ; 377 curve left -> straight
.db $01, 9         ; 378..386 straight, length 9
.db ↙ + $01, 6     ; 387..392 straight, length 6
.db $14            ; 393 straight -> tight left
.db $12, 10        ; 394..403 tight left, length 10
.db $16            ; 404 tight left -> curve left
.db $13, 10        ; 405..414 curve left, length 10
.db $19            ; 415 curve left -> straight
.db ↙ + $01, 5     ; 416..420 straight, length 5
.db $14            ; 421 straight -> tight left
.db $12, 11        ; 422..432 tight left, length 11
.db $18            ; 433 tight left -> straight
.db $01, 10        ; 434..443 straight, length 10
.db ↙ + $01, 8     ; 444..451 straight, length 8
.db $15            ; 452 straight -> curve left
.db $13, 10        ; 453..462 curve left, length 10
.db $17            ; 463 curve left -> tight left
.db $40 + $12, 20  ; 464..483 tight left, length 20
.db $18            ; 484 tight left -> straight
.db $01, 200       ; 485..684 straight, length 200
.db $01, 10        ; 685..694 straight, length 10
.db ↙ + $01, 4     ; 695..698 straight, length 4
.db $15            ; 699 straight -> curve left
.db $13, 9         ; 700..708 curve left, length 9
.db $17            ; 709 curve left -> tight left
.db $12, 9         ; 710..718 tight left, length 9
.db $16            ; 719 tight left -> curve left
.db $13, 9         ; 720..728 curve left, length 9
.db $17            ; 729 curve left -> tight left
.db $12, 5         ; 730..734 tight left, length 5
.db ↘ + $12, 6     ; 735..740 tight left, length 6
.db $1a            ; 741 tight left -> tight right
.db $02, 8         ; 742..749 tight right, length 8
.db $06            ; 750 tight right -> curve right
.db $03, 8         ; 751..758 curve right, length 8
.db $09            ; 759 curve right -> straight
.db $01, 5         ; 760..764 straight, length 5
.db ↘ + $01, 5     ; 765..769 straight, length 5
.db $04            ; 770 straight -> tight right
.db $02, 8         ; 771..778 tight right, length 8
.db ↙ + $02, 6     ; 779..784 tight right, length 6
.db $0a            ; 785 tight right -> tight left
.db $12, 14        ; 786..799 tight left, length 14
.db $18            ; 800 tight left -> straight
.db ↙ + $01, 6     ; 801..806 straight, length 6
.db $14            ; 807 straight -> tight left
.db $40 + $12, 18  ; 808..825 tight left, length 18
.db $16            ; 826 tight left -> curve left
.db $19            ; 827 curve left -> straight
.db $01, 200       ; 828..1027 straight, length 200
.db $01, 10        ; 1028..1037 straight, length 10
.db ↙ + $01, 6     ; 1038..1043 straight, length 6
.db $14            ; 1044 straight -> tight left
.db $12, 15        ; 1045..1059 tight left, length 15
.db $18            ; 1060 tight left -> straight
.db ↙ + $01, 6     ; 1061..1066 straight, length 6
.db $15            ; 1067 straight -> curve left
.db $13, 6         ; 1068..1073 curve left, length 6
.db $17            ; 1074 curve left -> tight left
.db $12, 10        ; 1075..1084 tight left, length 10
.db $18            ; 1085 tight left -> straight
.db ↘ + $01, 4     ; 1086..1089 straight, length 4
.db $04            ; 1090 straight -> tight right
.db $02, 11        ; 1091..1101 tight right, length 11
.db ↙ + $02, 6     ; 1102..1107 tight right, length 6
.db $0a            ; 1108 tight right -> tight left
.db $12, 10        ; 1109..1118 tight left, length 10
.db ↘ + $12, 5     ; 1119..1123 tight left, length 5
.db $1a            ; 1124 tight left -> tight right
.db $06            ; 1125 tight right -> curve right
.db $03, 10        ; 1126..1135 curve right, length 10
.db $09            ; 1136 curve right -> straight
.db ↘ + $01, 8     ; 1137..1144 straight, length 8
.db $04            ; 1145 straight -> tight right
.db $40 + $02, 20  ; 1146..1165 tight right, length 20
.db $08            ; 1166 tight right -> straight
.db $01, 200       ; 1167..1366 straight, length 200
.db $01, 10        ; 1367..1376 straight, length 10
.db ↙ + $01, 4     ; 1377..1380 straight, length 4
.db $14            ; 1381 straight -> tight left
.db $12, 15        ; 1382..1396 tight left, length 15
.db $18            ; 1397 tight left -> straight
.db ↘ + $01, 4     ; 1398..1401 straight, length 4
.db $04            ; 1402 straight -> tight right
.db $02, 10        ; 1403..1412 tight right, length 10
.db ↙ + $02, 6     ; 1413..1418 tight right, length 6
.db $0a            ; 1419 tight right -> tight left
.db $12, 5         ; 1420..1424 tight left, length 5
.db ↘ + $12, 6     ; 1425..1430 tight left, length 6
.db $1a            ; 1431 tight left -> tight right
.db $02, 8         ; 1432..1439 tight right, length 8
.db $06            ; 1440 tight right -> curve right
.db $03, 10        ; 1441..1450 curve right, length 10
.db $09            ; 1451 curve right -> straight
.db $01, 5         ; 1452..1456 straight, length 5
.db ↙ + $01, 6     ; 1457..1462 straight, length 6
.db $15            ; 1463 straight -> curve left
.db $13, 5         ; 1464..1468 curve left, length 5
.db $17            ; 1469 curve left -> tight left
.db $12, 4         ; 1470..1473 tight left, length 4
.db ↘ + $12, 6     ; 1474..1479 tight left, length 6
.db $1a            ; 1480 tight left -> tight right
.db $40 + $02, 18  ; 1481..1498 tight right, length 18
.db $08            ; 1499 tight right -> straight
.db $01, 200       ; 1500..1699 straight, length 200

; 3rd entry of Pointer Table from 78D5 (indexed by unknown)
; Data from 7A7C to 7B42 (199 bytes)
_DATA_7A7C_:
.db $01, 12        ; 0..11 straight, length 12
.db ↘ + $01, 6     ; 12..17 straight, length 6
.db $05            ; 18 straight -> curve right
.db $03, 10        ; 19..28 curve right, length 10
.db $07            ; 29 curve right -> tight right
.db $02, 13        ; 30..42 tight right, length 13
.db $06            ; 43 tight right -> curve right
.db $03, 10        ; 44..53 curve right, length 10
.db $09            ; 54 curve right -> straight
.db ↘ + $01, 6     ; 55..60 straight, length 6
.db $05            ; 61 straight -> curve right
.db $03, 6         ; 62..67 curve right, length 6
.db $07            ; 68 curve right -> tight right
.db $02, 10        ; 69..78 tight right, length 10
.db $08            ; 79 tight right -> straight
.db $01, 12        ; 80..91 straight, length 12
.db ↙ + $01, 8     ; 92..99 straight, length 8
.db $15            ; 100 straight -> curve left
.db $13, 18        ; 101..118 curve left, length 18
.db $17            ; 119 curve left -> tight left
.db $40 + $12, 22  ; 120..141 tight left, length 22
.db $18            ; 142 tight left -> straight
.db $01, 200       ; 143..342 straight, length 200
.db $01, 10        ; 343..352 straight, length 10
.db ↘ + $01, 6     ; 353..358 straight, length 6
.db $04            ; 359 straight -> tight right
.db $02, 15        ; 360..374 tight right, length 15
.db $08            ; 375 tight right -> straight
.db ↘ + $01, 5     ; 376..380 straight, length 5
.db $04            ; 381 straight -> tight right
.db $02, 5         ; 382..386 tight right, length 5
.db ↙ + $02, 6     ; 387..392 tight right, length 6
.db $0a            ; 393 tight right -> tight left
.db $12, 10        ; 394..403 tight left, length 10
.db $18            ; 404 tight left -> straight
.db $15            ; 405 straight -> curve left
.db $17            ; 406 curve left -> tight left
.db $12, 15        ; 407..421 tight left, length 15
.db $18            ; 422 tight left -> straight
.db $01, 15        ; 423..437 straight, length 15
.db ↘ + $01, 7     ; 438..444 straight, length 7
.db $04            ; 445 straight -> tight right
.db $40 + $02, 31  ; 446..476 tight right, length 31
.db $08            ; 477 tight right -> straight
.db $01, 200       ; 478..677 straight, length 200
.db $01, 10        ; 678..687 straight, length 10
.db ↘ + $01, 4     ; 688..691 straight, length 4
.db $04            ; 692 straight -> tight right
.db $02, 10        ; 693..702 tight right, length 10
.db $08            ; 703 tight right -> straight
.db ↘ + $01, 6     ; 704..709 straight, length 6
.db $05            ; 710 straight -> curve right
.db $03, 4         ; 711..714 curve right, length 4
.db $07            ; 715 curve right -> tight right
.db $02, 10        ; 716..725 tight right, length 10
.db $08            ; 726 tight right -> straight
.db ↙ + $01, 6     ; 727..732 straight, length 6
.db $14            ; 733 straight -> tight left
.db $12, 10        ; 734..743 tight left, length 10
.db ↘ + $12, 6     ; 744..749 tight left, length 6
.db $1a            ; 750 tight left -> tight right
.db $02, 5         ; 751..755 tight right, length 5
.db ↙ + $02, 5     ; 756..760 tight right, length 5
.db $0a            ; 761 tight right -> tight left
.db $16            ; 762 tight left -> curve left
.db $13, 10        ; 763..772 curve left, length 10
.db $19            ; 773 curve left -> straight
.db ↙ + $01, 6     ; 774..779 straight, length 6
.db $14            ; 780 straight -> tight left
.db $40 + $12, 20  ; 781..800 tight left, length 20
.db $18            ; 801 tight left -> straight
.db $01, 200       ; 802..1001 straight, length 200
.db $01, 15        ; 1002..1016 straight, length 15
.db ↘ + $01, 4     ; 1017..1020 straight, length 4
.db $04            ; 1021 straight -> tight right
.db $02, 15        ; 1022..1036 tight right, length 15
.db ↙ + $02, 5     ; 1037..1041 tight right, length 5
.db $0a            ; 1042 tight right -> tight left
.db $12, 10        ; 1043..1052 tight left, length 10
.db $16            ; 1053 tight left -> curve left
.db $13, 10        ; 1054..1063 curve left, length 10
.db $19            ; 1064 curve left -> straight
.db ↘ + $01, 5     ; 1065..1069 straight, length 5
.db $04            ; 1070 straight -> tight right
.db $02, 5         ; 1071..1075 tight right, length 5
.db $0a            ; 1076 tight right -> tight left
.db $12, 10        ; 1077..1086 tight left, length 10
.db $18            ; 1087 tight left -> straight
.db $01, 10        ; 1088..1097 straight, length 10
.db ↙ + $01, 8     ; 1098..1105 straight, length 8
.db $14            ; 1106 straight -> tight left
.db $12, 10        ; 1107..1116 tight left, length 10
.db ↘ + $12, 5     ; 1117..1121 tight left, length 5
.db $1a            ; 1122 tight left -> tight right
.db $40 + $02, 20  ; 1123..1142 tight right, length 20
.db $08            ; 1143 tight right -> straight
.db $01, 200       ; 1144..1343 straight, length 200
.db $01, 10        ; 1344..1353 straight, length 10
.db ↘ + $01, 4     ; 1354..1357 straight, length 4
.db $05            ; 1358 straight -> curve right
.db $03, 9         ; 1359..1367 curve right, length 9
.db $07            ; 1368 curve right -> tight right
.db $02, 8         ; 1369..1376 tight right, length 8
.db $06            ; 1377 tight right -> curve right
.db $03, 9         ; 1378..1386 curve right, length 9
.db $07            ; 1387 curve right -> tight right
.db $02, 8         ; 1388..1395 tight right, length 8
.db ↙ + $02, 6     ; 1396..1401 tight right, length 6
.db $0a            ; 1402 tight right -> tight left
.db $12, 8         ; 1403..1410 tight left, length 8
.db $16            ; 1411 tight left -> curve left
.db $13, 5         ; 1412..1416 curve left, length 5
.db $19            ; 1417 curve left -> straight
.db $01, 5         ; 1418..1422 straight, length 5
.db ↙ + $01, 5     ; 1423..1427 straight, length 5
.db $14            ; 1428 straight -> tight left
.db $12, 5         ; 1429..1433 tight left, length 5
.db ↘ + $12, 6     ; 1434..1439 tight left, length 6
.db $1a            ; 1440 tight left -> tight right
.db $02, 10        ; 1441..1450 tight right, length 10
.db $08            ; 1451 tight right -> straight
.db ↘ + $01, 6     ; 1452..1457 straight, length 6
.db $04            ; 1458 straight -> tight right
.db $40 + $02, 18  ; 1459..1476 tight right, length 18
.db $06            ; 1477 tight right -> curve right
.db $09            ; 1478 curve right -> straight
.db $01, 200       ; 1479..1678 straight, length 200

; 4th entry of Pointer Table from 78D5 (indexed by unknown)
; Data from 7B43 to 7BF5 (179 bytes)
_DATA_7B43_:
.db $01, 17        ; 0..16 straight, length 17
.db ↘ + $01, 8     ; 17..24 straight, length 8
.db $04            ; 25 straight -> tight right
.db $02, 12        ; 26..37 tight right, length 12
.db ↙ + $02, 6     ; 38..43 tight right, length 6
.db $0a            ; 44 tight right -> tight left
.db $12, 20        ; 45..64 tight left, length 20
.db $16            ; 65 tight left -> curve left
.db $17            ; 66 curve left -> tight left
.db $18            ; 67 tight left -> straight
.db $01, 20        ; 68..87 straight, length 20
.db ↘ + $01, 8     ; 88..95 straight, length 8
.db $05            ; 96 straight -> curve right
.db $03, 15        ; 97..111 curve right, length 15
.db $07            ; 112 curve right -> tight right
.db $40 + $02, 30  ; 113..142 tight right, length 30
.db $08            ; 143 tight right -> straight
.db $01, 200       ; 144..343 straight, length 200
.db $01, 15        ; 344..358 straight, length 15
.db ↙ + $01, 4     ; 359..362 straight, length 4
.db $14            ; 363 straight -> tight left
.db $12, 15        ; 364..378 tight left, length 15
.db ↘ + $12, 5     ; 379..383 tight left, length 5
.db $1a            ; 384 tight left -> tight right
.db $02, 15        ; 385..399 tight right, length 15
.db $06            ; 400 tight right -> curve right
.db $03, 10        ; 401..410 curve right, length 10
.db $09            ; 411 curve right -> straight
.db ↙ + $01, 5     ; 412..416 straight, length 5
.db $14            ; 417 straight -> tight left
.db $12, 5         ; 418..422 tight left, length 5
.db $1a            ; 423 tight left -> tight right
.db $02, 10        ; 424..433 tight right, length 10
.db $08            ; 434 tight right -> straight
.db $01, 10        ; 435..444 straight, length 10
.db ↘ + $01, 8     ; 445..452 straight, length 8
.db $04            ; 453 straight -> tight right
.db $02, 10        ; 454..463 tight right, length 10
.db ↙ + $02, 5     ; 464..468 tight right, length 5
.db $0a            ; 469 tight right -> tight left
.db $40 + $12, 20  ; 470..489 tight left, length 20
.db $18            ; 490 tight left -> straight
.db $01, 200       ; 491..690 straight, length 200
.db $01, 10        ; 691..700 straight, length 10
.db ↙ + $01, 6     ; 701..706 straight, length 6
.db $14            ; 707 straight -> tight left
.db $12, 15        ; 708..722 tight left, length 15
.db $18            ; 723 tight left -> straight
.db ↙ + $01, 6     ; 724..729 straight, length 6
.db $15            ; 730 straight -> curve left
.db $13, 6         ; 731..736 curve left, length 6
.db $17            ; 737 curve left -> tight left
.db $12, 10        ; 738..747 tight left, length 10
.db $18            ; 748 tight left -> straight
.db $01, 16        ; 749..764 straight, length 16
.db ↘ + $01, 4     ; 765..768 straight, length 4
.db $04            ; 769 straight -> tight right
.db $02, 20        ; 770..789 tight right, length 20
.db $08            ; 790 tight right -> straight
.db $01, 12        ; 791..802 straight, length 12
.db ↙ + $01, 8     ; 803..810 straight, length 8
.db $15            ; 811 straight -> curve left
.db $40 + $13, 30  ; 812..841 curve left, length 30
.db $19            ; 842 curve left -> straight
.db $01, 200       ; 843..1042 straight, length 200
.db $01, 26        ; 1043..1068 straight, length 26
.db ↘ + $01, 4     ; 1069..1072 straight, length 4
.db $04            ; 1073 straight -> tight right
.db $02, 19        ; 1074..1092 tight right, length 19
.db ↙ + $02, 6     ; 1093..1098 tight right, length 6
.db $0a            ; 1099 tight right -> tight left
.db $12, 25        ; 1100..1124 tight left, length 25
.db $16            ; 1125 tight left -> curve left
.db $13, 18        ; 1126..1143 curve left, length 18
.db $17            ; 1144 curve left -> tight left
.db $12, 18        ; 1145..1162 tight left, length 18
.db ↘ + $12, 6     ; 1163..1168 tight left, length 6
.db $1a            ; 1169 tight left -> tight right
.db $02, 16        ; 1170..1185 tight right, length 16
.db $06            ; 1186 tight right -> curve right
.db $40 + $03, 30  ; 1187..1216 curve right, length 30
.db $09            ; 1217 curve right -> straight
.db $01, 200       ; 1218..1417 straight, length 200
.db $01, 10        ; 1418..1427 straight, length 10
.db ↙ + $01, 4     ; 1428..1431 straight, length 4
.db $15            ; 1432 straight -> curve left
.db $13, 9         ; 1433..1441 curve left, length 9
.db $17            ; 1442 curve left -> tight left
.db $12, 9         ; 1443..1451 tight left, length 9
.db $16            ; 1452 tight left -> curve left
.db $13, 9         ; 1453..1461 curve left, length 9
.db $17            ; 1462 curve left -> tight left
.db $12, 5         ; 1463..1467 tight left, length 5
.db ↘ + $12, 6     ; 1468..1473 tight left, length 6
.db $1a            ; 1474 tight left -> tight right
.db $02, 8         ; 1475..1482 tight right, length 8
.db $06            ; 1483 tight right -> curve right
.db $03, 8         ; 1484..1491 curve right, length 8
.db $09            ; 1492 curve right -> straight
.db $01, 5         ; 1493..1497 straight, length 5
.db ↘ + $01, 5     ; 1498..1502 straight, length 5
.db $04            ; 1503 straight -> tight right
.db $02, 8         ; 1504..1511 tight right, length 8
.db ↙ + $02, 6     ; 1512..1517 tight right, length 6
.db $0a            ; 1518 tight right -> tight left
.db $12, 14        ; 1519..1532 tight left, length 14
.db $18            ; 1533 tight left -> straight
.db ↙ + $01, 6     ; 1534..1539 straight, length 6
.db $14            ; 1540 straight -> tight left
.db $40 + $12, 18  ; 1541..1558 tight left, length 18
.db $16            ; 1559 tight left -> curve left
.db $19            ; 1560 curve left -> straight
.db $01, 200       ; 1561..1760 straight, length 200

; 5th entry of Pointer Table from 78D5 (indexed by unknown)
; Data from 7BF6 to 7C03 (14 bytes)
_DATA_7BF6_:
.db $01, 11        ; 0..10 straight, length 11
.db ↙ + $01, 6     ; 11..16 straight, length 6
.db $15            ; 17 straight -> curve left
.db $13, 10        ; 18..27 curve left, length 10
.db $19            ; 28 curve left -> straight
.db $01, 5         ; 29..33 straight, length 5
.db ↙ + $01, 6     ; 34..39 straight, length 6
.db $14            ; 40 straight -> tight left
.db $12, 10        ; 41..50 tight left, length 10
.db $16            ; 51 tight left -> curve left
.db $13, 10        ; 52..61 curve left, length 10
.db $19            ; 62 curve left -> straight
.db ↙ + $01, 5     ; 63..67 straight, length 5
.db $14            ; 68 straight -> tight left
.db $12, 11        ; 69..79 tight left, length 11
.db $18            ; 80 tight left -> straight
.db $01, 10        ; 81..90 straight, length 10
.db ↙ + $01, 8     ; 91..98 straight, length 8
.db $15            ; 99 straight -> curve left
.db $13, 10        ; 100..109 curve left, length 10
.db $17            ; 110 curve left -> tight left
.db $40 + $12, 20  ; 111..130 tight left, length 20
.db $18            ; 131 tight left -> straight
.db $01, 200       ; 132..331 straight, length 200
.db $01, 17        ; 332..348 straight, length 17
.db ↘ + $01, 7     ; 349..355 straight, length 7
.db $04            ; 356 straight -> tight right
.db $02, 24        ; 357..380 tight right, length 24
.db ↙ + $02, 6     ; 381..386 tight right, length 6
.db $0a            ; 387 tight right -> tight left
.db $16            ; 388 tight left -> curve left
.db $13, 20        ; 389..408 curve left, length 20
.db $19            ; 409 curve left -> straight
.db $01, 16        ; 410..425 straight, length 16
.db ↙ + $01, 8     ; 426..433 straight, length 8
.db $15            ; 434 straight -> curve left
.db $13, 9         ; 435..443 curve left, length 9
.db $17            ; 444 curve left -> tight left
.db $12, 14        ; 445..458 tight left, length 14
.db ↘ + $12, 6     ; 459..464 tight left, length 6
.db $1a            ; 465 tight left -> tight right
.db $40 + $02, 20  ; 466..485 tight right, length 20
.db $08            ; 486 tight right -> straight
.db $01, 200       ; 487..686 straight, length 200
.db $01, 15        ; 687..701 straight, length 15
.db ↘ + $01, 6     ; 702..707 straight, length 6
.db $05            ; 708 straight -> curve right
.db $03, 15        ; 709..723 curve right, length 15
.db $07            ; 724 curve right -> tight right
.db $02, 15        ; 725..739 tight right, length 15
.db $06            ; 740 tight right -> curve right
.db $03, 9         ; 741..749 curve right, length 9
.db $09            ; 750 curve right -> straight
.db ↙ + $01, 5     ; 751..755 straight, length 5
.db $14            ; 756 straight -> tight left
.db $12, 5         ; 757..761 tight left, length 5
.db $1a            ; 762 tight left -> tight right
.db $02, 5         ; 763..767 tight right, length 5
.db $08            ; 768 tight right -> straight
.db $01, 11        ; 769..779 straight, length 11
.db ↙ + $01, 4     ; 780..783 straight, length 4
.db $14            ; 784 straight -> tight left
.db $12, 9         ; 785..793 tight left, length 9
.db $16            ; 794 tight left -> curve left
.db $40 + $13, 30  ; 795..824 curve left, length 30
.db $19            ; 825 curve left -> straight
.db $01, 200       ; 826..1025 straight, length 200
.db $01, 18        ; 1026..1043 straight, length 18
.db ↘ + $01, 4     ; 1044..1047 straight, length 4
.db $04            ; 1048 straight -> tight right
.db $02, 18        ; 1049..1066 tight right, length 18
.db ↙ + $02, 6     ; 1067..1072 tight right, length 6
.db $0a            ; 1073 tight right -> tight left
.db $12, 20        ; 1074..1093 tight left, length 20
.db $16            ; 1094 tight left -> curve left
.db $13, 10        ; 1095..1104 curve left, length 10
.db $17            ; 1105 curve left -> tight left
.db $12, 20        ; 1106..1125 tight left, length 20
.db $18            ; 1126 tight left -> straight
.db ↘ + $01, 6     ; 1127..1132 straight, length 6
.db $04            ; 1133 straight -> tight right
.db $02, 12        ; 1134..1145 tight right, length 12
.db $06            ; 1146 tight right -> curve right
.db $03, 10        ; 1147..1156 curve right, length 10
.db $07            ; 1157 curve right -> tight right
.db $40 + $02, 20  ; 1158..1177 tight right, length 20
.db $08            ; 1178 tight right -> straight
.db $01, 200       ; 1179..1378 straight, length 200
.db $01, 10        ; 1379..1388 straight, length 10
.db ↘ + $01, 5     ; 1389..1393 straight, length 5
.db $05            ; 1394 straight -> curve right
.db $03, 10        ; 1395..1404 curve right, length 10
.db $07            ; 1405 curve right -> tight right
.db $02, 10        ; 1406..1415 tight right, length 10
.db ↙ + $02, 6     ; 1416..1421 tight right, length 6
.db $0a            ; 1422 tight right -> tight left
.db $12, 5         ; 1423..1427 tight left, length 5
.db $16            ; 1428 tight left -> curve left
.db $13, 5         ; 1429..1433 curve left, length 5
.db $19            ; 1434 curve left -> straight
.db $01, 8         ; 1435..1442 straight, length 8
.db ↙ + $01, 4     ; 1443..1446 straight, length 4
.db $14            ; 1447 straight -> tight left
.db $12, 10        ; 1448..1457 tight left, length 10
.db $16            ; 1458 tight left -> curve left
.db $13, 5         ; 1459..1463 curve left, length 5
.db $17            ; 1464 curve left -> tight left
.db $12, 7         ; 1465..1471 tight left, length 7
.db ↘ + $12, 6     ; 1472..1477 tight left, length 6
.db $1a            ; 1478 tight left -> tight right
.db $02, 10        ; 1479..1488 tight right, length 10
.db $08            ; 1489 tight right -> straight
.db ↙ + $01, 6     ; 1490..1495 straight, length 6
.db $14            ; 1496 straight -> tight left
.db $40 + $12, 18  ; 1497..1514 tight left, length 18
.db $18            ; 1515 tight left -> straight
.db $01, 200       ; 1516..1715 straight, length 200

; 6th entry of Pointer Table from 78D5 (indexed by unknown)
; Data from 7CAF to 7D6D (191 bytes)
_DATA_7CAF_:
.db $01, 15        ; 0..14 straight, length 15
.db ↘ + $01, 8     ; 15..22 straight, length 8
.db $04            ; 23 straight -> tight right
.db $02, 15        ; 24..38 tight right, length 15
.db ↙ + $02, 6     ; 39..44 tight right, length 6
.db $0a            ; 45 tight right -> tight left
.db $12, 20        ; 46..65 tight left, length 20
.db $16            ; 66 tight left -> curve left
.db $17            ; 67 curve left -> tight left
.db $18            ; 68 tight left -> straight
.db $01, 20        ; 69..88 straight, length 20
.db ↘ + $01, 8     ; 89..96 straight, length 8
.db $05            ; 97 straight -> curve right
.db $03, 15        ; 98..112 curve right, length 15
.db $07            ; 113 curve right -> tight right
.db $40 + $02, 30  ; 114..143 tight right, length 30
.db $08            ; 144 tight right -> straight
.db $01, 200       ; 145..344 straight, length 200
.db $01, 17        ; 345..361 straight, length 17
.db ↙ + $01, 7     ; 362..368 straight, length 7
.db $14            ; 369 straight -> tight left
.db $12, 24        ; 370..393 tight left, length 24
.db ↘ + $12, 6     ; 394..399 tight left, length 6
.db $1a            ; 400 tight left -> tight right
.db $06            ; 401 tight right -> curve right
.db $03, 20        ; 402..421 curve right, length 20
.db $09            ; 422 curve right -> straight
.db $01, 16        ; 423..438 straight, length 16
.db ↘ + $01, 8     ; 439..446 straight, length 8
.db $05            ; 447 straight -> curve right
.db $03, 9         ; 448..456 curve right, length 9
.db $07            ; 457 curve right -> tight right
.db $02, 14        ; 458..471 tight right, length 14
.db ↙ + $02, 6     ; 472..477 tight right, length 6
.db $0a            ; 478 tight right -> tight left
.db $40 + $12, 20  ; 479..498 tight left, length 20
.db $18            ; 499 tight left -> straight
.db $01, 200       ; 500..699 straight, length 200
.db $01, 13        ; 700..712 straight, length 13
.db ↙ + $01, 4     ; 713..716 straight, length 4
.db $14            ; 717 straight -> tight left
.db $12, 18        ; 718..735 tight left, length 18
.db ↘ + $12, 6     ; 736..741 tight left, length 6
.db $1a            ; 742 tight left -> tight right
.db $02, 20        ; 743..762 tight right, length 20
.db $06            ; 763 tight right -> curve right
.db $03, 10        ; 764..773 curve right, length 10
.db $07            ; 774 curve right -> tight right
.db $02, 20        ; 775..794 tight right, length 20
.db $08            ; 795 tight right -> straight
.db ↙ + $01, 6     ; 796..801 straight, length 6
.db $14            ; 802 straight -> tight left
.db $12, 16        ; 803..818 tight left, length 16
.db $16            ; 819 tight left -> curve left
.db $13, 10        ; 820..829 curve left, length 10
.db $17            ; 830 curve left -> tight left
.db $40 + $12, 20  ; 831..850 tight left, length 20
.db $18            ; 851 tight left -> straight
.db $01, 200       ; 852..1051 straight, length 200
.db $01, 5         ; 1052..1056 straight, length 5
.db ↙ + $01, 5     ; 1057..1061 straight, length 5
.db $14            ; 1062 straight -> tight left
.db $12, 7         ; 1063..1069 tight left, length 7
.db ↘ + $12, 6     ; 1070..1075 tight left, length 6
.db $1a            ; 1076 tight left -> tight right
.db $02, 4         ; 1077..1080 tight right, length 4
.db ↙ + $02, 6     ; 1081..1086 tight right, length 6
.db $0a            ; 1087 tight right -> tight left
.db $18            ; 1088 tight left -> straight
.db ↘ + $01, 6     ; 1089..1094 straight, length 6
.db $04            ; 1095 straight -> tight right
.db $02, 5         ; 1096..1100 tight right, length 5
.db $06            ; 1101 tight right -> curve right
.db $03, 5         ; 1102..1106 curve right, length 5
.db $07            ; 1107 curve right -> tight right
.db $02, 4         ; 1108..1111 tight right, length 4
.db ↙ + $02, 6     ; 1112..1117 tight right, length 6
.db $0a            ; 1118 tight right -> tight left
.db $12, 7         ; 1119..1125 tight left, length 7
.db $18            ; 1126 tight left -> straight
.db $01, 4         ; 1127..1130 straight, length 4
.db ↙ + $01, 4     ; 1131..1134 straight, length 4
.db $15            ; 1135 straight -> curve left
.db $13, 4         ; 1136..1139 curve left, length 4
.db $17            ; 1140 curve left -> tight left
.db $12, 4         ; 1141..1144 tight left, length 4
.db ↘ + $12, 6     ; 1145..1150 tight left, length 6
.db $1a            ; 1151 tight left -> tight right
.db $40 + $02, 20  ; 1152..1171 tight right, length 20
.db $06            ; 1172 tight right -> curve right
.db $09            ; 1173 curve right -> straight
.db $01, 200       ; 1174..1373 straight, length 200
.db $01, 10        ; 1374..1383 straight, length 10
.db ↙ + $01, 5     ; 1384..1388 straight, length 5
.db $15            ; 1389 straight -> curve left
.db $13, 5         ; 1390..1394 curve left, length 5
.db $17            ; 1395 curve left -> tight left
.db $12, 10        ; 1396..1405 tight left, length 10
.db ↘ + $12, 6     ; 1406..1411 tight left, length 6
.db $1a            ; 1412 tight left -> tight right
.db $02, 5         ; 1413..1417 tight right, length 5
.db $06            ; 1418 tight right -> curve right
.db $03, 5         ; 1419..1423 curve right, length 5
.db $09            ; 1424 curve right -> straight
.db $01, 5         ; 1425..1429 straight, length 5
.db ↘ + $01, 4     ; 1430..1433 straight, length 4
.db $04            ; 1434 straight -> tight right
.db $02, 10        ; 1435..1444 tight right, length 10
.db $06            ; 1445 tight right -> curve right
.db $03, 5         ; 1446..1450 curve right, length 5
.db $07            ; 1451 curve right -> tight right
.db $02, 7         ; 1452..1458 tight right, length 7
.db ↙ + $02, 6     ; 1459..1464 tight right, length 6
.db $0a            ; 1465 tight right -> tight left
.db $12, 10        ; 1466..1475 tight left, length 10
.db $18            ; 1476 tight left -> straight
.db ↙ + $01, 6     ; 1477..1482 straight, length 6
.db $14            ; 1483 straight -> tight left
.db $40 + $12, 18  ; 1484..1501 tight left, length 18
.db $18            ; 1502 tight left -> straight
.db $01, 200       ; 1503..1702 straight, length 200

; 7th entry of Pointer Table from 78D5 (indexed by unknown)
; Data from 7D6E to 7E33 (198 bytes)
_DATA_7D6E_:
.db $01, 10        ; 0..9 straight, length 10
.db ↘ + $01, 4     ; 10..13 straight, length 4
.db $04            ; 14 straight -> tight right
.db $02, 10        ; 15..24 tight right, length 10
.db $06            ; 25 tight right -> curve right
.db $03, 10        ; 26..35 curve right, length 10
.db $09            ; 36 curve right -> straight
.db $01, 10        ; 37..46 straight, length 10
.db ↙ + $01, 4     ; 47..50 straight, length 4
.db $14            ; 51 straight -> tight left
.db $12, 17        ; 52..68 tight left, length 17
.db $18            ; 69 tight left -> straight
.db ↘ + $01, 6     ; 70..75 straight, length 6
.db $04            ; 76 straight -> tight right
.db $02, 12        ; 77..88 tight right, length 12
.db $06            ; 89 tight right -> curve right
.db $03, 11        ; 90..100 curve right, length 11
.db $07            ; 101 curve right -> tight right
.db $40 + $02, 20  ; 102..121 tight right, length 20
.db $06            ; 122 tight right -> curve right
.db $03, 10        ; 123..132 curve right, length 10
.db $09            ; 133 curve right -> straight
.db $01, 200       ; 134..333 straight, length 200
.db $01, 17        ; 334..350 straight, length 17
.db ↘ + $01, 6     ; 351..356 straight, length 6
.db $04            ; 357 straight -> tight right
.db $02, 15        ; 358..372 tight right, length 15
.db $06            ; 373 tight right -> curve right
.db $03, 10        ; 374..383 curve right, length 10
.db $07            ; 384 curve right -> tight right
.db $02, 4         ; 385..388 tight right, length 4
.db ↙ + $02, 6     ; 389..394 tight right, length 6
.db $0a            ; 395 tight right -> tight left
.db $12, 7         ; 396..402 tight left, length 7
.db ↘ + $12, 6     ; 403..408 tight left, length 6
.db $1a            ; 409 tight left -> tight right
.db $02, 15        ; 410..424 tight right, length 15
.db $08            ; 425 tight right -> straight
.db $01, 12        ; 426..437 straight, length 12
.db ↙ + $01, 5     ; 438..442 straight, length 5
.db $15            ; 443 straight -> curve left
.db $13, 9         ; 444..452 curve left, length 9
.db $17            ; 453 curve left -> tight left
.db $40 + $12, 20  ; 454..473 tight left, length 20
.db $16            ; 474 tight left -> curve left
.db $13, 10        ; 475..484 curve left, length 10
.db $19            ; 485 curve left -> straight
.db $01, 200       ; 486..685 straight, length 200
.db $01, 10        ; 686..695 straight, length 10
.db ↘ + $01, 6     ; 696..701 straight, length 6
.db $05            ; 702 straight -> curve right
.db $03, 15        ; 703..717 curve right, length 15
.db $07            ; 718 curve right -> tight right
.db $02, 15        ; 719..733 tight right, length 15
.db $06            ; 734 tight right -> curve right
.db $03, 5         ; 735..739 curve right, length 5
.db $09            ; 740 curve right -> straight
.db ↙ + $01, 5     ; 741..745 straight, length 5
.db $14            ; 746 straight -> tight left
.db $12, 8         ; 747..754 tight left, length 8
.db $1a            ; 755 tight left -> tight right
.db $02, 10        ; 756..765 tight right, length 10
.db $08            ; 766 tight right -> straight
.db $01, 11        ; 767..777 straight, length 11
.db ↙ + $01, 4     ; 778..781 straight, length 4
.db $14            ; 782 straight -> tight left
.db $12, 9         ; 783..791 tight left, length 9
.db $16            ; 792 tight left -> curve left
.db $40 + $13, 30  ; 793..822 curve left, length 30
.db $19            ; 823 curve left -> straight
.db $01, 200       ; 824..1023 straight, length 200
.db $01, 10        ; 1024..1033 straight, length 10
.db ↘ + $01, 5     ; 1034..1038 straight, length 5
.db $05            ; 1039 straight -> curve right
.db $03, 10        ; 1040..1049 curve right, length 10
.db $07            ; 1050 curve right -> tight right
.db $02, 10        ; 1051..1060 tight right, length 10
.db ↙ + $02, 6     ; 1061..1066 tight right, length 6
.db $0a            ; 1067 tight right -> tight left
.db $12, 5         ; 1068..1072 tight left, length 5
.db $16            ; 1073 tight left -> curve left
.db $13, 5         ; 1074..1078 curve left, length 5
.db $19            ; 1079 curve left -> straight
.db $01, 8         ; 1080..1087 straight, length 8
.db ↙ + $01, 4     ; 1088..1091 straight, length 4
.db $14            ; 1092 straight -> tight left
.db $12, 10        ; 1093..1102 tight left, length 10
.db $16            ; 1103 tight left -> curve left
.db $13, 5         ; 1104..1108 curve left, length 5
.db $17            ; 1109 curve left -> tight left
.db $12, 7         ; 1110..1116 tight left, length 7
.db ↘ + $12, 6     ; 1117..1122 tight left, length 6
.db $1a            ; 1123 tight left -> tight right
.db $02, 10        ; 1124..1133 tight right, length 10
.db $08            ; 1134 tight right -> straight
.db ↙ + $01, 6     ; 1135..1140 straight, length 6
.db $14            ; 1141 straight -> tight left
.db $40 + $12, 18  ; 1142..1159 tight left, length 18
.db $18            ; 1160 tight left -> straight
.db $01, 200       ; 1161..1360 straight, length 200
.db $01, 18        ; 1361..1378 straight, length 18
.db ↙ + $01, 6     ; 1379..1384 straight, length 6
.db $14            ; 1385 straight -> tight left
.db $12, 14        ; 1386..1399 tight left, length 14
.db $16            ; 1400 tight left -> curve left
.db $13, 10        ; 1401..1410 curve left, length 10
.db $17            ; 1411 curve left -> tight left
.db $12, 4         ; 1412..1415 tight left, length 4
.db ↘ + $12, 6     ; 1416..1421 tight left, length 6
.db $1a            ; 1422 tight left -> tight right
.db $02, 4         ; 1423..1426 tight right, length 4
.db ↙ + $02, 6     ; 1427..1432 tight right, length 6
.db $0a            ; 1433 tight right -> tight left
.db $12, 15        ; 1434..1448 tight left, length 15
.db $18            ; 1449 tight left -> straight
.db $01, 14        ; 1450..1463 straight, length 14
.db ↘ + $01, 5     ; 1464..1468 straight, length 5
.db $05            ; 1469 straight -> curve right
.db $03, 9         ; 1470..1478 curve right, length 9
.db $07            ; 1479 curve right -> tight right
.db $40 + $02, 20  ; 1480..1499 tight right, length 20
.db $06            ; 1500 tight right -> curve right
.db $03, 10        ; 1501..1510 curve right, length 10
.db $09            ; 1511 curve right -> straight
.db $01, 200       ; 1512..1711 straight, length 200

; 8th entry of Pointer Table from 78D5 (indexed by unknown)
; Data from 7E34 to 7F1C (233 bytes)
_DATA_7E34_:
.db $01, 5         ; 0..4 straight, length 5
.db ↙ + $01, 5     ; 5..9 straight, length 5
.db $14            ; 10 straight -> tight left
.db $12, 7         ; 11..17 tight left, length 7
.db ↘ + $12, 6     ; 18..23 tight left, length 6
.db $1a            ; 24 tight left -> tight right
.db $02, 4         ; 25..28 tight right, length 4
.db ↙ + $02, 6     ; 29..34 tight right, length 6
.db $0a            ; 35 tight right -> tight left
.db $18            ; 36 tight left -> straight
.db ↘ + $01, 6     ; 37..42 straight, length 6
.db $04            ; 43 straight -> tight right
.db $02, 5         ; 44..48 tight right, length 5
.db $06            ; 49 tight right -> curve right
.db $03, 5         ; 50..54 curve right, length 5
.db $07            ; 55 curve right -> tight right
.db $02, 4         ; 56..59 tight right, length 4
.db ↙ + $02, 6     ; 60..65 tight right, length 6
.db $0a            ; 66 tight right -> tight left
.db $12, 7         ; 67..73 tight left, length 7
.db $18            ; 74 tight left -> straight
.db $01, 4         ; 75..78 straight, length 4
.db ↙ + $01, 4     ; 79..82 straight, length 4
.db $15            ; 83 straight -> curve left
.db $13, 4         ; 84..87 curve left, length 4
.db $17            ; 88 curve left -> tight left
.db $12, 4         ; 89..92 tight left, length 4
.db ↘ + $12, 6     ; 93..98 tight left, length 6
.db $1a            ; 99 tight left -> tight right
.db $40 + $02, 20  ; 100..119 tight right, length 20
.db $06            ; 120 tight right -> curve right
.db $09            ; 121 curve right -> straight
.db $01, 200       ; 122..321 straight, length 200
.db $01, 10        ; 322..331 straight, length 10
.db ↙ + $01, 5     ; 332..336 straight, length 5
.db $15            ; 337 straight -> curve left
.db $13, 5         ; 338..342 curve left, length 5
.db $17            ; 343 curve left -> tight left
.db $12, 10        ; 344..353 tight left, length 10
.db ↘ + $12, 6     ; 354..359 tight left, length 6
.db $1a            ; 360 tight left -> tight right
.db $02, 5         ; 361..365 tight right, length 5
.db $06            ; 366 tight right -> curve right
.db $03, 5         ; 367..371 curve right, length 5
.db $09            ; 372 curve right -> straight
.db $01, 5         ; 373..377 straight, length 5
.db ↘ + $01, 4     ; 378..381 straight, length 4
.db $04            ; 382 straight -> tight right
.db $02, 10        ; 383..392 tight right, length 10
.db $06            ; 393 tight right -> curve right
.db $03, 5         ; 394..398 curve right, length 5
.db $07            ; 399 curve right -> tight right
.db $02, 7         ; 400..406 tight right, length 7
.db ↙ + $02, 6     ; 407..412 tight right, length 6
.db $0a            ; 413 tight right -> tight left
.db $12, 10        ; 414..423 tight left, length 10
.db $18            ; 424 tight left -> straight
.db ↙ + $01, 6     ; 425..430 straight, length 6
.db $14            ; 431 straight -> tight left
.db $40 + $12, 18  ; 432..449 tight left, length 18
.db $18            ; 450 tight left -> straight
.db $01, 200       ; 451..650 straight, length 200
.db $01, 10        ; 651..660 straight, length 10
.db ↙ + $01, 6     ; 661..666 straight, length 6
.db $15            ; 667 straight -> curve left
.db $13, 6         ; 668..673 curve left, length 6
.db $17            ; 674 curve left -> tight left
.db $12, 10        ; 675..684 tight left, length 10
.db $16            ; 685 tight left -> curve left
.db $13, 5         ; 686..690 curve left, length 5
.db $19            ; 691 curve left -> straight
.db ↘ + $01, 5     ; 692..696 straight, length 5
.db $04            ; 697 straight -> tight right
.db $02, 5         ; 698..702 tight right, length 5
.db $0a            ; 703 tight right -> tight left
.db $12, 5         ; 704..708 tight left, length 5
.db $18            ; 709 tight left -> straight
.db $01, 10        ; 710..719 straight, length 10
.db ↘ + $01, 4     ; 720..723 straight, length 4
.db $04            ; 724 straight -> tight right
.db $02, 5         ; 725..729 tight right, length 5
.db $06            ; 730 tight right -> curve right
.db $40 + $03, 30  ; 731..760 curve right, length 30
.db $09            ; 761 curve right -> straight
.db $01, 200       ; 762..961 straight, length 200
.db $01, 10        ; 962..971 straight, length 10
.db ↘ + $01, 4     ; 972..975 straight, length 4
.db $05            ; 976 straight -> curve right
.db $03, 9         ; 977..985 curve right, length 9
.db $07            ; 986 curve right -> tight right
.db $02, 8         ; 987..994 tight right, length 8
.db $06            ; 995 tight right -> curve right
.db $03, 9         ; 996..1004 curve right, length 9
.db $07            ; 1005 curve right -> tight right
.db $02, 8         ; 1006..1013 tight right, length 8
.db ↙ + $02, 6     ; 1014..1019 tight right, length 6
.db $0a            ; 1020 tight right -> tight left
.db $12, 8         ; 1021..1028 tight left, length 8
.db $16            ; 1029 tight left -> curve left
.db $13, 5         ; 1030..1034 curve left, length 5
.db $19            ; 1035 curve left -> straight
.db $01, 5         ; 1036..1040 straight, length 5
.db ↙ + $01, 5     ; 1041..1045 straight, length 5
.db $14            ; 1046 straight -> tight left
.db $12, 5         ; 1047..1051 tight left, length 5
.db ↘ + $12, 6     ; 1052..1057 tight left, length 6
.db $1a            ; 1058 tight left -> tight right
.db $02, 10        ; 1059..1068 tight right, length 10
.db $08            ; 1069 tight right -> straight
.db ↘ + $01, 6     ; 1070..1075 straight, length 6
.db $04            ; 1076 straight -> tight right
.db $40 + $02, 18  ; 1077..1094 tight right, length 18
.db $06            ; 1095 tight right -> curve right
.db $09            ; 1096 curve right -> straight
.db $01, 200       ; 1097..1296 straight, length 200
.db $01, 5         ; 1297..1301 straight, length 5
.db ↘ + $01, 5     ; 1302..1306 straight, length 5
.db $04            ; 1307 straight -> tight right
.db $02, 7         ; 1308..1314 tight right, length 7
.db ↙ + $02, 6     ; 1315..1320 tight right, length 6
.db $0a            ; 1321 tight right -> tight left
.db $12, 5         ; 1322..1326 tight left, length 5
.db ↘ + $12, 6     ; 1327..1332 tight left, length 6
.db $1a            ; 1333 tight left -> tight right
.db $08            ; 1334 tight right -> straight
.db ↙ + $01, 6     ; 1335..1340 straight, length 6
.db $14            ; 1341 straight -> tight left
.db $12, 5         ; 1342..1346 tight left, length 5
.db $16            ; 1347 tight left -> curve left
.db $13, 5         ; 1348..1352 curve left, length 5
.db $17            ; 1353 curve left -> tight left
.db $12, 4         ; 1354..1357 tight left, length 4
.db ↘ + $12, 6     ; 1358..1363 tight left, length 6
.db $1a            ; 1364 tight left -> tight right
.db $02, 7         ; 1365..1371 tight right, length 7
.db $08            ; 1372 tight right -> straight
.db $01, 4         ; 1373..1376 straight, length 4
.db ↘ + $01, 4     ; 1377..1380 straight, length 4
.db $05            ; 1381 straight -> curve right
.db $03, 4         ; 1382..1385 curve right, length 4
.db $07            ; 1386 curve right -> tight right
.db $02, 4         ; 1387..1390 tight right, length 4
.db ↙ + $02, 6     ; 1391..1396 tight right, length 6
.db $0a            ; 1397 tight right -> tight left
.db $40 + $12, 20  ; 1398..1417 tight left, length 20
.db $16            ; 1418 tight left -> curve left
.db $19            ; 1419 curve left -> straight
.db $01, 200       ; 1420..1619 straight, length 200

_LABEL_7F1D_SG1000EasterEgg:
	ld sp, $C400 ; Top of 1KB RAM
	ld hl, _RAM_C000_GameState
	ld de, _RAM_C000_GameState + 1
	ld bc, $0400 ; Size of 1KB RAM
	ld (hl), $00
	ldir
	call _LABEL_4131_InitialiseLow10VoiceData
	call _LABEL_7FE_Delay
	ld a, $02
	out (Port_VDPAddress), a
	ld a, $80
	out (Port_VDPAddress), a
	ld a, $E2
	out (Port_VDPAddress), a
	ld a, $81
	out (Port_VDPAddress), a
	ld a, $8A ; easter egg music
	ld (_RAM_C100_SoundTrigger), a
-:
	ei
	rst $08	; _LABEL_8_WaitForVBlankAndClearPauseFlag
	jp -

; Data from 7F4D to 7FFF (179 bytes)
.dsb 158, $FF
.db "H.O SEP. 11 1985 "
.db $02, $05, $00, $3C

