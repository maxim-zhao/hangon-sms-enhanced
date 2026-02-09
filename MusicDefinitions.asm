; Macro for defining a music channel header

.macro ChannelHeader args flags, CommandHighBits, b2, dataPtr, b4, toneOffset, b6, envelope
.db flags, CommandHighBits, b2
.dw dataPtr
.db b4, toneOffset, b6, envelope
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
.macro SoundEnablePSG2PeriodicNoise
.db $E2
.endm

; Set the volume envelope for the channel
.macro SoundEnvelope args index
.db $E3, index
.endm

; PSG3 will now play noise driven by PSG2
.macro SoundEnablePSG2PeriodicNoise
.db $E4
.endm

; Do a jump, useful for looping tracks
.macro SoundJump args offset
.db E5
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

; Enable vibrato
.macro SoundVibratoOn
.db $E8
.endm

; Disable vibrato
.macro SoundVibratoOff
.db $E9
.endm

; Loop a fixed number of times.
; Pick a slot not already in use for looping, start at 0
.macro SoundLoop args slot, count, address
; EA xx yy zzzz: call zzzz every y'th time, using slot x to count
.db $ea, slot, count
.dw address
.endm

; Change track transposition. This adds on to the current transposition.
.macro SoundTranspose args semitones
.db $eb, semitones
.endm

; No macros for ec, ed as I don't know how they work...

; Definitions for the channel high three bits
.define PSG0 %10000000 ; $80
.define PSG1 %10100000 ; $a0
.define PSG2 %11000000 ; $c0
.define PSG3 %11100000 ; $e0

; Definitions for the notes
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
