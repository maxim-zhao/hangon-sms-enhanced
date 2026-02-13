; Remove original data...
.unbackground $48f1 $4976

; Patch it in
  PatchW $43f1 Congratulations

; Adjust the length of time the game waits
  PatchW $3f9c 60*5 ; 5s

; Add new data...
.section "Congratulations header" free
Congratulations:
.db 3 ; channels
  ChannelHeader $80, PSG0, $01, CongratulationsCh0, -12, $00, 3, 12
  ChannelHeader $80, PSG1, $01, CongratulationsCh1, -12, $00, 3, 11
  ChannelHeader $80, PSG2, $01, CongratulationsCh2, -12, $00, 3, 12

CongratulationsCh0:
-:
.db 🎵F♯5, 14, 7, 7, 7, 7, 🎵E5, 14, 7, 🎵A4, 🎵C♯5, 🎵E5
  SoundLoop(0, 2, -)
.db 🎵G5, 14, 7, 🎵B4, 🎵D5, 🎵G5, 🎵A5, 14, 7, 7, 7, 7
  SoundEnvelope(8)
.db 🎵D6, 70
  SoundEndMask($01)

CongratulationsCh1:
-:
.db 🎵D5, 14, 7, 7, 7, 7, 🎵C♯5, 14, 7, 7, 7, 7
  SoundLoop(0, 2, -)
.db 🎵D5, 14, 7, 🎵B3, 🎵D4, 🎵G4, 🎵E5, 14, 7, 7, 7, 7
  SoundEnvelope(8)
.db 🎵A5, 70
  SoundEndMask($01)

CongratulationsCh2:
-:
.db 🎵A3, 14, 7, 7, 7, 7, 14, 7, 7, 7, 7
  SoundLoop(0, 2, -)
.db 🎵B3, 14, 7, 7, 7, 🎵C♯4, 14, 7, 7, 7, 7, 🎵D4, 21, 🎵A3
  SoundEnvelope(8)
.db 🎵D4, 28
  SoundEndMask($01)
.ends
