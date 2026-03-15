; Remove original data...
.unbackground $4c6d $4c98

; Patch it in
  PatchW $43f7 Explosion
; We also change it to load all the channels
  PatchW $4417 $4426

; Add new data...
.section "Explosion header" free
Explosion:
.db 4 ; channels
; Starts with pitch bend on
  ChannelHeader $82, PSG0, $01, ExplosionSilentChannel, +0, $00, 0, 0 ; Muted channel from $82
  ChannelHeader $A0, PSG1, $01, ExplosionCh1, +0, $00, 3, 12
  ChannelHeader $82, PSG2, $01, ExplosionSilentChannel, +0, $00, 0, 0 ; Muted channel from $82
  ChannelHeader $A0, PSG3, $01, ExplosionCh3, +0, $00, 0, 15
.ends
.section "ExplosionCh1" free
ExplosionCh1:
.db 🎵A♯2, -4, 4
.db 🎵A2, +16, 31
  SoundPitchBendOff
.db 🎵A3, 50
  SoundEndMask($01)
.ends
.section "ExplosionCh3" free
ExplosionCh3:
  SoundWhiteTone2
.db 🎵A7, -5, 4
.db 🎵F♯5, +3, 31
  SoundEnvelope(1)
  SoundPitchBendOff
.db 🎵A♯6, 50
  SoundEndMask($01)
.ends
.section "ExplosionSilentChannel" free
ExplosionSilentChannel:
-:
.db 🎵rest, 4+31+50 ; A silent note as long as the rest
  SoundJump(-)
.ends
