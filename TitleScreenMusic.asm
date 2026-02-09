; Remove original title screen data...
.unbackground $4cb8 $4cf3

; Add new data...
.section "Title screen music header" free
TitleScreenMusic:
.db 3 ; channels                     transpose -vv      env vol
  ChannelHeader $80, PSG0, $01, TitleScreenCh0, 0, $00, 1, 12
  ChannelHeader $80, PSG1, $01, TitleScreenCh1, 0, $00, 1, 11
  ChannelHeader $80, PSG2, $01, TitleScreenCh2, 0, $00, 1, 12
.ends

; Patch it in
  PatchW $43ff TitleScreenMusic

; And now the channel data...
.section "Title screen music channel 0" free
TitleScreenCh0:
.db 🎵B3, 127, 🎵rest, 5, 🎵C4, 127, 🎵rest, 5, 🎵D4, 127, 🎵rest, 5, 🎵C4, 127, 🎵rest, 5
  SoundEndMask($01)
.ends

.section "Title screen music channel 1" free
TitleScreenCh1:
-:
.db 🎵E3, 127, 🎵rest, 5
  SoundLoop(0, 8, -)
  SoundEndMask($01)
.ends

.section "Title screen music channel 2" free
TitleScreenCh2:
-:
.db 🎵E3, 24, 🎵B3, 24, 🎵D4, 18
  SoundLoop(0, 8, -)
  SoundEndMask($01)
.ends
