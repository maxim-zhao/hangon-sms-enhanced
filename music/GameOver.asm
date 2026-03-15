; Remove original data...
.unbackground $4977 $4aa7

; Patch it in
  PatchW $43f3 GameOver

; Adjust the length of time the game waits
  PatchW $3e26 0 ; Loop for as long as possible

; Add new data...
.section "GameOver header" free
GameOver:
.db 4 ; channels
  ChannelHeader $80, PSG0, $01, GameOverCh0, 0, $00, 3, 12
  ChannelHeader $80, PSG1, $01, GameOverCh1, 0, $00, 0, 9
  ChannelHeader $80, PSG2, $01, GameOverCh2, 0, $00, 0, 9
  ChannelHeader $80, PSG3, $01, GameOverCh3, 0, $00, 4, 12
.ends
.section "GameOverCh0" free
GameOverCh0:
  SoundEnvelope(3)
-:
.db 🎵C♯3, 24
  SoundLoop(0, 16, -)
-:
.db 12,
  SoundLoop(0, 32, -)
-:
.db 12, 6, 6  
  SoundLoop(0, 28, -)
  SoundEnvelope(8)
.db 96
  SoundJump(GameOverCh0)
.ends
.section "GameOverCh1" free
GameOverCh1:
-:
.db 🎵F3, 96, 🎵G3, 🎵A♯3, 🎵G♯3
  SoundLoop(0, 2, -)
  SoundEnvelope(8)
  SoundVolume(13)
  SoundCall(GameOverRiff1)
.db 108
  SoundCall(GameOverRiff1)
.db 🎵F5, 108
  SoundJump(GameOverCh1)
.ends
.section "GameOverRiff1" free
GameOverRiff1:
.db 🎵C♯4, 24, 🎵G♯4, 🎵F4, 12, 🎵G♯4, 24, 🎵D♯4, 36, 🎵A♯4, 24, 🎵G4, 12, 🎵A♯4, 24, 🎵F♯4, 36, 🎵C♯5, 24, 🎵A♯4, 12, 🎵C♯5, 24
  SoundReturn
.ends
.section "GameOverCh2" free
GameOverCh2:
--:
-:
.db 🎵rest, 1, 🎵G♯3, 11, 🎵rest, 1, 🎵G♯3, 11, 🎵rest, 3, 🎵G♯3, 9, 🎵rest, 1, 🎵G♯3, 11
  SoundLoop(0, 2, -)
-:
.db 🎵rest, 1, 🎵A♯3, 11, 🎵rest, 1, 🎵A♯3, 11, 🎵rest, 3, 🎵A♯3, 9, 🎵rest, 1, 🎵A♯3, 11
  SoundLoop(0, 2, -)
-:
.db 🎵rest, 1, 🎵C♯4, 11, 🎵rest, 1, 🎵C♯4, 11, 🎵rest, 3, 🎵C♯4, 9, 🎵rest, 1, 🎵C♯4, 11
  SoundLoop(0, 4, -)
  SoundLoop(1, 4, --)  
  SoundJump(GameOverCh2)
.ends
.section "GameOverCh3" free
GameOverCh3:
  SoundWhiteTone2
-:
.db 🎵hi3, 1, 🎵rest, 11, 🎵hi3, 1, 🎵rest, 11, 🎵A6,1, 🎵A7, 2, 🎵rest, 9, 🎵hi3, 1, 🎵rest, 11
  SoundLoop(0, 32, -)
  SoundJump(GameOverCh3)  
.ends
