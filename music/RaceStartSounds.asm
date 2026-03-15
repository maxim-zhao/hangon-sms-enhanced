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
.db 🎵hi2, 6
  SoundEnvelope(1)
.db 🎵A5, 6
  SoundEnvelope(2)
-:
.db 🎵hi2, 12
  SoundLoop(0, 3, -)
.db 🎵hi2, 6
  SoundEnvelope(1)
.db 🎵A5, 6, 🎵rest, 36, 🎵A6, 48
  SoundEndMask($00)
.ends
.section "RaceStartSoundsCh1" free
RaceStartSoundsCh1:
-:
.db 🎵rest, 1, 🎵hi1, 11
  SoundLoop(0, 19, -)
.db 🎵rest, 37
  SoundEnvelope(1)
  SoundPitchBendOn
.db 🎵A6, -1, 1
  SoundPitchBendOff
.db 47
  SoundEndMask($00)
.ends