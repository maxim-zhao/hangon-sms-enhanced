; Simple 32KB memory map
.memorymap
slotsize $c000
slot 0 $0000
defaultslot 0
.endme

.rombankmap
bankstotal 1
banksize $c000
banks 1
.endro

.background "hangon-j.sms"

;.define TIMING_PALETTE

; RAM used:
; $c008..c009 ; ZX0 memory
; $c00a..c00b ; Used by the sound test
; $c00e ; SG-1000 mode flag
; $c080..c083 ; Split counter, one byte per digit
; $d7c0..d7cf ; unused area in RAM between tile caches, used for the road palette
;             ; Also used for the title screen animation


; Empty space at end
.unbackground $7f4d $7fff
; So we can add a header!
.sdsctag 1.1, "Hang-On Enhanced", "SMS Power! Hacks Competition 2026", "chirinea & Maxim"

; Helper macros for patching
.macro PatchW args _address, _value
.org _address
.section "Auto patch @ \1" overwrite
PatchWAt{%.4x{\1}}:
  .dw _value
.ends
.endm

.macro PatchB args _address, _value
.org _address
.section "Auto patch @ \1" overwrite
PatchBAt{%.4x{\1}}:
  .db _value
.ends
.endm

.macro PatchCall args _address, _value
.org _address
.section "Auto patch @ \1" overwrite
PatchCallAt{%.4x{\1}}:
  call _value
.ends
.endm

.function colour(r,g,b) (r+(g<<2)+(b<<4))
.function TileMapWriteAddress(x, y) ($3800 + (y*32+x)*2) | $4000

; The game's text encoding
.asciitable
  map ' '        = $20
  map '!'        = $3a
  map '-'        = $3b
  map 'A' to 'I' = $41
  map '&'        = $4a
  map 'K' to 'P' = $4b
  map 'R' to 'Y' = $52
.enda

.bank 0 slot 0

; Change road colour from dark teal ($14) to grey ($15)
.define ROAD colour(1,1,1); $15
.define LINE colour(3,3,3); $3f
.org $138a
.section "Road lines cycling palette" overwrite
.dsb 4 ROAD
.dsb 4 LINE
.dsb 3 ROAD
.ends

.org $3d9a
.section "Main palettes" overwrite
; Plain bytes are copied from the original
InGamePalette:
; Background:
.db $14, $04, $08, $0C, $3F, $3F, $03, $03
.dsb 4 LINE
.dsb 4 ROAD ; change here
; Sprites:
.db $38, $00, $00, $2C, $28, $24, $00, $0C, $3F, 
.db $2A, $34 ; change here, was $27, $30 = pink, blue; now grey, lighter blue
.db $08, $00, $03, $0F, $15

TitleScreenPalette:
; Background:
.db $00, $04, $08, $0C, $15, $15, $15, $19, $3F, $19, $3F, $3F, $00, $03
.db $3e ; was $0F
.db $03
; Sprites:
.incbin {"generated/LogoPalette.bin"}

SceneryPalettes:
; For clouds, scenery
;   Sky  Tyre----  Scenery-------  Clouds--
.db $30, $00, $2A, $2C, $08, $04, $3F, $2A ; 1st Stage -Circuit-
.db $3A, $00, $2A, $1C, $18, $14, $3F, $2A ; 2nd Stage -Seaside-
.db $0b, $00, $2A, $1B, $06, $0D, $2F, $0A ; 3rd Stage -Monument Valley-
.db $00, $00, $2A, $38, $20, $3C, $10, $00 ; 4th Stage -City Night-
.db $1B, $00, $2A, $1C, $08, $04, $2F, $3A ; Last Stage -Circuit-

GroundPalettes: ; changing backgrounds, 28 bytes, $3dfa..3e15
; For the ground and road?
; No longer swapped!
;   Road  Ground-------
.db ROAD, $14, $28, $2C ; was $14, $04, $08, $0C ; 1st Stage -Circuit-
.db ROAD, $04, $18, $2D ; was $14, $05, $09, $0D ; 2nd Stage -Seaside-
.db colour(2,2,2), $06, $1A, $2F ; was $14, $06, $0A, $0E ; 3rd Stage -Monument Valley-
.db colour(2,2,3), $00, $10, $20 ; was $14, $10, $20, $30 ; 4th Stage -City Night-
.db ROAD, $14, $29, $2C ; was $14, $16, $1A, $1B ; Last Stage -Circuit-

.ends

; Tile assets
.unbackground $4fe3 $78d4

.macro IncludeCompressedInSection args name
.org 0
.section "\1" free
{name}: .incbin {"generated/{name}.{COMPRESSION}"}
.ends
.endm

  IncludeCompressedInSection "BackgroundTiles"
  IncludeCompressedInSection "SpriteTiles1"
  IncludeCompressedInSection "SpriteTiles2"

  PatchW $746+1 BackgroundTiles
  PatchW $70c+1 SpriteTiles1
  PatchW $718+1 SpriteTiles2

  ; We hook the title screen logo load...
  IncludeCompressedInSection "TitleScreenTiles"
  IncludeCompressedInSection "TitleScreenTilemap"
.unbackground $424 $42f ; code loading tilemap
.unbackground $55d $5fc ; logo tilemap data
.unbackground $4d8 $55c ; Title screen text data
.unbackground $40b $423
.org $40b
.section "Title screen logo mod part 1" force
; Old code:
;  ld hl, $78CA
;  ld de, _DATA_55D_Tilemap_HangOnLogo
;  ld bc, $1408 ; 20x8
;  call _LABEL_3708_EmitTilemapRectangle
  ld de, TitleScreenTilemap
  ld hl, TileMapWriteAddress(0, 0)
  call dzx0_vram.DecompressZX0
  call TitleScreenAnimationPart1
  ld de, TitleScreenTiles
  ld hl, $4000 + 346 * 32 ; Tile 346
  call dzx0_vram.DecompressZX0
  jp $430 ; back to original code
.ends

; We have moved parts of the UI to the right one tile,
; so we patch things here...
  PatchW $431 TileMapWriteAddress(18, 18) ; was 17, 18
  PatchW $23b TileMapWriteAddress(19, 16) ; was 18, 16

; Sprite X, Y fixups
; The original game aligns the various 8x16 sprites
; relative to the mob origin using this data.
; The updated sprites are sometimes arranged a bit differently,
; mostly more aligned to the grid than the original to reduce sprite overflow.
  PatchB($26BF, $F0) ; was EE (Y - opponent lean left, distance 2, left)
  PatchB($26D3, $F0) ; was EE (Y - opponent lean right, distance 2, right)
  PatchB($26D8, $F0) ; was ED (X - opponent lean left, distance 1, top right)
  PatchB($26DB, $F8) ; was F5 (X - opponent lean left, distance 1, top left)
  PatchB($26F5, $01) ; was 04 (X - opponent lean right, distance 1, top left)
  PatchB($26F8, $09) ; was 0C (X - opponent lean right, distance 1, top right)
  PatchB($270A, -40) ; was -39 (Y - opponent max lean left, top right)
  PatchB($2716,  -8) ; was -9 (Y - opponent max lean left, bottom left)
  PatchB($2717, $FA) ; was FB (X - opponent max lean left, bottom left)
  PatchB($271A, $F2) ; was F3 (X - opponent max lean left, bottom middle)
  PatchB($271D, $EA) ; was EB (X - opponent max lean left, bottom right)
  PatchB($2739, -40) ; was -39 (Y - opponent max lean right, top right)
  PatchB($2745, -8 ) ; was -9 (Y - opponent max lean right, bottom left)
  PatchB($2746, $FF) ; was FE (X - opponent, max lean right, bottom left)
  PatchB($2749, $07) ; was 06 (X - opponent, max lean right, bottom middle)
  PatchB($274C, $0F) ; was 0E (X - opponent, max lean right, bottom right)
  PatchB($2755, -41) ; was -40 (Y - max lean left skidding, top right)
  PatchB($2767,  -9) ; was -10 (Y - max lean left skidding, bottom left)
  PatchB($2768, $FA) ; was FB (X - max lean left skidding, bottom left)
  PatchB($276B, $F2) ; was F3 (X - max lean left skidding, bottom middle)
  PatchB($276E, $EA) ; was EB (X - max lean left skidding, bottom right)
  PatchB($2777, -40) ; was -39 (Y - max lean left, top right)
  PatchB($2783,  -8) ; was -9 (Y - max lean left, bottom left)
  PatchB($2784, $FA) ; was FB (X - max lean left, bottom right)
  PatchB($2787, $F2) ; was F3 (X - max lean left, bottom middle)
  PatchB($278A, $EA) ; was EB (X - max lean left, bottom left)
  PatchB($27D8, -40) ; was -39 (Y - max lean right, top right)
  PatchB($27E4,  -8) ; was -9 (Y - max lean right, bottom left)
  PatchB($27E5, $FF) ; was FE (X - max lean right, bottom left)
  PatchB($27E8, $07) ; was 06 (X - max lean right, bottom middle)
  PatchB($27EB, $0F) ; was 0E (X - max lean right, bottom right)
  PatchB($27F4, -41) ; was -40 (Y - max lean right skidding, top right)
  PatchB($2806,  -9) ; was -10 (Y - max lean right skidding, bottom left)
  PatchB($2807, $FF) ; was FE (X - max lean right skidding, bottom left)
  PatchB($280A, $07) ; was 06 (X - max lean right skidding, bottom middle)
  PatchB($280D, $0F) ; was 0E (X - max lean right skidding, bottom right)


.include "music/MusicDefinitions.asm"
.include "music/Envelopes.asm"

.include "music/ThemeOfLove.asm" ; 85 <- New addition
.include "music/RaceStartSounds.asm" ; Music 86
.include "music/TimeCountDown.asm" ; 87
.include "music/Congratulations.asm" ; 88
.include "music/GameOver.asm" ; 89
.include "music/EasterEgg.asm" ; 8a
.include "music/Explosion.asm" ; 8b
.include "music/TitleScreenMusic.asm" ; 8f

  PatchB $0460 $8f ; Patch title screen music for testing, numbers above

  PatchW $045d 132*4*2+27 ; Title screen timeout, original is 440 frames
  

  ;PatchW $46c8 1 ; Patch 🎵hi3
  
; Splash screen and logo
.unbackground $3b7 $3c2 ; code loading tiles
.org $3b7
.section "Splash screen tile loader" force
; Old code:
; ld hl, $6C00
; ld de, _DATA_7589_TitleScreenTiles
; ld a, $00
; ex af, af'
; call _LABEL_80B_DecompressTiles
  ld de, SplashScreenTiles
  ld hl, $4000 + 346 * 32 ; Tile 346
  call dzx0_vram.DecompressZX0
  jp $3c3 ; space filling
.ends
  IncludeCompressedInSection "SplashScreenTiles"

.unbackground $5fd $622 ; Mark III logo tilemap
.section "SplashScreenTilemap" free
SplashScreenTilemap: .incbin "generated/splash-tilemap.lsbtilemap"
.ends
  PatchW $3e1 SplashScreenTilemap
  
; Text in the game:
; GAME OVER
; CONGRATULATIONS!
; CHALLENGE THE NEXT COURSE
; STAGE
; CIRCUIT
; SEASIDE
; MONUMENT VALLEY
; CITY NIGHT
; LAST STAGE
; PUSH START BUTTON
; LEVEL
; HI-SCORE
; ORIGINAL GAME
; SCORE
; COURSE
; SPEED
; LEFT
; _________J___________W___
; We replace J with &

; Replacement compressor
; Algorithm Data size   Decompressor size   Total   Saving
; pscompr       10569                  33   10602        0
; psgcompr       8818
; lzsa2          7959           333 + 230    8522     2080
; zx0            7422           288 + 188    7899     2704
.if COMPRESSION == "zx0"
.unbackground $80b $841
.define ZX0Memory $c008 ; seems unused
.section "dzx0"
.define ZX0ToVRAM
.include "asm/dzx0_fast_sms.asm" namespace dzx0_vram
.undefine ZX0ToVRAM
.include "asm/dzx0_fast_sms.asm" namespace dzx0_ram
.ends

  PatchW $715+1 dzx0_vram.DecompressZX0
  PatchW $721+1 dzx0_ram.DecompressZX0
  PatchW $74c+1 dzx0_vram.DecompressZX0
.endif

; Change HUD
; Patch where the game draws stuff
; - Course number
  PatchW $0112+1 TileMapWriteAddress(8, 0)
; - Gear
  PatchW $374f+1 TileMapWriteAddress(11, 0)
  PatchW $375d+1 TileMapWriteAddress(11, 1)
; - Score
  PatchW $360c+1 TileMapWriteAddress(23, 0)
; - Left
  PatchW $3777+1 TileMapWriteAddress(6, 1)
; - Speed
  PatchW $2446+1 TileMapWriteAddress(24, 1)
; 3. Change the tiles used for digits to fix 4
;  PatchB $24E5 $3D; was 61 - changes a tile to make the number 4 look right


; Per-stage road colours
; Edit the palette above at GroundPalettes
.define RoadPalettesRAM $d7c0 ; unused area in RAM between tile caches
.section "Road palette loader hook"
RoadPaletteLoader:
  ; What we replaced to get here
  push hl ; source
    rst $20 ; Load data to VDP
  pop hl
  ld a, (hl) ; Get road colour
  ; Now we load data to RAM for the road palette effect
  ; 4 road, 4 white, 4 road, 4 white
  ld hl, RoadPalettesRAM
  ld b, 4
-:ld (hl), a
  inc hl
  djnz -
  ld a, %101010 ;$3f ; white
  ld b, 4
-:ld (hl), a
  inc hl
  djnz -
  ; And duplicate
  ld hl, RoadPalettesRAM
  ld de, RoadPalettesRAM+8
  ld bc, 8
  ldir
  ; The initial palette load still has greys in it...
  ld hl, RoadPalettesRAM+4
  ld de, $c008
  ld b, 8
  jp $20 ; and return
.ends
  ; Hook it in
  PatchW $3d97+1 RoadPaletteLoader
  ; And patch the road palette effect data pointer
  PatchW $1360+1 RoadPalettesRAM+8


; Sound engine hacking
  ;PatchB $4111 $c9 ; Kill "init engine sound" function - replaced below instead
  PatchB $4239 $c9 ; Kill "update engine sound" function
  PatchB $15d $85 ; Change music in-game
  PatchB $0f4a $85 ; After an explosion, start the music again
  ;PatchW $4054 $0000 ; Kill special handling of $81 trigger
  ;PatchW $43e1 EasterEgg ; Make 81 = music
  ;PatchW $4401 $4426 ; Correct loader function
  PatchW $4103 $0 ; Nop out second voice pointer set
  PatchW $4105 $0 ; ...continued
; The game sets sound $81 to enable "SFX mode".
; This then persists until some music is played,
; (some) SFX don't change it.
; We want to instead have the SFX play on channel 1
; while active, and let it play music otherwise.
; We change the per-frame update to always process all of the
; music channels, but also to process the SFX when the pointer
; is set. This has some issues: the music channel fights
; the SFX channel, setting the frequency or attenuation
; and then immediately being changed by the SFX, giving
; a 60Hz buzz.
.unbackground $404f $4080
.org $404f
.section "Sound update changes" force
  ld a, ($c100) ; _RAM_C100_SoundTrigger
  cp $81 ; SFX mode
  jr z, _its81

  ; Check for a new trigger  
  call $43c0 ; _LABEL_43C0_CheckForNewSoundTrigger

  ; Process all the music channels
-:ld ix, $c110+10*32 ; Music is on channels 11-14
  ld b, 4 ; Channel count
  call $4469 ; _LABEL_4469_UpdateSoundLoop
  call $4081 ; _LABEL_4081_CallSoundFunctionPointerIfNotZero
  ld ix, ($c108) ; _RAM_C108_VoicePointer1
  ld a, ixh
  or ixl
  ret z
  jp $413c ; _LABEL_413C_UpdateVoice_SFX


_its81:
  ; Doesn't mean anything any more, make it 80
  dec a
  ld ($c100), a
  jr -
  
.ends
; After some effects finish, it tries to go back to the engine.
; We therefore patch the "start engine" function to instead be
; "stop SFX".
.unbackground $4111 $4130
.org $4111
.section "Engine sound function replacement" force
  ; We replace this with a function that clears the SFX
  ld hl, 0
  jp $4103 ; _LABEL_4103_SetSFXVoicePointers
.ends
; Effect E1 ends some sound effects by pointing back at 
; the engine channels. We change this to clear the state.
.unbackground $41c5 $41d0
.org $41c5
.section "SFX end replacement" force
  ; ld hl, _RAM_C110_Voices.1
  ; ld (_RAM_C108_VoicePointer1), hl
  ; ld hl, _RAM_C110_Voices.2
  ; ld (_RAM_C10A_VoicePointer2), hl
  ld hl, 0
  ld ($c108), hl ; _RAM_C108_VoicePointer1
  ld hl, 0
  ld ($c108), hl ; Do it twice to fill space :)
.ends
; The game engine doesn't reset the channels when a new track
; is played - so old channels live on. Let's change that.
.unbackground $43c0 $43cc
.org $43c0
.section "New sound trigger check" force
; Old code:
;  bit 7, a ; 2 ; Check high bit
;  jp z, _LABEL_461C_ResetChannels11To14 ; 3 ; 0..7f -> stop sound
;  cp $94 ; 2
;  jp nc, _LABEL_461C_ResetChannels11To14 ; 3 ; 94..ff -> stop sound
; sub $80 ; 2
; ret z ; 1 -> 13B
CheckForSoundTrigger:
  sub $80
  ret z ; it's never $81 any more...
  ; Call this on every trigger write
  call SoundReset
  cp $10
  ret nc ; original value >$8f or <$80
  nop
  nop
  nop
  nop ; fill space to fall through
.ends

; When we do reset the music (or explode), we should kill all SFX too.
.unbackground $461c $4628 ; This was _LABEL_461C_ResetChannels11To14 but it's not called any more.
.section "Sound reset" free
SoundReset:
  ld hl, $c110 + $20 * 10 ; start of voice RAM
  ld de, $c110 + $20 * 11
  ld bc, $20 * 4 - 1 ; Do four channels
  ld (hl), 0
  ldir
  ; Also clear the SFX pointer
  ld hl, 0
  ld ($c108), hl ; _RAM_C108_VoicePointer1
  jp $4629 ; What _LABEL_461C_ResetChannels11To14 woudl fall through t0 - resets the actual PSG volumes to silent
.ends


; SFX data

; In SFX, data is a mix of commands ($E0+) and 
; PSG raw tone values (big-endian), followed by durations
.macro SFX args tone, duration
  .db >tone, <tone, duration
.endm

.macro SFXBend args tone, bend, duration
  .db >tone, <tone, bend, duration
.endm

.unbackground $4728 $481c
.section "SFX data" free
SFX_OvertakeHi:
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
  SoundJump(-) ; Hold the tone

SFX_OvertakeLo:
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

SFX_Bump:
  SoundPitchBendOff
  SFX($360, 1)
  SFX($150, 1)
  SFX($140, 1)
  SFX($0a0, 1)
  SFX($3f0, 1)
  SFX($000, 1)
  SoundEndMask($02)

SFX_Skid:
  SoundPitchBendOn
  SFXBend($0c2, +12, 4)
  SFXBend($0c1, +15, 3)
  SFXBend($0c0, +12, 4)
  SFXBend($0b9, +15, 3)
  SoundEndMask($02)

SFX_Checkpoint:
  SoundPitchBendOff
  SoundVolume(15)
  SFX($05a, 1)
  SFX($071, 1)
  SoundVolume(11)
  SFX($05a, 1)
  SoundVolume(07)
  SFX($071, 1)
  SoundEndMask($03)
.ends
; Rewire pointers. 
; We rewire the second channel ones to the first to avoid crashes as the data was removed.
  PatchW $408f SFX_OvertakeHi
  PatchW $4095 SFX_OvertakeHi
  PatchW $46e9 SFX_OvertakeHi
  PatchW $46f2 SFX_OvertakeHi
  PatchW $40a3 SFX_OvertakeLo
  PatchW $40a9 SFX_OvertakeLo
  PatchW $40b7 SFX_Bump
  PatchW $40bd SFX_Bump
  PatchW $46fb SFX_Bump
  PatchW $4704 SFX_Bump
  PatchW $40d1 SFX_Skid
  PatchW $40d7 SFX_Skid
  PatchW $470d SFX_Skid
  PatchW $4716 SFX_Skid
  PatchW $40eb SFX_Checkpoint
  PatchW $471f SFX_Checkpoint


; Sound test!
; We hook into the SMS POWER! splash
.unbackground $3ef $3fe
.define SplashEnd $3ff
.org $3ef
.section "Sound test hook part 1" force
; original code:
;-:
; rst $08 ; wait for VBlank
;  ld a, (_RAM_C001_Buttons)
;  cpl
;  ld c, a
;  ld a, (_RAM_C01A_Buttons_PreviousFrame)
;  and c
;  and $30
;  jr nz, +
;  djnz -
;  
;+: ; = SplashEnd

  jp SoundTestHook
.ends

.section "Sound test hook part 2" free
SoundTestHook:
  ; First replicate the original logic...
-:rst $08 ; Wait for VBlank
  ld a, ($c001) ; Current buttons, active low
  cpl
  ; Change here: Up+1 = sound test
  cp %010001
  jp z, SoundTest
  ; Back to normal...
  ld c, a
  ld a, ($c01a) ; Previous buttons, active high
  and c
  and $30 ; Button 1 or 2 -> go to title screen
  jp nz, SplashEnd
  djnz -
  jp SplashEnd
.ends

.define SoundTestCurrentIndex $c00a ; Unused RAM
.define SoundTestValueToPlay  $c00b ; Unused RAM

.section "Sound test" free

_SoundTestText:
.asc 9, "SOUND TEST", 0

_TrackData:
; Track titles from https://vgmdb.net/album/5233
; Centre:    ----------====|====----------
.asc $8f, 9, "            TITLE            ", 0
.asc $85, 9, "  HANG-ON - THEME OF LOVE -  ", 0 ; padded to 32 bytes per entry for easier lookup
.asc $88, 9, "            GOAL             ", 0
.asc $89, 9, "         NAME ENTRY          ", 0
.asc $8A, 9, " EASTER EGG - FORKLIFT RACE -", 0
.define MAX_SOUND_INDEX 4

SoundTest:
  ; Wait for no buttons to be pressed
-:rst $08 ; Wait for VBlank
  ld a, ($c001) ; Current buttons, active low
  inc a ; increment to 0 if none pressed
  jr nz, -
  
  ; Draw some text
  ld hl, TileMapWriteAddress(11, 15)
  ld de, _SoundTestText
  call $62f ; _LABEL_62F_DrawNullTerminatedTilemap

  xor a

_NewSongSelected:
  ld (SoundTestCurrentIndex), a
  ; Look up in table
  add a, a
  add a, a
  add a, a
  add a, a
  add a, a
  ld hl, _TrackData
  add l
  ld l, a
  jr nc, +
  inc h
  ; Read trigger value
+:ld a, (hl)
  ld (SoundTestValueToPlay), a
  inc hl
  ; Draw text
  ex de,hl
  ld hl, TileMapWriteAddress(2, 17)
  call $62f ; _LABEL_62F_DrawNullTerminatedTilemap
  ; fall through to main loop

-:rst $08 ; Wait for VBlank
  ld a, ($c001) ; Current buttons, active low
  cpl
  ; Up+1 = end sound test
  cp %010001
  jp z, SplashEnd
  ld c, a
  ld a, ($c01a) ; Previous buttons, active high
  and c
  ; Now a = newly pressed buttons
  
  bit 0, a
  jr z, +
  ; Up is pressed
  ld a, (SoundTestCurrentIndex)
  or a
  jr z, - ; can't decrement past 0
  dec a
  jr _NewSongSelected

+:bit 1, a
  jr z, +
  ; Down is pressed
  ld a, (SoundTestCurrentIndex)
  inc a
  cp MAX_SOUND_INDEX+1
  jr z, - ; ignore
  jr _NewSongSelected

+:and %110000
  jr z, -
  ; 1 or 2 pressed
  ; Play the song
  ld a, (SoundTestValueToPlay)
  ld ($c100), a
  jr -
.ends

.include "backgrounds/stage1.asm"
.include "backgrounds/stage2.asm"
.include "backgrounds/stage3.asm"
.include "backgrounds/stage4.asm"

; Save space by simplifying the initial road loader
; Original:
; _LABEL_3532_DrawSkyTilemap: 18 bytes code
; _DATA_3544_CloudsTilemap: 130 bytes
; _LABEL_9D5_DrawRoad: 51 bytes code
; _DATA_957_HUDTilemap: 126 bytes
; _DATA_88C_Road: 202 bytes
; Total: 527 bytes
; After:
; Tilemap: 303 bytes
; Loading code: 9 bytes
; Total: 312 bytes (?)
.unbackground $3532 $35c5
.unbackground $088b $a25
  IncludeCompressedInSection "InGameTilemap"
.unbackground $100 $108 ; Calls to three functions
.org $100
.section "In-game tilemap loader" force
  ld de, InGameTilemap
  ld hl, TileMapWriteAddress(0, 0)
  call ReloadSceneryTiles ; exact fit
.ends

; We still need more space, so now let's target the 
; 192 bytes of $20 used to draw an empty skyline.
.unbackground $3ca9 $3d6a
; That's used via _DATA_3CA9_EmptySkyTilemap (no longer needed
; due to the replacement tilemap above) and _DATA_3CAA_BlankBackground
; in the backgrounds table. We replace that pointer with 0...
  PatchW $39a7 $0000
; The code loads this to _RAM_C04D_BackgroundDataPointer.
; We patch when that's read, to handle the null.
  PatchCall $3984 BackgroundDataPointerHook
.section "BackgroundDataPointerHook" free
BackgroundDataPointerHook:
  ; New code
  ld a, h
  or l
  jr z, _zero
_realPointer:
  ; What we replaced to get here
  add hl, bc
-:ex de, hl
  jp $18 ; VDPAddressToHL and return
_zero:
  ; Else, we want to point de to three blank tiles.
  ld hl, $39a9 ; Stage 1 background start
  jr -
.ends

; OK, now we have space, let's use it all up again...
; Let's add "extended play" with the stage name
.unbackground $3e99 $3f86
  PatchW $3e59 TextTable-4
.section "Text table" free
TextTable:
.dw _GameOverText,                TileMapWriteAddress(11, 7)  ; 1
.dw _CongratulationsText,         TileMapWriteAddress(8, 7)   ; 2
.dw _ChallengeTheNextCourseText,  TileMapWriteAddress(3, 7)   ; 3
.dw _32SpacesText,                TileMapWriteAddress(0, 7)   ; 4
.dw _Stage1Text,                  TileMapWriteAddress(5, 7)   ; 5
.dw _Stage2Text,                  TileMapWriteAddress(4, 7)   ; 6
.dw _Stage3Text,                  TileMapWriteAddress(1, 7)   ; 7
.dw _Stage4Text,                  TileMapWriteAddress(3, 7)   ; 8
.dw _Stage5Text,                  TileMapWriteAddress(6, 7)   ; 9
.dw _32SpacesText,                TileMapWriteAddress(1, 7)   ; a
.dw _ExtendedPlayText,            TileMapWriteAddress(9, 7)   ; b
;                                  |<X-------------><-------------X>|
_GameOverText:                .asc            "GAME OVER", 0
_CongratulationsText:         .asc         "CONGRATULATIONS!", 0
_ChallengeTheNextCourseText:  .asc    "CHALLENGE THE NEXT COURSE", 0
_32SpacesText:                .asc "                                ", 0
_Stage1Text:                  .asc      "FIRST STAGE -CIRCUIT-", 0
_Stage2Text:                  .asc     "SECOND STAGE -SEASIDE-", 0
_Stage3Text:                  .asc   "THIRD STAGE -MONUMENT VALLEY-", 0
_Stage4Text:                  .asc    "FOURTH STAGE -CITY NIGHT-", 0
_Stage5Text:                  .asc       "LAST STAGE -CIRCUIT-", 0
_ExtendedPlayText:            .asc          "EXTENDED PLAY", 0
.ends

; We change the text to "extended play" on the first three flashes
.define FlashOnFrames 12 ; original is 20
.define FlashOffFrames 4 ; original is 20
.define FlashCount 6 ; original is 3
.unbackground $1f3 $21e ; We may as well replace it now...
.org $1f3
.section "Stage end text flashing" force
TextFlashing:
    cp FlashOnFrames+1
    jr nz, ++
    ; FlashOnFrames+1 -> show stage name
    ; Check the repeat counter (new code)
    ld a, ($c079) ; _RAM_C079_MessageFlashCounter
    cp FlashCount
    call z, ShowSplit
    cp 4
    ld a, $b ; Value for "extended play"
    jr nc, +
    ld a, ($c007) ; _RAM_C007_StageNumber ; Value if < 4
    add a, 5
+:  ld ($c064), a ; _RAM_C064_TextTrigger
    ld de, $40E4 ; _LABEL_40E4_SoundFunction_GoSign
    ld ($c101), de ; _RAM_C101_SoundFunctionPointer
++: dec (hl)
    jp nz, $21f ; after this code
    ; Zero -> blank
    ld a, $0A ; 27 spaces
    jp TextFlashingContinued ; out of space
.ends
.section "TextFlashingContinued" free
TextFlashingContinued:
    ld ($c064), a ; _RAM_C064_TextTrigger
    ld de, $40E4 ; _LABEL_40E4_SoundFunction_GoSign
    ld ($c101), de ; _RAM_C101_SoundFunctionPointer
    ld hl, $c079 ; _RAM_C079_MessageFlashCounter
    dec (hl)
    jp z, +
    ld a, FlashOnFrames+FlashOffFrames
    ld ($c078), a ; _RAM_C078_MessageFlashFrameTimer
    jp $21f
+:  call ClearSplit
    jp $21f
.ends
  ; Patch other places where the flashing frame count is used
  PatchB $4e10 FlashCount
  PatchB $4e0b FlashOnFrames+1


.ifdef TIMING_PALETTE

; Change the border colour during vblank
  PatchCall $1ad VBlankStart

.section "VBlankStart" free
VBlankStart:
  ; our code
  ld a, $0d
  out ($bf), a
  ld a, $87
  out ($bf), a
  ; what we replaced to get here
  jp $37f6
.ends

.endif


; We sometimes get glitching of the stage end text 
; because the frame time takes too long and the line interrupts
; for scrolling are missed. We rewrite it to move parts
; to after re-enabling interrupts. These can only be parts not 
; accessing the VDP.
.unbackground $245 $26c
.org $245
.section "Rearranged VBlank" force
  jp VBlankFix
.ends
.section "VBlankFix" free
VBlankFix:
    ; We enable interrupts now, to allow line interrupts
    ei
    ; Then continue with what we replaced
    call $790 ; _LABEL_790_ReadControls
    ld ($c001), a ; _RAM_C001_Buttons
.ifdef TIMING_PALETTE
    di
    ld a, $0e
    out ($bf), a
    ld a, $87
    out ($bf), a
    ei
.endif
    call $404f ; _LABEL_404F_SoundUpdate
    call SplitAddAFrame
EndOfVBlank:
    ei ; again, so pause works
    ld a, $01
    ld ($c002), a ; _RAM_C002_VBlankComplete
    ld hl, $c073 ; _RAM_C073_VBlankCounter
    inc (hl)
.ifdef TIMING_PALETTE
    di
    ld a, $0c
    out ($bf), a
    ld a, $87
    out ($bf), a
    ei
.endif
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
  ret
.ends
  ; Fix up jump
  PatchW $1da EndOfVBlank


; Patch tones for SG-1000 mode so 1/16 tones work
  PatchCall $44f5 ToneFix
.section "ToneFix" free
ToneFix:
  push af
    ; Check note is in range for our table
    cp $a0-$80
    jr c, _no ; note is <$a0
    cp $ab-$80
    jr nc, _no ; note is >$aa
    ld a, (IsSG1000)
    or a
    jr nz, +
_no: 
  pop af
  ; What we replaced to get here
  ld hl, $4640 ; _DATA_4640_ToneTable
  ret
+:  ; OK, so what channel is this?
    ld a, (ix+1) ; Command high bits
    cp $e0 ; ch3
    jr nz, _no
    ; OK, so now get our note back
  pop af
ToneFixActive:
  ; We expect one of these...
  ; 🎵E5 = $a0 -> E1 = 41.20 Hz 
  ; 🎵G5 = $a3 -> G1 = 49.00 Hz 
  ; 🎵A5 = $a5 -> A1 = 55.00 Hz 
  ; 🎵C6 = $a8 -> C2 = 65.41 Hz 
  ; 🎵D6 = $aa -> D2 = 73.42 Hz 
  sub $a0 - $80 ; index into table
  ld hl, _table
  ld b, 0
  ld c, a
  add hl, bc
  ; read it
  ld a, (hl)
  ; use that
  ld (ix+15), a
  xor a ; all have high byte 0
  ld (ix+16), a
  ; and jump to the code after the lookup
  pop bc ; discard return address
  jp $4506
  
_table:
.db $B5 ; Corrected PSG tone values for E1 up to D2
.db $AB
.db $A1
.db $98
.db $90
.db $88
.db $80
.db $79
.db $72
.db $D7
.db $66
.ends

; Patch the Easter Egg to set the flag needed above
.define IsSG1000 $c00e
  PatchCall $7f2d EasterEggHook
.section "EasterEggHook" free
EasterEggHook:
  ; What we replaced to get here
  call $4131 ; _LABEL_4131_InitialiseLow10VoiceData
  ; new code
  ld a, 1
  ld (IsSG1000), a
  ret
.ends

; Let's try to do split times!
.define SplitSecondsTens $c080
.define SplitSecondsUnits $c081
.define SplitSecondsTenths $c082
.define SplitSecondsHundredths $c083
.section "SplitAddAFrame" free
SplitAddAFrame:
  ; This is called from inside VBlank.
  ; We copy the code used in the original game's frame counter
  ; to detect if it's in a game
  ld a, ($c02d) ; _RAM_C02D_PauseFlag
  or a
  ret nz
  ld a, ($c000) ; _RAM_C000_GameState
  bit 5, a
  ret nz
  ld a, ($c049) ; ???
  or a
  ret nz
  ; OK, we are in-game
  ; We do the maths per-frame rather than count frames
  ; and try to format it later
  ; Hundredths are handled oddly because we are adding 1/60th
  ld a, (SplitSecondsHundredths)
  ld hl, _HundredthsTable
  add a, l
  ld l, a
  adc h
  sub l
  ld h, a
  ; now (hl) is our new value
  ld a, (hl)
  ld (SplitSecondsHundredths), a
  or a
  ret nz
  ; For the rest, we can loop as they are all base 10
  ld hl, SplitSecondsTenths
-:ld a, (hl)
  inc a
  cp 10
  jr z, +
  ld (hl), a
  ret
+:xor a
  ld (hl), a
  dec hl ; Next unit up
  jr - ; Loop, we will eventually get out

_HundredthsTable:
.db 2 ; 0 -> 2
.db -1
.db 3 ; 2 -> 3
.db 5 ; 3 -> 5
.db -1
.db 7 ; 5 -> 7
.db -1
.db 8 ; 7 -> 8
.db 0 ; 8 -> 10
.ends

; Patch in initialisation of the time to zero at the start of the game
  PatchCall $2c8 InitSplitTimer
.section "InitSplitTimer" free
InitSplitTimer:
  ; What we replaced to get here
  ld ($C300), a ; _RAM_C300_Player+0
  ; Our code
ResetSplit: ; also called from elswhere
  ld hl, 0
  ld (SplitSecondsTens), hl
  ld (SplitSecondsTenths), hl
  ret
.ends

; Patch the stage end text trigger to also reset the scroll
  PatchCall $4e0c ResetScrollOnCheckpoint
.section "ResetScrollOnCheckpoint" free
ResetScrollOnCheckpoint:
  ; What we replaced to get here
  ld ($c078), a ; _RAM_C078_MessageFlashFrameTimer
  ; And our extra
ResetScroll:
  xor a
  ld ($c051), a ; _RAM_C051_XScroll_BackgroundScenery
  ret
.ends

; The same for CONGRATULATIONS
  PatchCall $3f89 ResetScrollAtEnd
.section "ResetScrollAtEnd" free
ResetScrollAtEnd:
  ; What we replaced to get here
  ld ($c064), a ; _RAM_C064_TextTrigger
  call ResetScroll
  rst $8 ; wait for vblank
  jp ShowSplit ; Show it now
.ends

; Clear it on "challenge the next course"
  PatchCall $3ff3 ClearSplitAfterCongratulations
.section "ClearSplitAfterCongratulations" free
ClearSplitAfterCongratulations:
  ; What we replaced to get here
  ld ($c064), a ; _RAM_C064_TextTrigger
  ; fall through

ClearSplit:
  ld hl, TileMapWriteAddress(9, 9)
  rst $18 ; VDPAddressToHL
  ld bc, ((-16) << 8) + 13 ; 13 characters, " "
-:call $24f0 ; _LABEL_24F0_WriteDigitBToVDP
  dec c
  jr nz, -
  ret
.ends

; Now we want to format the time onto the screen
.section "Show split" free
_split: .asc 9, "LAPTIME", 0
ShowSplit:
  push af
  push hl
    ld hl, TileMapWriteAddress(9, 9)
    ld de, _split
    call $62f ; _LABEL_62F_DrawNullTerminatedTilemap
    ld hl, TileMapWriteAddress(17, 9)
    rst $18 ; VDPAddressToHL
    ld hl, SplitSecondsTens
    ld b, (hl)
    call $24f0 ; _LABEL_24F0_WriteDigitBToVDP
    inc hl
    ld b, (hl)
    call $24f0 ; _LABEL_24F0_WriteDigitBToVDP
    ; cheat for "
    ld b, 39
    call $24f0 ; _LABEL_24F0_WriteDigitBToVDP
    inc hl
    ld b, (hl)
    call $24f0 ; _LABEL_24F0_WriteDigitBToVDP
    inc hl
    ld b, (hl)
    call $24f0 ; _LABEL_24F0_WriteDigitBToVDP
    ; As soon as we are done, rest the counters
    call ResetSplit
  pop hl
  pop af
  ret
.ends


; SFX and music fight over channel PSG0.
; Let's amend the code that writes to the PSG to avoid this.
; $c108 is non-zero while SFX is active.
  PatchCall $421f SoundFightFix
  PatchB $4222 0
.section "SoundFightFix" free
SoundFightFix:
; Patched over:
; ld c, a
; ld a, e
; and $0F
; Need to protect:
; a = channel mask
; ix = channel struct address
; de = tone value
; l = attenuation

  ; a = channel mask
  cp PSG0
  jr z, +
  ; What we overwrote to get here
--:
  ld c, a
  ld a, e
  and $0F
  ret

+:; is an SFX active?
  ld a, ($c108)
  or a
  jr nz, +
  ; No
-:ld a, PSG0
  jr --
+:; is this a music channel?
  push hl
    push ix
    pop hl
    ld bc, $10000 - $c250
    add hl, bc
  pop hl
  jr nc, -
  ; Yes, so skip
  ; discard return address
  pop bc
  ; so we can return to the parent
  ret
.ends

; Now we have no engine sounds, we don't need to update the
; bike RPM. This saves a lot of space...
.unbackground $115f $12e0 ; Lookup tables
.unbackground $b0b $b38 ; Code
.org $b0b
.section "Skip RPM" force
  jp $b39
.ends


; The time display is a bit inefficient in tile usage. Let's improve that.
.unbackground $24a6 $24ef
.org $24a6
.section "Time left display" force
DrawTimeLeft:
  ; hl points to the number
  ld a, (hl)
  ; Get the tens digit
  ld b, -1
  ld e, 10
-:sub e
  inc b ; Count how many times we can subtract 10 until it underflows
  jr nc, -
  ld de, TileMapWriteAddress(15, 0) ; Left digit
  push af
    call +
  pop af
  add a, 10 ; Restore units
  ld b, a
  ld de, TileMapWriteAddress(16, 0) ; Right digit
  ; Fall through
+:sla b ; x2
  ld h, 0
  ld l, b
  ld bc, DigitTilemaps
  add hl, bc
  ld b, 2
  rst $20 ; WriteDataToVDP
  ; Add to hl to point to the right data
  push de
    ld de, 18
    add hl, de
  pop de
  ; Second row
  push hl
    ld hl, $40
    add hl, de
    ex de, hl
  pop hl
  ld b, 2
  jp $20 ; and done
.ends
.section "Digit tilemaps" free
DigitTilemaps:
.include "generated/DigitsTiles.inc"
.ends

; High score saving

; If we access SRAM then wew need to move the stack down...
  PatchW $0004 $dff0
  
; We also want Emulicious to emulate SRAM, so let's tickle 
; the register...
  PatchCall $0071 MakeEmuliciousEmulateSRAM
.section "MakeEmuliciousEmulateSRAM" free
MakeEmuliciousEmulateSRAM:
  ld b, 8
-:ld a, 8
  ld ($fffc), a
  ld ($800f), a
  ld a, $80
  ld ($fffc), a
  djnz -
  ret
.ends

; High score is stored at _RAM_C4C1_HighScore_BCD as 3 bytes BCD
; We hook when it's first drawn
  PatchCall $436 HighScoreLoad
.section "HighScoreLoad" free
_marker: .db "HELLO WORLD"
HighScoreLoad:
;  ; Let's check if we have anything saved
  ld a, $08
  ld ($fffc), a ; SRAM on
  ld hl, $8000 ; Start of SRAM
  ld de, _marker ; Freeload on this
  ld b, _sizeof__marker
-:ld a, (de)
  cp (hl)
  jr nz, _failed
  inc hl
  inc de
  djnz -
  ; Marker is there, copy the data
  ld hl, $8010
  ld de, $c4c1 ; _RAM_C4C1_HighScore_BCD
-:ld bc, 3
  ldir
  ; Disable SRAM
  ld a, $80
  ld ($fffc), a
  ; What we replaced to get here
  ld hl, $c4c1 ; _RAM_C4C1_HighScore_BCD
  ret
_failed:
  ; Let's write the marker and a zero high score
  ld hl, _marker
  ld de, $8000
  ld bc, _sizeof__marker
  ldir
CopyHighScoreToSRAM:
  ld hl, $c4c1
  ld de, $8010
  jr -  
.ends

; Now we hook the high score save
  PatchCall $3601 HighScoreSave
.section "HighScoreSave" free
HighScoreSave:
  ; What we replaced to get here
  ldir ; Copy score to high score
  ; Now copy it to SRAM too
  ld a, $08
  ld ($fffc), a ; SRAM on
  jp CopyHighScoreToSRAM ; Can reuse the code above
.ends


; Further title screen hacking...
; We use memory in the $d7c0..f range as that's free here
.enum $d7c0
  TitleScreenDataPointerPointer dw ; pointer into table
  TitleScreenDataPointer dw
  TitleScreenAnimationActive db ; 0 = done
  TitleScreenAnimationWaitCounter db ; Delay before drawing
  TitleScreenVRAMPointer dw ; VRAM address to write at next
  TitleScreenLetterMovementCounter db ; Counts down moves
.ende
.section "TitleScreenAnimationPart1" superfree
TitleScreenAnimationPart1:
  ; We have loaded the tilemap to VRAM. Now copy part of it to RAM...
  ; $c700..$df9f = RAM copy of tiles, lots of space but we need to restore the data if we use it
  ld hl, TileMapWriteAddress(5, 3) - $4000 ; Read address, top left of logo
  ld de, $c700 ; Tile copy in RAM
  ld bc, 32*2*8 ; 8 rows = 512 bytes
  call $662 ; _LABEL_662_LdirFromVDP
  ; Now we blank the tilemap...
  ld hl, TileMapWriteAddress(5, 3)
  rst $18 ; VDPAddressToHL
  ld bc, 32*2*8
-:xor a
  out ($be), a
  dec bc
  ld a, b
  or c
  jr nz, -
  ; Now initialise the RAM we use
  ld hl, TitleScreenAnimationData
  ld (TitleScreenDataPointerPointer), hl
  ld a, 1
  ld (TitleScreenAnimationActive), a

TitleScreenAnimationNextData:
  ld hl, (TitleScreenDataPointerPointer)
  ld a, (hl)
  cp -1
  jr z, _alldone
  inc hl
  ld (TitleScreenAnimationWaitCounter), a
  ld e, (hl)
  inc hl
  ld d, (hl)
  inc hl
  ; Else save it
  ld (TitleScreenDataPointer), de
  ld a, (hl)
  ld (TitleScreenLetterMovementCounter), a
  ; Store moved pointer
  inc hl
  ld (TitleScreenDataPointerPointer), hl
  ; Now stuff that's invariant
  ld hl, TileMapWriteAddress(31, 3)
  ld (TitleScreenVRAMPointer), hl
  ret
  
_alldone:
  xor a
  ld (TitleScreenAnimationActive), a
  ret
  
TitleScreenAnimationData:
.table byte, word, byte
.row  0, $c700+6*0, 27
.row  9+33, $c700+6*1, 24
.row 12+33, $c700+6*2, 21
.row 15+33, $c700+6*3, 18
.row 18+33, $c700+6*4, 15
.row 21+33, $c700+6*5, 12
.row 24+33, $c700+6*6,  9
.row 27+33, $c700+6*7,  6
.db -1 ; terminator
.ends

; We need to restore the art we ruined above
.section "TitleScreenAnimationPart2" superfree
ReloadSceneryTiles:
  call dzx0_vram.DecompressZX0 ; What we replaced to get here
  ; Then trigger a (slow) reload to VRAM
  ld a, $b ; means "load them all"
  ld ($c068), a
  ; But also put the right data back in RAM
  ld hl, $c700 ; _RAM_C700_RAMTiles
  ld de, SpriteTiles2
  jp dzx0_ram.DecompressZX0 ; and return
.ends

; OK, now let's try to do something on the title screen, 
; during VBlank. Luckily not much else happens so we can 
; catch the end of the VBlank handler and still do stuff.
  PatchCall $47d TitleScreenAnimationPart3
.section "TitleScreenAnimationPart3" free
TitleScreenAnimationPart3:
  ; Check if we are done
  ld a, (TitleScreenAnimationActive)
  or a
  jr z, _done
  ; If not, check the counter
  ld a, (TitleScreenAnimationWaitCounter)
  or a
  jr nz, _counting
  ; Counter is 0, carry on
  ld hl, (TitleScreenVRAMPointer)
  ld de, (TitleScreenDataPointer)
  ld bc, (8 << 8) + $be ; Row count
-:push bc
    rst $18 ; VDPAddressToHL
    ex de, hl
      outi ; 6 bytes = 3 columns
      outi
      outi
      outi
      outi
      outi
      ; Draw a blank to the right
      xor a
      out (c), a
      out (c), a
      ld bc, 64-6 ; amount to add to source pointer
      add hl, bc
    ex de, hl
    ld bc, 64 ; amount to add to dest pointer
    add hl, bc
  pop bc
  djnz - ; Repeat 
  ; Now set up for the next frame
  ld hl, TitleScreenVRAMPointer
  dec (hl)
  dec (hl)
  ld hl, TitleScreenLetterMovementCounter
  dec (hl)
  ; If it gets to 0, move to the next char
  call z, TitleScreenAnimationNextData
  ; fall through
_done:
  ; What we replaced to get here
  ld hl, $c4c0 ; _RAM_C4C0_Level
  ret

_counting:
  dec a
  ld (TitleScreenAnimationWaitCounter), a
  jr _done
.ends

; There is some overflow. Let's change the function that moves
; all the sprites to Y=$ef to instead hide the left column.
.section "Sprites hider" free
HideSprites:
  ld hl, $7f00
  rst $18 ; VDPAddressToHL
  ld bc, (6 << 8) + $be
  xor a
-:out (c), a
  add 16
  djnz -
  ld a, $d0
  out (c), a ; terminator
  ld hl, $7f80
  rst $18 ; VDPAddressToHL
  ld b, 12
  ld hl, $0008
-:out (c),l
  out (c),h
  djnz -
  ret
.ends
  PatchW $3b5 HideSprites
  PatchW $783 HideSprites

; Patch out the delay on startup
  PatchB $a9 0
  PatchW $aa 0

; OK, now it's 26th March and we have another idea
; and only 56 bytes of space once the art is in place.
; Time to free up some more...

.include "acceleration.asm"
; We have halved the size of the lookup table, so we need
; to fix the pointers and divide the speed by 2...
  PatchW $a83 AccelerationTable+0
  PatchW $a8b AccelerationTable+90/2
  PatchW $a93 AccelerationTable+180/2
  PatchCall $aae AccelerationDivideByTwo
  PatchB $ab1 0 ; actually already 0, but we want an explicit nop
.section "AccelerationDivideByTwo" free
AccelerationDivideByTwo:
; Replaced:
; add hl, de
; ld e, (hl)
; ld d, $00
  ; Divide hl by 2
  srl h
  rr l
  add hl, de
  ld e, (hl)
  ld d, 0
  ret
.ends

; Now we have 197 bytes! Now we start to redraw the start signs...

; Remove code for drawing tilemap rects and filling them,
; and code + data for managing the start light sequence
.unbackground $3659 $3707
.unbackground $3723 $373b

; Important entry points:
; _LABEL_3659_DrawStartLights: draw them, set RAM state
; _LABEL_3686_UpdateStartLights: per-frame updates
  PatchCall $13b DrawStartLights
  PatchCall $1e5 UpdateStartLights

.section "Draw start lights" free
DrawStartLights:
  ; Important stuff from the original
  ld a, 4
  ld ($c049), a ; _RAM_C049_StartLightPhase
  ld a, 174 ; $AE ; Initial counter before lights come on
  ld ($c04a), a ; _RAM_C04A_StartLightTimer
  ld a, 5 ; Stage 1
  ld ($c064), a ; _RAM_C064_TextTrigger
  ld a, $86 ; race start
  ld ($c100), a ; _RAM_C100_SoundTrigger
  
  ; Wait for line 192
-:in a, ($7e)
  cp 192
  jr nz, -
  di
  
  ; There are four lights...
  ld hl, TileMapWriteAddress(2, 10)
  call DrawLightPair
  ld hl, TileMapWriteAddress(25, 10)
  call DrawLightPair
  
  ; Now draw the top
  ld hl, TileMapWriteAddress(15, 8)
  ld de, $8283 ; Tiles to use
  call DrawBar
  ld hl, TileMapWriteAddress(2, 8)
  call DrawBar
  ld hl, TileMapWriteAddress(15, 9)
  ld de, $8485
  call DrawBar
  ld hl, TileMapWriteAddress(2, 9)
  call DrawBar
  ; Finally the GO! tiles at 1c, 1d, 20
  ld hl, TileMapWriteAddress(14, 9)
  rst $18
  ld hl, _goTiles
  ld b, _sizeof__goTiles
  otir

  ei
  ret

_goTiles: .db $1c, $08, $1d, $08, $20, $08

DrawLightPair:
  ld de, LightTilemap
  ; We emit 2x2x5 first...
  ld bc, 5 * 256 + $be
-:rst $18 ; VDPAddressToHL
  push hl
    call _emitTwo
    ; And repeat from the values saved in hl
    out (c), h
    ld a, 9
    out (c), a
    out (c), l
    ld a, 9
    out (c), a
  pop hl
  call _nextRow
  djnz -
  ; Then we want to draw the legs, four times
  ; de points to the data we want... and hl is two less than we want
  inc hl
  inc hl
  ld b, 4
-:rst $18 ; VDPAddressToHL
  push hl
    call _emitTwo
    dec de ; rewind
    dec de
  pop hl
  call _nextRow
  djnz -
  ; And the foot
  inc de
  inc de
  rst $18
  ; fall through!

_emitTwo:
  ex de, hl ; so hl = source
  ld a, (hl)
  inc hl
  out (c), a
  ld d, a ; remember it
  ld a, 9 ; high byte
  out (c), a
  ld a, (hl)
  inc hl
  out (c), a
  ld e, a ; remember it
  ld a, 9 ; high byte
  out (c), a
  ex de, hl
  ret

_nextRow:
  ; Add 64 to the VRAM address in hl, preserving de
  push de
    ld de, 64
    add hl, de
  pop de
  ret

LightTilemap: .incbin "generated/light-tilemap.lsbtilemap"

DrawBar:
  rst $18 ; VDPAddressToHL
  ld b, 7 ; assume c is $be
  ld a, 9 ; High byte
-:out (c), d
  out (c), a
  out (c), e
  out (c), a
  djnz -
  ret

UpdateStartLights:
  ; Important stuff from the original
  ld a, ($c049) ; _RAM_C049_StartLightPhase
  or a
  ret z
  ld hl, $c04a ; _RAM_C04A_StartLightTimer
  dec (hl)
  ret nz
  ld (hl), 60 ; $30 ; Time between light changes
  dec a
  ld ($c049), a ; _RAM_C049_StartLightPhase
  jr z, _clearLights

  ; Get the light phase data. It counts 3, 2, 1
  dec a
  add a, a
  add a, a
  ld e, a
  ld d, 0
  ld hl, _data
  add hl, de
  ; We want to draw that twice
  ld de, TileMapWriteAddress(2, 11)
  push hl
    call DrawLights
  pop hl
  ld de, TileMapWriteAddress(25, 11)
  ; fall through and return

DrawLights:
  ; First read the offset to add to de
  push de
    ld c, (hl)
    inc hl
    ld b, (hl)
    inc hl
  pop de
  ex de, hl
  add hl, bc
  rst $18 ; now we are pointing at it
  push hl
    ex de, hl ; get data pointer back in hl
    ld e, (hl)
    inc hl
    ld d, (hl) ; Now we are pointing at tilemap data in de
    ; We want to emit it twice with 9s in between
    ld c, $be
    call +
  pop hl
  call _nextRow
  rst $18
+:call _emitTwo
  dec de
  dec de
  jp _emitTwo ; and return

_data:
.dw  64, _blue ; Blank + blue
.dw   0, _red2  ; Blank + red
.dw   0, _red1  ; Red + blank

_red2: .db $76 $77 ; overlaps into
_red1: .db $7e $7f ; overlaps into
_blue: .db $76 $77 $80 $81

_clearLights:
  ld a, $a ; Blank
  ld ($c064), a ; _RAM_C064_TextTrigger

  ; Now we want to clear all sorts of stuff...
  ld hl, TileMapWriteAddress(1, 8) - $4000 ; source
  ld de, TileMapWriteAddress(2, 8) ; dest
  ld bc, (32-5)*256 + 2 ; cols, rows
  call _copyTilemap

  ; Now the lights themselves...
  ; hl is at a good place
  push hl
    ld de, TileMapWriteAddress(2, 10) ; dest
    ld bc, 4 * 256 + 5 ; cols, rows
    push bc
      call _copyTilemap
    pop bc
  pop hl
  ld de, TileMapWriteAddress(25, 10) ; dest
  call _copyTilemap

  ; hl is at a good place
  push hl
    ld de, TileMapWriteAddress(3, 15) ; dest
    ld bc, 2 * 256 + 5 ; cols, rows
    push bc
      call _copyTilemap
    pop bc
  pop hl
  ld de, TileMapWriteAddress(26, 15) ; dest
  ; fall through and return

_copyTilemap:
  ; Copy b rows from hl to de (VRAM addresses), writing c columns
--:
  push bc
    rst $18 ; Set read address
    push hl
      ; Read it in (two bytes)
      ld c, $be
      in h, (c)
      in l, (c)
      ; Set write address
      ex de, hl
      rst $18
      ex de, hl
      ; Write it out b times
-:    out (c), h
      out (c), l
      djnz -
    pop hl
    ; Now go down one row for both source and dest
    ex de, hl
    call _nextRow
    ex de, hl
    call _nextRow
  pop bc
  ; And repeat
  dec c
  jr nz, --
  ret
.ends
