; Remove original data...
.unbackground $4891 $48da

; Patch it in
  PatchW $43ed RaceStartSounds

; Add new data...
.section "Race start sounds header" free
RaceStartSounds:
.db 2 ; channels
  ChannelHeader $80, PSG0, $01, RaceStartSoundsCh0, +0, $00, 2, 15
  ChannelHeader $80, PSG1, $01, RaceStartSoundsCh1, +0, $00, 2, 14
.ends
.section "RaceStartSoundsCh0" free
RaceStartSoundsCh0:
-:
.db 🎵hi2, 12
  SoundLoop(0, 14, -)
  SoundEnvelope(1)
.db 🎵A4, 15, 🎵rest, 45, 🎵A4, 15 🎵rest, 45, 🎵A5, 30, 🎵rest
  SoundEndMask($00)
.ends
.section "RaceStartSoundsCh1" free
RaceStartSoundsCh1:
-:
.db 🎵rest, 1, 🎵hi1, 11
  SoundLoop(0, 14, -)
.db 🎵rest, 1
  SoundEnvelope(1)
  -:
  SoundPitchBendOn
.db 🎵A4, -1, 1
  SoundPitchBendOff
.db 14, 🎵rest 45
  SoundLoop(0, 2, -)
  SoundPitchBendOn
.db 🎵A5, -1, 1
  SoundPitchBendOff
.db 30, 🎵rest
  SoundEndMask($00)
.ends