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

; Change road colour from dark teal ($14) to grey ($15)
.define ROAD $15
.define LINE $3f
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
Palette1:
; Background:
.db $14, $04, $08, $0C, $3F, $3F, $03, $03
.dsb 4 LINE
.dsb 4 ROAD ; change here
; Sprites:
.db $38, $00, $00, $2C, $28, $24, $00, $0C, $3F, 
.db $2A, $34 ; change here, was $27, $30 = pink, blue; now grey, lighter blue
.db $08, $00, $03, $0F, $15

Palette2:
; Background:
.db $00, $04, $08, $0C, $15, $15, $15, $19, $3F, $19, $3F, $3F, $00, $03
.db $3e ; was $0F
.db $03
; Sprites:
.db $00, $3F
.db $3e, $3a ; was $29, $25
.db $15, $14, $10, $00
.db $3e ; was $0F
.db $27, $30, $08, $00, $03, $3F, $00

Palette3:
; Background:
.db $30 ; was $38
.db $00, $2A
.db $2c ; was $0C
.db $08, $04, $3F, $2A
.db $35 ; was $38
.db $00, $2A, $1C, $18, $14, $3F, $2A
; Sprites:
.db $0b ; was $38
.db $00, $2A
.db $1b ; was $0B
.db $0A, $06
.db $1f, $1b, $00 ; was $3F, $2A, $10
.db $00, $2A, $15
.db $2c ; was $26
.db $00, $10
.db $00 ; was $10

ExtraPalettes: ; changing backgrounds, 28 bytes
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
.ends

  PatchW $746+1 BackgroundTiles

.section "SpriteTiles1" free
SpriteTiles1: .incbin "SpriteTiles1.pscompr"
.ends

  PatchW $70c+1 SpriteTiles1

.section "SpriteTiles2" free
SpriteTiles2: .incbin "SpriteTiles2.pscompr"
.ends

  PatchW $718+1 SpriteTiles2

.section "TitleScreenLogoTiles" free
TitleScreenLogoTiles: .incbin "TitleScreenLogoTiles.pscompr"
.ends

  PatchW $3ba+1 TitleScreenLogoTiles
