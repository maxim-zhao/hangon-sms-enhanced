; Remove original title screen data...
.unbackground $4cb8 $4cf3

; Add new data...
.section "Title screen music header" free
TitleScreenMusic:
.db 3 ; channels                     transpose -vv      env dur
  ChannelHeader $80, PSG0, $01, TitleScreenCh0, -9, $00, 3, 12
  ChannelHeader $80, PSG1, $01, TitleScreenCh1, -9, $00, 3, 11
  ChannelHeader $80, PSG2, $01, TitleScreenCh2, +3, $00, 5, 12
.ends

; Patch it in
  PatchW $43ff TitleScreenMusic

; And now the channel data...
.section "Title screen music channel 0" free
TitleScreenCh0:
.db 🎵C6, 8, 🎵C6, 🎵B5, 🎵C6, 16, 🎵D6, 🎵C6, 🎵B5, 🎵C6, 🎵B5, 8, 🎵A5, 16
.db 🎵C6, 8, 🎵C6, 🎵B5, 🎵C6, 16, 🎵D6
  SoundEnvelope(5)
.db 🎵E6, 72
  SoundVolume(10)
  SoundEnvelope(0)
.db 40
  SoundEnvelope(5)
  SoundVolume(15)
.db 🎵C5, 8, 🎵rest, 8
  SoundEnvelope(3)
.db 🎵A4, 32
  SoundEndMask($01)
.ends

.section "Title screen music channel 1" free
TitleScreenCh1:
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
  SoundEnvelope(3)
.db 🎵A4, 32
  SoundEndMask($01)
.ends

.section "Title screen music channel 2" free
TitleScreenCh2:
--:
.db 🎵E3, 8
-:
.db 🎵F3, 8
  SoundLoop(0, 15, -)
  SoundLoop(3, 2, --)
.db 🎵F3, 8, 8, 8, 16, 🎵C4, 16, 🎵A3, 8
.db 🎵rest, 24
  SoundEndMask($01)
.ends
