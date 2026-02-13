; Remove original data...
.unbackground $4aa8 $4c6c

; Patch it in
  PatchW $43f5 EasterEgg

; Add new data...
.section "EasterEgg header" free
EasterEgg:
.db 4 ; channels
  ChannelHeader $80, PSG0, $01, EasterEggCh0, 0, $00, 3, 11
  ChannelHeader $80, PSG1, $01, EasterEggCh1, 0, $00, 3, 12
  ChannelHeader $80, PSG2, $01, EasterEggCh2, 0, $00, 3, 10
  ChannelHeader $80, PSG3, $01, EasterEggCh3, 0, $00, 9, 15

EasterEggCh0:
--:
  SoundCall(riff1)
  SoundCall(riff2)
  SoundCall(riff2)
  SoundLoop(1, 2, --)
  SoundCall(riff1)
  SoundCall(riff2)
.db 🎵G♯4, 10, 10, 10, 20, 20
  SoundEnvelope(8)
.db 🎵A♯4, 120
  SoundEnvelope(10)
  SoundVolume(8)
.db 🎵A♯4, 50
-:
  SoundCall(riffloop1)
  SoundLoop(0, 4, -)
  SoundVolume(12)
  SoundEnvelope(3)
.db 🎵rest, 120, 🎵C4, 10, 20, 50, 10, 20, 🎵G♯4, 50, 20, 20
; bar 31 (0F)
.db 🎵A♯4, 40, 10, 20, 🎵G4, 90
; bar 33 (10)
.db 🎵G♯4, 40, 20, 20, 🎵F4, 40, 20, 20
; bar 35 (11)
.db 🎵G4, 90, 10, 10, 30, 20
; bar 37 (12)
.db 🎵C4, 50, 20, 🎵G♯4, 50, 20, 20
; bar 39 (13)
.db 🎵A♯4, 40, 10, 20, 🎵G4, 50, 20, 20
; bar 41 (14)
.db 🎵G♯4, 40, 20, 20, 🎵F4, 40, 20, 20
; bar 43 (15)
.db 🎵G4, 90, 20, 30, 10, 10
  SoundJump(EasterEggCh0)

riff1
-:
.db 🎵G4, 10, 10, 10, 20, 20, 20, 20, 20, 10, 20
  SoundLoop(0, 2, -)
  SoundReturn
  
riff2
.db 🎵G♯4, 10, 10, 10, 20, 20, 20, 20, 20, 10, 20
  SoundReturn

EasterEggCh1:
-:
.db 🎵D♯5, 10, 10, 🎵D5, 10, 🎵D♯5, 20, 🎵F5, 20, 🎵D♯5, 20, 🎵D5, 20, 🎵D♯5, 20, 🎵D5, 10, 🎵C5 20
  SoundLoop(0, 11, -)
.db 🎵D♯5, 10, 10, 🎵D5, 10, 🎵D♯5, 20, 🎵F5, 20
  SoundEnvelope(8)
.db 🎵G5, 120
  SoundEnvelope(10)
  SoundVolume(8)
.db 🎵G5, 20
  SoundEnvelope(5)
  SoundVolume(12)
.db 🎵D♯4, 20
  SoundEnvelope(1)
.db 🎵C4, 90 
; bar 27 (0D)
-:
  SoundCall(riffloop1)
  SoundLoop(0, 6, -)
  SoundVolume(12)
  SoundEnvelope(3)
.db 🎵C4, 10, 🎵D4, 20, 🎵D♯4, 50, 🎵D♯4, 10, 🎵D4, 20, 🎵C4, 50, 🎵D♯4, 20, 🎵F4, 20
;bar 31 (0F)
.db 🎵D4, 40, 🎵C4, 10, 🎵D4, 20, 🎵A♯3, 40
  SoundEnvelope(2)
  SoundVolume(6)
.db 🎵G5, 5, 🎵A♯5, 5
-:
.db 🎵A♯4, 5, 🎵D5, 5, 🎵G5, 5, 🎵A♯5, 5
  SoundLoop(0, 2, -)
;bar 33 (10)
  SoundVolume(12)
  SoundEnvelope(3)
.db 🎵C4, 40, 🎵D4, 20, 🎵D♯4, 20, 🎵D4, 40, 🎵C4, 20, 🎵B3, 20
; bar 35 (11)
.db 🎵D4, 40
  SoundCall(riffloop2)
.db 🎵C4, 10, 10, 🎵B3, 30, 🎵C4, 20
; bar 37 (12)
.db 🎵D♯4, 50, 🎵D4, 20, 🎵C4, 50, 🎵D♯4, 20, 🎵F4, 20
; bar 39 (13)
.db 🎵D4, 40, 🎵C4, 10, 🎵D4, 20, 🎵A♯3, 50, 🎵C4, 20, 🎵D4, 20
; bar 41 (14)
.db 🎵C4, 40, 🎵D4, 20, 🎵D♯4, 20,  🎵D4, 40, 🎵C4, 20, 🎵B3, 20
; bar 42 (15)
.db 🎵D4, 40
  SoundCall(riffloop2)
.db 🎵C4, 20, 🎵B3, 30, 🎵C4, 10, 🎵D4, 10
 SoundJump(EasterEggCh1)

riffloop2
  SoundEnvelope(2)
  SoundVolume(6)
.db 🎵B4, 5, 🎵D5, 5
-:
.db 🎵G5, 5, 🎵B5, 5, 🎵B4, 5, 🎵D5, 5
  SoundLoop(0, 2, -)
  SoundVolume(12)
  SoundEnvelope(3)
  SoundReturn

EasterEggCh2:
-:
.db 🎵C4, 10, 10, 10, 20, 20, 20, 20, 20, 10, 20
  SoundLoop(0, 3, -)
.db 🎵C4, 10, 10, 10, 20, 20, 20
  SoundEnvelope(4)
  SoundVolume(12)
  SoundPitchBendOn
.db 🎵F♯4, -40, 20
.db 🎵E4, -40, 20
-:
.db 🎵C4, -40, 10
  SoundLoop(0, 3, -)
  SoundPitchBendOff
.db 🎵rest, 80, 80, 40
-:
  SoundCall(riffloop1)
  SoundLoop(0, 4, -)
.db 🎵rest, 80, 80, 80
-:
.db 🎵C5, 5, 🎵D♯5, 5, 🎵G♯5, 5, 🎵C6, 5
  SoundLoop(0, 2, -)
.db 🎵C5, 5, 🎵D♯5, 5
  SoundEnvelope(4)
  SoundVolume(12)
  SoundPitchBendOn
.db 🎵F♯4, -40, 5
  SoundPitchBendOff
  SoundEnvelope(2)
  SoundVolume (6)
.db 🎵C6, 5, 🎵C5, 5, 🎵D♯5, 5
  SoundEnvelope(4)
  SoundVolume(12)
  SoundPitchBendOn
.db 🎵E4, -40, 5
  SoundPitchBendOff
  SoundEnvelope(2)
  SoundVolume (6)
.db 🎵C6, 5, 🎵rest, 40 
-:
.db 🎵rest, 80  
  SoundLoop(0, 28, -)
  SoundJump(EasterEggCh2)

riffloop1
  SoundEnvelope(2)
  SoundVolume(6)  
.db 🎵C5, 5, 🎵D♯5, 5, 🎵G5, 5, 🎵C6, 5
  SoundReturn

EasterEggCh3:  
; bar 9 (04)
-:
.db 🎵rest, 80, 80
  SoundLoop(0, 4, -)
  SoundPeriodicTone2
.db 🎵C6, 120
  SoundEnvelope(10)
  SoundVolume(6)
.db 🎵C6, 40
-:
  SoundCall(snare)
  SoundLoop(0, 4, -)
.db 🎵rest, 80
  SoundCall(longbass)
.db 🎵C6, 10, 🎵A♯5, 30
; bar 13 (06)
.db 🎵G♯5, 120
  SoundEnvelope(10)
  SoundVolume(6)
  .db 🎵G♯5, 40
-:
  SoundCall(snare)
  SoundLoop(0, 4, -)
.db 🎵rest, 80  
  SoundCall(longbass)
.db 🎵G♯5, 10,  🎵A♯5, 30
; bar 17 (08)
--:
  SoundCall(hihat_bass)
.db 🎵A♯5, 9
  SoundCall(hihat_bass)
.db 🎵C6, 9
-:
  SoundCall(snare)
  SoundCall(hihat_bass)
.db 🎵C6, 9
  SoundCall(hihat_bass)
.db 🎵C6, 9
  SoundCall(hihat_bass)
.db 🎵C6, 9
  SoundLoop(1, 3, -)
  SoundCall(snare)
  SoundCall(hihat_bass)
.db 🎵C6, 9
  SoundLoop(0, 2, --)
; bar 21 (0A)
  SoundCall(hihat_bass)
.db 🎵G5, 9
  SoundCall(hihat_bass)
.db 🎵G♯5, 9
  SoundCall(snare)
  SoundCall(hihat_bass)
.db 🎵G♯5, 9
--:
SoundCall(bassline_gg5)
  SoundLoop(1, 3, --)
; bar 23 (0B)
  SoundCall(hihat_bass)
.db 🎵G5, 9
  SoundCall(hihat_bass)
.db 🎵G♯5, 9
  SoundCall(snare)
  SoundCall(hihat_bass)
.db 🎵G♯5, 9
  SoundCall(bassline_gg5)
  SoundCall(hihat_bass)
.db 🎵G♯5, 9
  SoundCall(hihat_bass)
.db 🎵G♯5, 9
-:
  SoundCall(snare)
  SoundCall(bass)
.db 🎵G♯5, 10  
  SoundLoop(0, 5, -)
  SoundCall(snare)
  SoundCall(bass)
.db 🎵D♯6, 10
  SoundCall(snare)
  SoundCall(bass)
.db 🎵C6, 10
--:
  SoundCall(bassline_c6)
  SoundLoop(1, 5, --)
  SoundCall(hihat_bass)
.db 🎵G5, 9
  SoundCall(snarefill)
; bar 29 (0E)  
  SoundCall(noise_loop)
  SoundCall(snarefill)
; bar 37 (0B)
  SoundCall(noise_loop)
  SoundCall(hihat_bass)
.db 🎵A♯5, 9
  SoundCall(snare)
  SoundCall(hihat_bass)
.db 🎵C6, 9
  SoundJump(EasterEggCh3)

; instrument and sequence macros  
snare
  SoundWhiteTone2
  SoundVolume(14)
  SoundEnvelope(4)
 .db 🎵A6,1, 🎵A7, 9
  SoundReturn

hihat_bass
  SoundWhiteTone2
  SoundVolume(12)
  SoundEnvelope(5)
.db 🎵hi3, 1
  SoundPeriodicTone2
  SoundVolume (13)
  SoundEnvelope(5)
  SoundReturn
  
bass
  SoundPeriodicTone2
  SoundVolume(13)
  SoundEnvelope(5)
  SoundReturn

longbass
  SoundPeriodicTone2
  SoundVolume(15)
  SoundEnvelope(9)
  SoundReturn

snarefill
  SoundWhiteTone2
  SoundVolume(12)
  SoundEnvelope(4)
.db 🎵A6,1 🎵A7, 4, 🎵A6,1 🎵A7, 4
  SoundVolume(13)
.db 🎵A6,1 🎵A7, 4, 🎵A6,1 🎵A7, 4
  SoundVolume(14)
.db 🎵A6,1 🎵A7, 4, 🎵A6,1 🎵A7, 4
  SoundReturn

bassline_c6
-:
SoundCall(hihat_bass)
.db 🎵C6, 9  
  SoundLoop(0, 2, -)
  SoundCall(snare)
SoundCall(hihat_bass)
.db 🎵C6, 9
  SoundReturn

bassline_gg5
-:
  SoundCall(hihat_bass)
.db 🎵G♯5, 9
  SoundLoop(0, 2, -)
  SoundCall(snare)
  SoundCall(hihat_bass)
.db 🎵G♯5, 9
  SoundReturn

bassline_f5
-:
  SoundCall(hihat_bass)
.db 🎵F5, 9
  SoundLoop(0, 2, -)
  SoundCall(snare)
  SoundCall(hihat_bass)
.db 🎵F5, 9
-:
  SoundCall(hihat_bass)
.db 🎵F5, 9
  SoundLoop(0, 2, -)
  SoundCall(snare)
  SoundWhiteTone2
  SoundVolume(12)
  SoundEnvelope(2)
.db 🎵hi3, 10
  SoundReturn
  
bassline_gg5_2
  SoundCall(snare)
  SoundCall(hihat_bass)
.db 🎵G♯5, 9
  SoundCall(hihat_bass)
  SoundVolume(7)
.db 🎵G♯5, 9
  SoundCall(hihat_bass)
.db 🎵G♯5, 9
  SoundCall(snare)
-:
  SoundCall(hihat_bass) 
.db 🎵G♯5, 9
  SoundLoop(0, 3, -)
  SoundReturn
  
bassline_aa5
SoundCall(snare)
  SoundCall(hihat_bass)
.db 🎵A♯5, 9
  SoundCall(hihat_bass)
  SoundVolume(7)
.db 🎵A♯5, 9
  SoundCall(hihat_bass)
.db 🎵A♯5, 9
  SoundCall(snare)
-:
  SoundCall(hihat_bass) 
.db 🎵A♯5, 9
  SoundLoop(0, 3, -)
  SoundReturn

bassline_g5
SoundCall(snare)
  SoundCall(hihat_bass)
.db 🎵G5, 9
  SoundCall(hihat_bass)
  SoundVolume(7)
.db 🎵G5, 9
  SoundCall(hihat_bass)
.db 🎵G5, 9
  SoundCall(snare)
-:
  SoundCall(hihat_bass) 
.db 🎵G5, 9
  SoundLoop(0, 3, -)
  SoundReturn
  
bassline_g5_2
--:
-:
  SoundCall(hihat_bass)
.db 🎵G5, 9  
  SoundLoop(0, 2, -)
  SoundCall(snare)
SoundCall(hihat_bass)
.db 🎵G5, 9
  SoundLoop(1, 2, --)
  SoundCall(hihat_bass)
  SoundVolume(7)
.db 🎵G5, 9
  SoundCall(hihat_bass)
.db 🎵G5, 9
  SoundCall(snare)
  SoundCall(hihat_bass) 
.db 🎵G5, 9
  SoundCall(hihat_bass)
  SoundVolume(7)
.db 🎵G5, 9
  SoundReturn

noise_loop
  SoundCall(bassline_c6)
-:
  SoundCall(hihat_bass)
.db 🎵C6, 9  
  SoundLoop(0, 2, -)
  SoundCall(bassline_gg5_2)
  SoundCall(bassline_aa5)
  SoundCall(bassline_g5)
  SoundCall(snare)
  SoundCall(hihat_bass)
.db 🎵G5, 9
; bar 33 (10)
--:
  SoundCall(bassline_gg5)
  SoundLoop(1, 2, --)
  SoundCall(bassline_f5)
; bar 35 (11)
  SoundCall(bassline_g5_2)
  SoundReturn  

.ends
