; Remove original data...
.unbackground $4aa8 $4c6c

; Patch it in
  PatchW $43f5 Forklift

; Add new data...
.section "Easter egg music" free
Forklift:
.db 3 ; channels                 transpose -vv      env vol
  ChannelHeader $80, PSG0, $01, ForkliftCh0, 0, $00, 1, 12
  ChannelHeader $80, PSG1, $01, ForkliftCh1, 0, $00, 1, 12
  ChannelHeader $80, PSG3, $01, ForkliftCh3, 0, $00, 1, 14
.ends

.section "Easter egg ch0" free
ForkliftCh0:
.db 🎵B3, 127, 🎵rest, 5, 🎵C4, 127, 🎵rest, 5, 🎵D4, 127, 🎵rest, 5, 🎵C4, 127, 🎵rest, 5
  SoundEndMask($01)
.ends

.section "Easter egg ch2" free
ForkliftCh1:
-:
.db 🎵E3, 127, 🎵rest, 5
  SoundLoop(0, 4, -)
  SoundEndMask($01)
.ends

.section "Easter egg ch3" free
ForkliftCh3:
-:
  SoundPeriodicTone2
.db 🎵E5, 18
  SoundEnvelope(2)
  SoundWhiteTone2
  SoundVolume(12)
.db 🎵hi3, 1
  SoundPeriodicTone2
  SoundEnvelope(0)
  SoundVolume(6)
.db 🎵E5, 5
  SoundWhiteTone2
  SoundVolume(12)
  SoundEnvelope(3)
.db 🎵A6,1 🎵A7, 2
  SoundEnvelope(1)
  SoundPeriodicTone2
.db  🎵B5, 21, 🎵D6, 18
  SoundLoop(0, 8, -)
  SoundEndMask($01)

.ends
