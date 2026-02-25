; Remove original data...
.unbackground $4c6d $4c98

; Patch it in
  PatchW $43f7 Explosion
; We also change it to load all the channels
  PatchW $4417 $4426

; Add new data...
.section "Explosion header" free
Explosion:
.db 2 ; channels
; Starts with pitch bend on
  ChannelHeader $A0, PSG1, $01, ExplosionCh1, +0, $00, 3, 12
  ChannelHeader $A0, PSG3, $01, ExplosionCh3, +0, $00, 0, 15

ExplosionCh1:
.db 🎵A♯2, -4, 4
.db 🎵A2, +16, 31
  SoundPitchBendOff
.db 🎵A3, 50
  SoundEndMask($01)

ExplosionCh3:
  SoundWhiteTone2
.db 🎵A7, -5, 4
.db 🎵F♯5, +3, 31
  SoundEnvelope(1)
  SoundPitchBendOff
.db 🎵A♯6, 50
  SoundEndMask($01)

.ends
