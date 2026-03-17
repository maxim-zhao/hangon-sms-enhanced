; Remove original title screen data...
.unbackground $4cb8 $4cf3

; Patch it in
  PatchW $43ff TitleScreenMusic

; Add new data...
.section "Title screen music header" free
TitleScreenMusic:
.db 3 ; channels                     transpose -vv      env vol
  ChannelHeader $80, PSG0, $01, TitleScreenCh0, 0, $00, 1, 12
  ChannelHeader $80, PSG1, $01, TitleScreenCh1, 0, $00, 1, 12
  ChannelHeader $80, PSG3, $01, TitleScreenCh3, 0, $00, 1, 14
.ends
.section "TitleScreenCh0" free
TitleScreenCh0:
.db 🎵B3, 127, 🎵rest, 5, 🎵C4, 127, 🎵rest, 5, 🎵D4, 127, 🎵rest, 5, 🎵C4, 127, 🎵rest, 5
  SoundJump (TitleScreenCh0)
  SoundEndMask($01)
.ends
.section "TitleScreenCh1" free
TitleScreenCh1:
-:
.db 🎵E3, 127, 🎵rest, 5
  SoundLoop(0, 4, -)
  SoundJump (TitleScreenCh1)
  SoundEndMask($01)
.ends
.section "TitleScreenCh3" free
TitleScreenCh3:
-:
  SoundPeriodicTone2
.db 🎵E5, 18
  SoundWhiteTone2
  SoundVolume(12)
.db 🎵hi3, 1
  SoundPeriodicTone2
  SoundEnvelope(0)
.db 🎵E5, 5
  SoundWhiteTone2
  SoundEnvelope(3)
.db 🎵A6,1 🎵A7, 2
  SoundEnvelope(1)
  SoundPeriodicTone2
.db  🎵B5, 21, 🎵D6, 18
  SoundLoop(0, 8, -)
  SoundJump (TitleScreenCh3)
  SoundEndMask($01)
.ends
