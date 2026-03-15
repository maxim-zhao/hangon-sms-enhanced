; Remove original data...
.unbackground $48f1 $4976

; Patch it in
  PatchW $43f1 Congratulations

; Adjust the length of time the game waits
  PatchW $3f9c 60*13.6 ; Song is 12.6 seconds long

; Add new data...
.section "Congratulations header" free
Congratulations:
.db 3 ; channels
  ChannelHeader $80, PSG0, $01, CongratulationsCh0, 0, $00, 3, 12
  ChannelHeader $80, PSG1, $01, CongratulationsCh1, 0, $00, 3, 12
  ChannelHeader $80, PSG3, $01, CongratulationsCh3, 0, $00, 3, 13
.ends
.section "CongratulationsCh0" free
CongratulationsCh0:
  SoundCall(congrats_pattern_ch0)
.db 🎵G♯4, 7,🎵F♯4, 🎵G♯4, 🎵D5, 14, 🎵B4, 7,  🎵A4, 🎵G♯4, 🎵A4, 🎵E5, 14, 🎵C♯5, 7
  SoundCall(congrats_pattern_ch0)
.db 🎵G♯4, 7,🎵F♯4, 🎵G♯4, 🎵D5, 🎵B4, 🎵G♯4, 🎵A4, 🎵G♯4, 🎵A4, 🎵E5, 🎵C♯5, 🎵A4
  SoundCall(congrats_pattern_ch0)
.db 🎵G♯4, 21, 🎵D5, 7, 🎵B4, 🎵G♯4, 🎵A4, 42
.db 🎵G♯4, 7, 🎵F♯4, 🎵G♯4, 🎵B4, 21, 🎵A4, 7, 🎵G♯4, 🎵A4, 🎵C♯5, 21
.db 🎵G♯4, 7, 🎵G4, 🎵G♯4, 🎵D5, 21, 🎵A4, 7, 🎵G♯4, 🎵A4, 🎵E5, 21
.db 🎵C♯5, 14, 7, 🎵E5, 14, 🎵C♯5, 7, 🎵F♯5, 21, 🎵D5
.db 🎵G♯4, 42, 🎵A4
  SoundEndMask($01)
.ends
.section "congrats_pattern_ch0" free
congrats_pattern_ch0:
.db 🎵A3, 14, 7, 🎵C♯4, 14, 🎵D4, 7, 🎵E4, 21, 🎵A4, 21
  SoundReturn
.ends
.section "CongratulationsCh1" free
CongratulationsCh1:
.db 🎵A3, 14, 7, 14, 7, 🎵C♯4, 21, 🎵E4
.db 🎵E4, 7, 🎵D4, 🎵E4, 🎵B4, 14, 🎵G♯4, 7, 🎵E4, 🎵E4, 🎵E4, 🎵C♯4, 14, 7
.db 🎵A3, 14, 7, 14, 7, 🎵C♯4, 21, 🎵E4
.db 🎵E4, 7, 🎵D4, 🎵E4, 🎵E4, 🎵E4, 🎵E4, 🎵E4, 🎵E4, 🎵E4, 🎵E4, 🎵E4, 🎵E4
.db 🎵A3, 14, 7, 14, 7, 🎵C♯4, 21, 🎵E4
.db 🎵E4, 14, 7, 🎵B3, 🎵B3, 🎵G♯3, 🎵E3, 42
.db 🎵E4, 7, 🎵D4, 🎵E4, 🎵G♯4, 21, 🎵E4, 7, 🎵E4, 🎵E4, 🎵A4, 21
.db 🎵E4, 7, 🎵D4, 🎵E4, 🎵B3, 21, 🎵A3, 7, 🎵E4, 🎵E4, 🎵E4, 21
.db 🎵A4, 14, 7, 🎵A4, 14, 7, 🎵F♯4, 21, 21
.db 🎵E4, 42, 🎵C♯4
  SoundEndMask($01)

  SoundReturn
.ends
.section "CongratulationsCh3" free
CongratulationsCh3:
  SoundPeriodicTone2
.db 🎵A6, 21, 🎵E6, 🎵C♯6, 🎵A5, 14 , 🎵A♯5, 7
.db 🎵B5, 21, 🎵E5, 🎵C♯6, 🎵A5
.db 🎵A6, 21, 🎵E6, 🎵C♯6, 🎵A5, 14 , 🎵A♯5, 7
.db 🎵B5, 21, 🎵E5, 🎵G♯5, 🎵A5
.db 🎵A6, 21, 🎵E6, 🎵C♯6, 🎵A5, 14 , 🎵A♯5, 7
.db 🎵B5, 21, 🎵G♯5, 🎵A5, 7, 🎵G♯5, 🎵A5, 🎵B5, 🎵C♯6, 🎵D6
-:
.db 🎵E6, 14, 🎵B5, 7, 🎵G♯5, 14, 🎵E5, 7, 🎵E6, 14, 🎵C♯6, 7, 🎵A5, 14, 🎵E5, 7
  SoundLoop(0, 2, -)
.db 🎵A6, 21, 🎵C♯6, 🎵D6, 🎵F♯6
.db 🎵E6, 42, 🎵A5
  SoundEndMask($01)
.ends
