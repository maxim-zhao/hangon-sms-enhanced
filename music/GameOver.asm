; Remove original data...
.unbackground $4977 $4aa7

; Patch it in
  PatchW $43f3 GameOver

; Extend the length of time the game waits
  PatchW $3e26 2000 ; frame count

; Add new data...
.section "GameOver header" free
GameOver:
.db 3 ; channels
  ChannelHeader $80, PSG0, $01, GameOverCh0, -12, $00, 6, 12
  ChannelHeader $80, PSG1, $01, GameOverCh1, -12, $00, 6, 12
  ChannelHeader $80, PSG2, $01, GameOverCh2, +0, $00, 3, 13

GameOverCh0:
.db 🎵B5, 21, 7, 🎵A♯5, 🎵B5, 🎵A♯5, 21, 7, 🎵G♯5, 🎵A♯5, 🎵B5, 21, 🎵A♯5, 🎵G♯5, 14, 7, 🎵A♯5, 21, 35, 7, 🎵G♯5, 28, 🎵F♯5, 7, 🎵G♯5, 🎵A♯5, 21, 🎵G♯5, 🎵F♯5, 🎵A♯5, 🎵F♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵G♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵F♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵B5, 21, 🎵A♯5, 🎵F♯5, 🎵G♯5, 🎵F♯5, 28, 7, 7, 🎵G♯5, 14, 🎵A♯5, 🎵B4, 🎵G♯5, 28, 7, 7, 42, 🎵A♯5, 14, 7, 🎵D♯5, 🎵F♯5, 🎵A♯5, 🎵G♯5, 14, 🎵A♯5, 🎵B5
  SoundEnvelope(8)
.db 🎵C♯6, 28
  SoundVolume(11)
  SoundEnvelope(1)
.db 35
  SoundEndMask($01)

SharedSequence_49e7:
.db 7, 7, 7, 7, 7, 21, 14, 7
  SoundReturn

SharedSequence_4a9c:
.db 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7
  SoundReturn

GameOverCh1:
.db 🎵C♯5, 21, 7, 7, 7, 21, 7, 7, 7, 🎵C♯5, 21, 21, 14, 7, 21, 🎵C5, 35, 7, 28, 🎵G♯4, 7, 🎵F♯5, 🎵C5, 21, 🎵C5, 🎵C5, 🎵C5, 🎵D♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵F5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵D♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵F5, 21, 🎵F5, 🎵D♯5, 🎵F5, 🎵D♯5, 28, 7, 7, 14, 14, 14, 🎵F5, 28, 7, 7, 42, 🎵F♯5, 14, 7, 🎵F♯4, 🎵A♯4, 🎵C♯5, 🎵F5, 14, 🎵F♯5, 🎵G♯5
  SoundEnvelope(8)
.db 🎵A♯5, 28
  SoundVolume(11)
  SoundEnvelope(1)
.db 35
  SoundEndMask($01)

GameOverCh2:
.db 🎵F♯3, 7
  SoundCall(SharedSequence_4a9c)
.db 🎵C♯3, 7, 🎵F♯3, 🎵A♯3, 🎵F♯3, 🎵A♯3, 🎵C♯4, 🎵C♯4, 🎵F♯4, 🎵A♯4, 🎵A♯4, 🎵C♯5, 🎵F♯5, 🎵D♯3, 35, 7, 7, 7, 7, 7, 7, 7, 🎵D♯3, 7, 7, 7, 7, 7, 7, 7, 7, 7, 21, 🎵B2, 7
  SoundCall(SharedSequence_4a9c)
.db 🎵C♯5, 7
  SoundCall(SharedSequence_49e7)
.db 🎵B2, 7
  SoundCall(SharedSequence_4a9c)
.db 🎵C♯3, 7
  SoundCall(SharedSequence_4a9c)
.db 🎵B2, 28, 7, 7, 🎵B2, 14, 🎵C♯3, 🎵D♯3, 🎵C♯3, 28, 7, 7, 42, 🎵D♯3, 14, 7, 7, 🎵F♯3, 🎵A♯2, 🎵C♯3, 14, 🎵D♯3, 🎵F3
  SoundEnvelope(8)
.db 🎵F♯3, 28
  SoundVolume(11)
  SoundEnvelope(1)
.db 35
  SoundEndMask($01)
.ends
