; Simple 32KB memory map
.memorymap
slotsize $8000
slot 0 $0000
defaultslot 0
.endme

.rombankmap
bankstotal 1
banksize $8000
banks 1
.endro

.background "hangon-j.sms"

; Empty space at end
.unbackground $7f4d $7fff
; So we can add a header!
.sdsctag 0.1, "Hang On enhanced", "SMS Power! Hacks Competition 2026", "chirinea"

; Helper macros for patching
.macro PatchW args _address, _value
.org _address
.section "Auto patch @ \1" overwrite
PatchAt\1:
  .dw _value
.ends
.endm

.macro PatchB args _address, _value
.org _address
.section "Auto patch @ \1" overwrite
PatchAt\1:
  .db _value
.ends
.endm

.macro PatchCall args _address, _value
.org _address
.section "Auto patch @ \1" overwrite
PatchAt\1:
  call _value
.ends
.endm

.function colour(r,g,b) (r+(g<<2)+(b<<4))
.function TileMapWriteAddress(x, y) ($3800 + (y*32+x)*2) | $4000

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
.db $30, $00, $2A, $2c, $08, $04, $3F, $2A ; 1st Stage -Circuit-
.db $35, $00, $2A, $1C, $18, $14, $3F, $3a ; 2nd Stage -Seaside-
.db $0b, $00, $2A, $1B, $06, $0D, $2F, $0A ; 3rd Stage -Monument Valley-
.db $00, $00, $2A, $38, $20, $3C, $10, $00 ; 4th Stage -City Night-
.db $1B, $2A, $00, $1C, $08, $04, $2F, $3A ; Last Stage -Circuit-

GroundPalettes: ; changing backgrounds, 28 bytes, $3dfa..3e15
; For the ground and road?
; No longer swapped!
; Road is always the same as the lines palette effect needs to match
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
  IncludeCompressedInSection "TitleScreenTiles"
  IncludeCompressedInSection "LogoTiles"
  IncludeCompressedInSection "LogoTilemap"

  PatchW $746+1 BackgroundTiles
  PatchW $70c+1 SpriteTiles1
  PatchW $718+1 SpriteTiles2
  PatchW $3ba+1 TitleScreenTiles

  ; We hook the title screen logo load...
.unbackground $424 $42f
.org $424
.section "Title screen logo mod part 1" force
; Old code:
;	ld hl, $78CA
;	ld de, _DATA_55D_Tilemap_HangOnLogo
;	ld bc, $1408 ; 20x8
;	call _LABEL_3708_EmitTilemapRectangle
  ld de, LogoTiles
  ld hl, $4000 + 359 * 32 ; Replaces the SMS POWER! splash
  call dzx0_vram.DecompressZX0
  call TitleScreenHook
  ; Exact size match, no need to pad or jump
.ends

.section "TitleScreenHook" free
TitleScreenHook:
  ld de, LogoTilemap
  ld hl, TileMapWriteAddress(-1, 3)
  jp dzx0_vram.DecompressZX0 ; and return
.ends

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

  PatchW $045d 600 ; Title screen timeout, original is 440 frames
  

  ;PatchW $46c8 1 ; Patch 🎵hi3
  
; Splash screen and logo
.unbackground $5fd $622 ; Mark III logo tilemap
.section "SplashScreenTilemap" free
SplashScreenTilemap: .incbin "generated/splash-tilemap.lsbtilemap"
.ends
  PatchW $3e1 SplashScreenTilemap

; Rearranging the tile usage means some tilemaps need to be corrected
.define OFFSET_EXTRA -43-35
  PatchB $52f $AE+OFFSET_EXTRA ; (c)
  PatchB $531 $AF+OFFSET_EXTRA ; S
  PatchB $532 $B0+OFFSET_EXTRA ; E
  PatchB $533 $B1+OFFSET_EXTRA ; G
  PatchB $534 $B2+OFFSET_EXTRA ; A
  ;PatchB $549 $AE+OFFSET_EXTRA ; (c)
  ;PatchB $54b $AF+OFFSET_EXTRA ; S
  ;PatchB $54c $B0+OFFSET_EXTRA ; E
  ;PatchB $54d $B1+OFFSET_EXTRA ; G
  ;PatchB $54e $B2+OFFSET_EXTRA ; A
  ;PatchB $557 $B3+OFFSET_EXTRA ; T
  ;PatchB $558 $B4+OFFSET_EXTRA ; M

; Change the title screen text
.unbackground $536 $54f ; old text
.section "Title screen text" free
NewTitleScreenText1: .db 9, "MOD BY MAXIM J CHIRINEA", 0
NewTitleScreenText2: .db 1, "2026", 0
.ends
; Patch it in
  PatchW $4ec NewTitleScreenText1
  PatchW $4ee TileMapWriteAddress(2, 22)
  PatchW $4f0 NewTitleScreenText2
  PatchW $4f2 TileMapWriteAddress(26, 22)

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
.if COMPRESSION == "lzsa2"
.unbackground $80b $841
.include "asm/unlzsa2_fast.asm"

  PatchW $3c0+1 DecompressLZSA2ToVRAM
  PatchW $715+1 DecompressLZSA2ToVRAM
  PatchW $721+1 DecompressLZSA2ToRAM
  PatchW $74c+1 DecompressLZSA2ToVRAM
.endif
.if COMPRESSION == "zx0"
.unbackground $80b $841
.define ZX0Memory $c008 ; seems unused
.section "dzx0"
.define ZX0ToVRAM
.include "asm/dzx0_fast_sms.asm" namespace dzx0_vram
.undefine ZX0ToVRAM
.include "asm/dzx0_fast_sms.asm" namespace dzx0_ram
.ends

  PatchW $3c0+1 dzx0_vram.DecompressZX0
  PatchW $715+1 dzx0_vram.DecompressZX0
  PatchW $721+1 dzx0_ram.DecompressZX0
  PatchW $74c+1 dzx0_vram.DecompressZX0
.endif

; Change HUD
; 1. Rearrange the template
.macro Suffix9
.redefine _out $0900+\1
.endm
.unbackground $957 $9d4
.section "HUD replacement" free
HUDText:
.db 9 ; high byte
.db  "COURSE _  _lm f> SCORE     00ss"
.db "sLEFT ____ _no ?? SPEED ___KM ss" , 0
; lmno map to the gear LOW/TOP art
; f>/?? draw 60
; ss are the black tiles
; Q is the decimal point (although the game overwrites it anyway)
; The game will draw in the digits (and gear indicator) where I have _ here
.ends
; 2. Patch where the game draws stuff
; - Course number
  PatchW $0112+1 TileMapWriteAddress(8, 0)
; - Timer
  PatchW $24af+1 TileMapWriteAddress(15, 0)
  PatchW $24b8+1 TileMapWriteAddress(16, 0)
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
  PatchB $24E5 $3D; was 61 - changes a tile to make the number 4 look right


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
  ld a, $3f ; white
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
.org $43c0?
.section "New sound trigger check" force
; Old code:
;	bit 7, a ; 2 ; Check high bit
;	jp z, _LABEL_461C_ResetChannels11To14 ; 3 ; 0..7f -> stop sound
;	cp $94 ; 2
;	jp nc, _LABEL_461C_ResetChannels11To14 ; 3 ; 94..ff -> stop sound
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

/*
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
  SFX($19b, 10) 
  SFX($19c, 10) 
-:SoundJump(-) ; Hold the tone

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
  SFX($030, 2)
  SoundVolume(13)
  SFX($030, 2)
  SoundVolume(11)
  SFX($030, 3)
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
*/

; Sound test!
; We hook into the SMS POWER! splash
.unbackground $3ef $3fe
.define SplashEnd $3ff
.org $3ef
.section "Sound test hook part 1" force
; original code:
;-:
; rst $08 ; wait for VBlank
;	ld a, (_RAM_C001_Buttons)
;	cpl
;	ld c, a
;	ld a, (_RAM_C01A_Buttons_PreviousFrame)
;	and c
;	and $30
;	jr nz, +
;	djnz -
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
.db 9, "SOUND TEST", 0

_TrackData:
; Track titles from https://vgmdb.net/album/5233
; Centre:    --------====|====--------
.db $8f, 9, "          TITLE              ", 0
.db $85, 9, "HANG;ON ; THEME OF LOVE ;    ", 0 ; padded to 32 bytes per entry for easier lookup
.db $88, 9, "          GOAL               ", 0
.db $89, 9, "       NAME ENTRY            ", 0
.db $8A, 9, " EASTER EGG ; FORKLIFT       ", 0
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
  ld hl, TileMapWriteAddress(4, 17)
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

; Save some space by compressing the road tilemap
; Before: 142 bytes free
; After: 224 bytes free
; Saving: 82 bytes
.unbackground $88b $956 ; Road tilemap data
.unbackground $9d5 $a25 ; Road tilemap drawing code
  IncludeCompressedInSection "RoadTilemap"
.section "Road tilemap loader" free
LoadRoadAndHUDTilemap:
  ld de, HUDText
  ld hl, TileMapWriteAddress(1, 0) ; $7802
  call $62f ; _LABEL_62F_DrawNullTerminatedTilemap

  ld de, RoadTilemap
  ld hl, TileMapWriteAddress(0, 12)
  jp dzx0_vram.DecompressZX0 ; and return
.ends
  PatchW $103+1 LoadRoadAndHUDTilemap
