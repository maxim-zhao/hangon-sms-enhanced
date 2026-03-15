; Remove original data...
.unbackground $4aa8 $4c6c

; Patch it in
  PatchW $43f5 Forklift

; Add new data...
.section "Easter egg music" free
Forklift:
.db 4 ; channels
  ChannelHeader $80, PSG0, $01, ForkliftCh0, 0, $00, 5, 12
  ChannelHeader $80, PSG1, $01, ForkliftCh1, 0, $00, 5, 12
  ChannelHeader $80, PSG2, $01, ForkliftCh2, 0, $00, 5, 15
  ChannelHeader $80, PSG3, $01, ForkliftCh3, 0, $00, 5, 13
.ends
.section "ForkliftCh0" free
ForkliftCh0:
  SoundCall(riff1ch0)
  SoundCall(riff1ch0)
MainLoopCh0:
  SoundCall(riff1ch0)
  SoundCall(riff1ch0)
  SoundCall(riff2ch0)
  SoundCall(riff2ch0)
  SoundJump (MainLoopCh0)
.ends
.section "riff1ch0part" free
riff1ch0part:
.db 🎵E3, 12, 12, 🎵B3, 36, 🎵E3, 12, 12
  SoundReturn
.ends
.section "riff1ch0" free
riff1ch0:
  SoundCall(riff1ch0part)
.db 🎵A3, 48, 🎵E3, 12 🎵E3, 🎵G3, 🎵E3, 24
  SoundCall(riff1ch0part)
.db 🎵D3, 48, 🎵E3, 60
  SoundReturn
.ends
.section "riff2ch0" free
riff2ch0:
.db 🎵A3, 12, 12, 🎵E4, 24, 🎵D4, 🎵B3, 12
  SoundVolume(10)
.db 🎵G4
  SoundVolume(12)
.db 🎵A♯3, 24, 🎵A3, 12
  SoundVolume(10)
.db 🎵G4
  SoundVolume(12)
.db 🎵A3, 🎵A♯3, 🎵B3, 🎵A3
.db 🎵A3, 🎵A3, 🎵E4, 24, 🎵D4, 🎵B3, 12, 🎵G3, 48, 🎵A3, 60
  SoundReturn
.ends
.section "ForkliftCh1" free
ForkliftCh1:
  SoundCall (Riff1Ch1)
  SoundCall (Riff1Ch1)
MainLoopCh1:
  SoundCall (Riff1Ch1)
  SoundCall (Riff1Ch1)
  SoundCall (Riff2Ch1)
  SoundCall (Riff2Ch1)
  SoundJump (MainLoopCh1)
.ends
.section "Riff1Ch1" free
Riff1Ch1:
.db 🎵rest, 24, 🎵E4, 36, 🎵rest, 12, 🎵B3, 🎵D4, 60, 🎵B3, 12, 🎵D4, 🎵B3, 24
.db 🎵rest, 24, 🎵E4, 36, 🎵rest, 12, 🎵B3, 🎵G3, 48, 🎵A3, 60
  SoundReturn
.ends
.section "Riff2Ch1part" free
Riff2Ch1part:
.db 🎵rest, 24, 🎵A4, 12 🎵A3, 6, 🎵rest, 🎵G4, 12, 🎵A3, 6, 🎵rest, 🎵E4, 12
  SoundReturn
.ends
.section "Riff2Ch1" free
Riff2Ch1:
  SoundCall(Riff2Ch1part)
.db 🎵A3, 6, 🎵rest, 🎵D♯4, 12, 🎵A3, 6, 🎵rest, 🎵D4, 12, 🎵A3, 6, 🎵rest, 🎵D4, 12, 🎵D♯4, 🎵E4, 24
  SoundCall(Riff2Ch1part)
.db 🎵C4, 48, 🎵D4, 60
  SoundReturn
.ends
.section "ForkliftCh2" free
ForkliftCh2:
.db 🎵A2, 1, 🎵rest, 83, 96, 96, 🎵A2, 1, 🎵rest, 47, 🎵A2, 1, 🎵rest, 59
  SoundCall(Sequence0Ch2)
.db 60, 84, 🎵A2, 1, 🎵rest, 11
  SoundCall(Sequence0Ch2)
.db 24, 🎵A2, 1, 🎵rest, 70, 🎵A2, 1, 🎵rest, 42
  SoundCall(TomFill)
MainLoopCh2:
  SoundCall(Sequence1Ch2)
  SoundCall(Sequence2Ch2)
.db 🎵rest, 24, 🎵A2, 1, 🎵rest, 59
  SoundCall(Sequence1Ch2)
  SoundCall(Sequence2Ch2)
  SoundCall(TomFill)
.db 🎵rest, 6
.db 🎵A2, 1, 🎵rest, 59
  SoundJump(MainLoopCh2)
.ends
.section "Sequence0Ch2" free
Sequence0Ch2:
.db 🎵A2, 1, 🎵rest, 11, 🎵A2, 1, 🎵rest, 23
  SoundReturn
.ends
.section "Sequence1Ch2" free
Sequence1Ch2:
-:
  SoundCall(Sequence0Ch2)
.db 12
  SoundLoop(0, 5, -)
  SoundReturn
.ends
.section "Sequence2Ch2" free
Sequence2Ch2:
  SoundCall(Sequence0Ch2)
.db 🎵A2, 1, 🎵rest, 23
  SoundReturn
.ends
.section "TomFill" free
TomFill:
  SoundEnvelope(4)
  SoundVolume(12)
  SoundPitchBendOn
.db 🎵A3, -40, 6
.db 🎵F3, -40, 6
.db 🎵F3, -40, 6
  SoundPitchBendOff
  SoundVolume(15)
  SoundReturn
.ends
.section "ForkliftCh3" free
ForkliftCh3:
  SoundPeriodicTone2
.db 🎵rest, 1, 🎵E5, 11, 12
  SoundWhiteTone2
  SoundEnvelope(2)
.db 🎵hi3, 24, 🎵rest
  SoundCall(Sequence1Ch3)
  SoundEnvelope(2)
.db 🎵hi3, 24, 🎵rest, 🎵hi3, 12, 🎵rest, 1
  SoundPeriodicTone2
  SoundEnvelope(5)
.db 🎵G5, 35
  SoundWhiteTone2
  SoundEnvelope(2)
.db 🎵hi3, 12, 🎵rest, 1
  SoundPeriodicTone2
  SoundEnvelope(5)
.db 🎵A5, 35
  SoundWhiteTone2
  SoundEnvelope(2)
.db 🎵hi3, 12
  SoundEnvelope(4)
.db 🎵A6, 1, 🎵A7, 5, 🎵A6, 1, 🎵A7, 5
  SoundPeriodicTone2
  SoundEnvelope(5)
.db 🎵rest, 1, 🎵E5, 11, 🎵rest, 1, 🎵E5, 11
  SoundCall(SnareForklift)
.db 🎵rest, 36 
  SoundEnvelope(2)
  SoundCall(Sequence1Ch3)
  SoundCall(SnareForklift)
.db 🎵rest, 36, 🎵A6, 1, 🎵A7, 11
  SoundPeriodicTone2
  SoundEnvelope(5)
.db 🎵G5, 12
-:
  SoundCall(SnareForklift)
  SoundCall(SnareForklift)
.db 🎵A6, 1, 🎵A7, 10, 🎵rest, 1
  SoundCall(SnareForklift)
-:  
.db 🎵A6, 1, 🎵A7, 5,
  SoundLoop(0, 5, -)
.db 🎵rest, 18
MainLoopCh3:
; pattern 08
  SoundCall(Sequence2Ch3)
-:
  SoundCall(Sequence3Ch3)
  SoundLoop(0, 5, -)
  SoundEnvelope(5)
.db 🎵rest, 1, 🎵hi3, 23
  SoundPeriodicTone2
.db 🎵G5, 12
  SoundCall(SnareForklift)
  SoundEnvelope(5)
.db 🎵rest, 1, 🎵hi3, 23
  SoundPeriodicTone2
.db 🎵A5, 12
  SoundCall(SnareForklift)
.db 🎵A6, 1, 🎵A7, 11
; pattern 0C
  SoundCall(Sequence2Ch3)
-:
  SoundCall(Sequence3Ch3)
  SoundLoop(0, 4, -)
  SoundPeriodicTone2
  SoundEnvelope(5)
.db 🎵E5, 12, 🎵rest, 1
  SoundWhiteTone2
.db 🎵hi3
  SoundPeriodicTone2
.db 🎵E5, 10, 🎵rest, 1
  SoundWhiteTone2
.db 🎵hi3
  SoundPeriodicTone2
.db 🎵E5, 10
  SoundCall(SnareForklift)
  SoundEnvelope(5)
.db 🎵rest, 1, 🎵hi3, 23, 🎵rest, 25
-:
  SoundWhiteTone2
.db 🎵hi3, 1
  SoundPeriodicTone2
.db 🎵A5, 10  
  SoundLoop(0, 2, -)
.db 🎵rest, 1
-:
  SoundCall(SnareForklift)
  SoundLoop(0, 2, -)
  SoundPeriodicTone2
  SoundEnvelope(5)
.db 🎵A5, 12
; pattern 10
  SoundCall(Sequence4Ch3)
.db 🎵C6, 12
  SoundCall(SnareForklift)
  SoundEnvelope(5)
.db 🎵rest, 1, 🎵hi3, 23 
  SoundPeriodicTone2
  SoundCall(Sequence5Ch3)
  SoundCall(Sequence4Ch3)
.db 🎵rest, 25, 🎵D6, 11
  SoundCall(Sequence5Ch3)
  SoundPeriodicTone2
  SoundEnvelope(5)
.db 🎵D6, 12
  SoundWhiteTone2
  SoundJump(MainLoopCh3)
.ends
.section "SnareForklift" free
SnareForklift:
  SoundWhiteTone2
  SoundEnvelope(4)
.db 🎵A6, 1, 🎵A7, 11
  SoundReturn
.ends
.section "Sequence1Ch3" free
Sequence1Ch3:
.db 🎵hi3, 24, 🎵rest, 🎵hi3, 🎵rest, 🎵hi3, 12
  SoundPeriodicTone2
  SoundEnvelope (5)
.db 🎵rest, 1, 🎵D6, 11, 🎵rest, 1, 🎵E5, 11, 🎵rest, 1 🎵E5, 11,
  SoundWhiteTone2
  SoundReturn
.ends
.section "Sequence2Ch3" free
Sequence2Ch3:
  SoundEnvelope(5)
.db 🎵rest, 1, 🎵hi3, 11
  SoundPeriodicTone2
.db 🎵rest, 1, 🎵E5, 11
  SoundCall(SnareForklift)
  SoundReturn
.ends
.section "Sequence3Ch3" free  
Sequence3Ch3:
  SoundPeriodicTone2
  SoundEnvelope(5)
.db 🎵E5, 12, 🎵rest, 1
  SoundWhiteTone2
.db 🎵hi3
  SoundPeriodicTone2
.db 🎵E5, 10, 🎵rest, 1, 🎵E5, 11
  SoundCall(SnareForklift)
  SoundReturn
.ends
.section "Sequence4Ch3" free
Sequence4Ch3:
  SoundWhiteTone2
.db 🎵rest, 1, 🎵hi3, 11
  SoundPeriodicTone2
.db 🎵rest, 1, 🎵A5, 11
-:
  SoundCall(SnareForklift)
  SoundPeriodicTone2
  SoundEnvelope(5)
.db 🎵A5, 12, 🎵rest, 1, 🎵A5, 11, 🎵rest, 1, 🎵A5, 11,
  SoundLoop(0, 5, -)
  SoundCall(SnareForklift) 
  SoundEnvelope(5)
.db 🎵rest, 1, 🎵hi3, 23 
  SoundPeriodicTone2
  SoundReturn
.ends
.section "Sequence5Ch3" free
Sequence5Ch3:
.db 🎵D6, 12
  SoundCall(SnareForklift)
.db 🎵A6, 1, 🎵A7, 11
  SoundReturn
.ends
