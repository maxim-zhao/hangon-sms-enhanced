; Remove original data...
.unbackground $48db $48f0

; Patch it in
  PatchW $43ef TimeCountDown

; Add new data...
.section "TimeCountDown header" free
TimeCountDown:
.db 1 ; channels
  ChannelHeader $88, PSG0, $01, TimeCountDownCh0, +0, $00, 0, 15
.ends
.section "TimeCountDownCh0" free
TimeCountDownCh0:
.db 🎵D♯6, 2
  SoundVolume(13)
.db 🎵D♯6, 2
  SoundVolume(11)
.db 🎵D♯6, 3
  SoundEndMask($03)
.ends
