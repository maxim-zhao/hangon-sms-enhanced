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
.sdsctag 0.1, "Hang On enhanced", "", "chirinea"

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

.function colour(r,g,b) (r+(g<<2)+(b<<4))

; Change road colour from dark teal ($14) to grey ($15)
.define ROAD colour(1,1,1); $15
.define LINE colour(3,3,3); $3f
.org $138a
.section "Road lines cycling palette" overwrite
.dsb 4 ROAD
.dsb 4 LINE
.dsb 3 ROAD
.ends

.bank 0 slot 0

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
.db $00, $3F
.db $3e, $3a ; was $29, $25
.db $15, $14, $10, $00
.db $3e ; was $0F = yellow
.db $27, $30, $08, $00, $03, $3F, $00

Palette3:
; Background:  ; $3dda
.db $30 ; was $38
.db $00, $2A
.db $2c ; was $0C
.db $08, $04, $3F, $2A
.db $35 ; was $38
.db $00, $2A, $1C, $18, $14, $3F
.db $3a ; was $2A
; Sprites: ; $3dea
.db $0b ; was $38
.db $00, $2A
.db $1b ; was $0B
.db $0A, $06
.db $1f, $1b, $00 ; was $3F, $2A, $10
.db $00, $2A, $15
.db $2c ; was $26
.db $00, $10
.db $00 ; was $10

ExtraPalettes: ; changing backgrounds, 28 bytes, $3dfa..3e15
; No longer swapped!
.db $1B, $2A, $00, $1C ; was $07, $00, $2A, $0E
.db $08, $2F, $04, $3A ; was $0A, $06, $1F, $1B
.db $15, $14, $28, $2C ; was $14, $04, $08, $0C
.db $15, $04, $18, $2D ; was $14, $05, $09, $0D
.db $15, $06, $1A, $2F ; was $14, $06, $0A, $0E
.db $15, $00, $10, $20 ; was $14, $10, $20, $30
.db $15, $14, $29, $2C ; was $14, $16, $1A, $1B

.ends

; Tile assets
.unbackground $4fe3 $78d4
.section "BackgroundTiles" free
BackgroundTiles: .incbin "BackgroundTiles.pscompr"
SpriteTiles1: .incbin "SpriteTiles1.pscompr"
SpriteTiles2: .incbin "SpriteTiles2.pscompr"
TitleScreenLogoTiles: .incbin "TitleScreenLogoTiles.pscompr"
.ends

  PatchW $746+1 BackgroundTiles
  PatchW $70c+1 SpriteTiles1
  PatchW $718+1 SpriteTiles2
  PatchW $3ba+1 TitleScreenLogoTiles

; Sprite X, Y fixups
; These lack explanation...
  PatchB $26BF $F0 ; was EE
  PatchB $26D3 $F0 ; was EE
  PatchB $26D8 $F0 ; was ED
  PatchB $26DB $F8 ; was F5
  PatchB $26F5 $01 ; was 04
  PatchB $26F8 $09 ; was 0C
  PatchB $2705 $F6 ; was F3
  PatchB $2708 $EE ; was EB
  PatchB $270B $E6 ; was E3
  PatchB $2717 $F8 ; was FB
  PatchB $271A $F0 ; was F3
  PatchB $271D $E8 ; was EB
  PatchB $2734 $03 ; was 06
  PatchB $2737 $0B ; was 0E
  PatchB $273A $13 ; was 16
  PatchB $2746 $02 ; was FE
  PatchB $2749 $09 ; was 06
  PatchB $274C $11 ; was 0E
  PatchB $2750 $F6 ; was F3
  PatchB $2753 $EE ; was EB
  PatchB $2756 $E6 ; was E3
  PatchB $2768 $F8 ; was FB
  PatchB $276B $F0 ; was F3
  PatchB $276E $E8 ; was EB
  PatchB $2772 $F6 ; was F3
  PatchB $2775 $EE ; was EB
  PatchB $2778 $E6 ; was E3
  PatchB $2784 $F8 ; was FB
  PatchB $2787 $F0 ; was F3
  PatchB $278A $E8 ; was EB
  PatchB $27D3 $03 ; was 06
  PatchB $27D6 $0B ; was 0E
  PatchB $27D9 $13 ; was 16
  PatchB $27E5 $02 ; was FE
  PatchB $27E8 $09 ; was 06
  PatchB $27EB $11 ; was 0E
  PatchB $27EF $03 ; was 06
  PatchB $27F2 $0B ; was 0E
  PatchB $27F5 $13 ; was 16
  PatchB $2807 $02 ; was FE
  PatchB $280A $09 ; was 06
  PatchB $280D $12 ; was 0E
