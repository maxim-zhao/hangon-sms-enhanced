; Remove original data...
.unbackground $4891 $48da

; Patch it in
  PatchW $43ed RaceStartSounds

; Add new data...
.section "Race start sounds header" free
RaceStartSounds:
.db 3 ; channels
  ChannelHeader $80, PSG0, $01, RaceStartSoundsCh0, +0, $00, 2, 15
  ChannelHeader $80, PSG1, $01, RaceStartSoundsCh1, +0, $00, 1, 14
  ChannelHeader $80, PSG2, $01, RaceStartSoundsCh2, +0, $00, 2, 10
.ends
.section "RaceStartSoundsCh0" free
RaceStartSoundsCh0:
-:
.db 🎵hi2, 12
  SoundLoop(0, 14, -)
  SoundEnvelope(1)
.db 🎵A4, 12,
  SoundEnvelope(2)
-:
.db 🎵hi2, 12
  SoundLoop(0, 4, -)
  SoundEnvelope(1)
.db 🎵A4, 12 🎵rest, 48, 🎵A5, 36, 🎵rest, 24
  SoundEndMask($00)
.ends
.section "RaceStartSoundsCh1" free
RaceStartSoundsCh1:
.db 🎵rest, 127, 42
-:
  SoundPitchBendOn
.db 🎵A4, -1, 1
  SoundPitchBendOff
.db 11, 🎵rest 48
  SoundLoop(0, 2, -)
  SoundPitchBendOn
.db 🎵A5, -1, 1
  SoundPitchBendOff
.db 36, 🎵rest, 24
  SoundEndMask($00)
.ends
.section "RaceStartSoundsCh2" free
RaceStartSoundsCh2
-:
.db 🎵rest, 1, 🎵hi1, 11
  SoundLoop(0, 19, -)
.db 🎵rest, 85
  SoundEndMask($00)
 .ends