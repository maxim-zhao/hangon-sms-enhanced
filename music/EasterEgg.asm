; Remove original data...
.unbackground $4aa8 $4c6c

; Patch it in
  PatchW $43f5 EasterEgg

; Add new data...
.section "EasterEgg header" free
EasterEgg:
.db 3 ; channels
  ChannelHeader $80, PSG0, $01, EasterEggCh0, -9, $00, 3, 15
  ChannelHeader $80, PSG1, $01, EasterEggCh1, -9, $00, 3, 14
  ChannelHeader $80, PSG2, $01, EasterEggCh2, +3, $00, 5, 15

EasterEggCh0:
-:
.db 🎵C6, 8, 🎵C6, 🎵B5, 🎵C6, 16, 🎵D6, 🎵C6, 🎵B5, 🎵C6, 🎵B5, 8, 🎵A5, 16
  SoundLoop(0, 3, -)
.db 🎵C6, 8, 🎵C6, 🎵B5, 🎵C6, 16, 🎵D6
  SoundEnvelope(5)
.db 🎵E6, 72
  SoundVolume(10)
  SoundEnvelope(0)
.db 40
  SoundEnvelope(5)
  SoundVolume(15)
.db 🎵C5, 8, 🎵rest, 8
.db 🎵A4, 72
  SoundVolume(10)
  SoundEnvelope(0)
.db 96
  SoundEnvelope(3)
  SoundVolume(15)
.db 🎵A4, 8, 16, 40, 8, 16, 🎵F5, 40, 16, 16, 🎵G5, 32, 8, 16, 🎵E5, 72, 🎵F5, 32, 16, 16, 🎵D5, 32, 16, 16, 🎵E5, 72, 8, 8, 24, 16, 🎵A4, 40, 16, 🎵F5, 40, 16, 16, 🎵G5, 32, 8, 16, 🎵E5, 40, 16, 16, 🎵F5, 32, 16, 16, 🎵D5, 32, 16, 16, 🎵E5, 72, 16, 24, 8, 8
  SoundJump(EasterEggCh0) ; loop

EasterEggCh1:
-:
.db 🎵E5, 8, 8, 8, 16, 16, 16, 16, 16, 8, 16
  SoundLoop(0, 2, -)
.db 🎵A5, 8, 8, 8, 16, 16, 16, 16, 16, 8, 16
.db 🎵A5, 8, 8, 8, 16, 16
  SoundEnvelope(5)
.db 🎵A5, 72
  SoundVolume(7)
  SoundEnvelope(0)
.db 40
  SoundEnvelope(5)
  SoundVolume(15)
.db 🎵A4, 16
.db 🎵A4, 72
  SoundVolume(7)
  SoundEnvelope(0)
.db 96
  SoundEnvelope(5)
  SoundVolume(13)
.db 🎵A4, 8, 🎵B4, 16, 🎵C5, 40, 8, 🎵B4, 16, 🎵A4, 40, 🎵C5, 16, 🎵D5, 🎵B4, 32, 🎵A4, 8, 🎵B4, 16, 🎵G4, 72, 🎵A4, 32, 🎵B4, 16, 🎵C5, 🎵B4, 32, 🎵A4, 16, 🎵G♯4, 🎵B4, 72, 🎵A4, 8, 🎵A4, 🎵G♯4, 24, 🎵A4, 16, 🎵C5, 40, 🎵B4, 16, 🎵A4, 40, 🎵B4, 16, 🎵C5, 🎵B4, 32, 🎵A4, 8, 🎵B4, 16, 🎵G4, 40, 🎵A4, 16, 🎵B4, 🎵A4, 32, 🎵B4, 16, 🎵C5, 🎵B4, 32, 🎵A4, 16, 🎵G♯4, 🎵B4, 64, 🎵rest, 8, 🎵A4, 16, 🎵G♯4, 24, 🎵A4, 8, 🎵B4
  SoundJump(EasterEggCh1) ; loop

EasterEggCh2:
--:
.db 🎵G3, 8
-:
.db 🎵A3, 8
  SoundLoop(0, 15, -)
  SoundLoop(3, 2, --)
--:
.db 🎵E3, 8
-:
.db 🎵F3, 8
  SoundLoop(0, 15, -)
  SoundLoop(3, 2, --)
.db 🎵F3, 8, 8, 8, 16, 🎵C4, 16, 🎵A3, 8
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
  SoundJump(EasterEggCh2) ; loop whole track

.ends
