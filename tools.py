import sys
import os
import re
import struct
from pathlib import Path




byteToPSGLabel = { 0x80 : "PSG0", 0xa0: "PSG1", 0xc0: "PSG2", 0xe0: "PSG3" }


def makeDataLabel(offset):
    return f"MusicData_{offset:04x}"


def flush(list, strings):
    if len(list) == 0:
        return
    strings.append(".db " + ", ".join(list))
    list.clear()


note_names = ["🎵rest", "🎵A2", "🎵A♯2", "🎵B2", "🎵C3", "🎵C♯3", "🎵D3", "🎵D♯3", "🎵E3", "🎵F3", "🎵F♯3", "🎵G3", "🎵G♯3", "🎵A3", "🎵A♯3", "🎵B3", "🎵C4", "🎵C♯4", "🎵D4", "🎵D♯4", "🎵E4", "🎵F4", "🎵F♯4", "🎵G4", "🎵G♯4", "🎵A4", "🎵A♯4", "🎵B4", "🎵C5", "🎵C♯5", "🎵D5", "🎵D♯5", "🎵E5", "🎵F5", "🎵F♯5", "🎵G5", "🎵G♯5", "🎵A5", "🎵A♯5", "🎵B5", "🎵C6", "🎵C♯6", "🎵D6", "🎵D♯6", "🎵E6", "🎵F6", "🎵F♯6", "🎵G6", "🎵G♯6", "🎵A6", "🎵A♯6", "🎵B6", "🎵C7", "🎵C♯7", "🎵D7", "🎵D♯7", "🎵E7", "🎵F7", "🎵F♯7", "🎵G7", "🎵G♯7", "🎵A7", "🎵A♯7", "🎵B7", "🎵C8", "🎵C♯8", "🎵hi1", "🎵hi2", "🎵hi3"]


def dump_sequence(f, strings, doneDataOffsets, pendingDataOffsets):
    done = False
    pendingDB = []
    while not done:
        offset = f.tell()
        doneDataOffsets.add(offset)
        b = ord(f.read(1))
        if b < 0x80:
            pendingDB.append(f"{b:d}")
        elif b == 0xE0:
            flush(pendingDB, strings)
            strings.append(f"  SoundVolume({ord(f.read(1))})")
        elif b == 0xE1:
            flush(pendingDB, strings)
            strings.append(f"  SoundEndMask(${ord(f.read(1)):02x})")
            done = True
        elif b == 0xE2:
            flush(pendingDB, strings)
            strings.append("  SoundPeriodicTone2")
        elif b == 0xE3:
            flush(pendingDB, strings)
            strings.append(f"  SoundEnvelope({ord(f.read(1))})")
        elif b == 0xE4:
            flush(pendingDB, strings)
            strings.append("  SoundWhiteTone2")
        elif b == 0xE5:
            flush(pendingDB, strings)
            address = struct.unpack("H", f.read(2))[0]
            strings.append(f"  SoundJump({makeDataLabel(address)})")
            pendingDataOffsets.add(address) # Might be somewhere new
            done = True
        elif b == 0xE6:
            flush(pendingDB, strings)
            address = struct.unpack("H", f.read(2))[0]
            strings.append(f"  SoundCall({makeDataLabel(address)})")
            pendingDataOffsets.add(address)
        elif b == 0xE7:
            flush(pendingDB, strings)
            strings.append("  SoundReturn")
            done = True
        elif b == 0xE8:
            flush(pendingDB, strings)
            strings.append("  SoundPitchBendOn")
        elif b == 0xE9:
            flush(pendingDB, strings)
            strings.append("  SoundPitchBendOff")
        elif b == 0xEA:
            flush(pendingDB, strings)
            data = struct.unpack("BBH", f.read(4))
            strings.append(f"  SoundLoop({data[0]}, {data[1]}, {makeDataLabel(data[2])})")
            pendingDataOffsets.add(data[2])
        elif b == 0xEB:
            flush(pendingDB, strings)
            offset = struct.unpack("b", f.read(1))[0]
            strings.append(f"  SoundTranspose({offset:+d})")
        elif b == 0xEC:
            flush(pendingDB, strings)
            strings.append(f"  SoundSetFlags24")
        elif b == 0xED:
            flush(pendingDB, strings)
            strings.append(f"  SoundClearFlags24")
        elif 0x80 <= b <=0xc4:
            pendingDB.append(note_names[b - 0x80])
        else:
            pendingDB.append(f"${b:02x}")
    flush(pendingDB, strings)
    offset = f.tell() - 1
    strings.append(f"; data ends at ${offset:04x}")
    return strings


def dump_song(rom, offset):
    with open(rom, "rb") as f:
        f.seek(offset)
        # Read channel count
        numChannels = ord(f.read(1))
        print(f".db {numChannels} ; channels")
        # Channel headers
        pendingDataOffsets = set()
        doneDataOffsets = set()
        for i in range(numChannels):
            header = struct.unpack("<BBBHbBBB", f.read(9))
            print(f"  ChannelHeader ${header[0]:X}", end=", ")
            print(byteToPSGLabel.get(header[1], f"${header[1]:02x}"), end=", ")
            print(f"${header[2]:02x}", end=", ")
            print(makeDataLabel(header[3]), end=", ")
            print(f"{header[4]:+d}", end=", ")
            print(f"${header[5]:02x}", end=", ")
            print(f"{header[6]}", end=", ")
            print(f"{header[7]}")
            
            pendingDataOffsets.add(header[3])
        
        # We build a dict of offset to data chunk, so we can emit it in order.
        addressToData = {}
        
        while len(pendingDataOffsets) > 0:
            offset = pendingDataOffsets.pop()
            if offset in doneDataOffsets:
                continue
            blockStart = offset # remember for later
            doneDataOffsets.add(offset)
            strings = []
            strings.append(f"{makeDataLabel(offset)}:")
            f.seek(offset)
            dump_sequence(f, strings, doneDataOffsets, pendingDataOffsets)
            addressToData[blockStart] = strings

        for key in sorted(addressToData):
            print("");
            print("\n".join(addressToData[key]))


def dump_sequence_from_file(rom, offset):
    with open(rom, "rb") as f:
        f.seek(offset)
        strings = []
        dump_sequence(f, strings, set(), set())
    for s in strings:
        print(s)


def dump_sprites(rom, offset):
    with open(rom, "rb") as f:
        f.seek(offset)
        # Start with pointers
        pointers = set()
        labels = []
        while True:
            pointer = struct.unpack("H", f.read(2))[0]
            if pointer - f.tell() > 2000:
                # End of table
                f.seek(f.tell() - 2)
                break
            # Else emit it
            pointers.add(pointer)
            labels.append(f"_sprite_{pointer:04X}_")
        print(".dw ", ", ".join(labels))
        
        for pointer in sorted(pointers):
            f.seek(pointer)
            print(f"_sprite_{pointer:04X}_: .db ", end="")
            while True:
                # Else it's dy, dx, n
                dy, dx, n = struct.unpack("bbB", f.read(3))
                if dy == -128:
                    print("🔚")
                    break
                print(f"{dy:+3}, {dx:+3}, ${n:02X}", end=", ")


course_descriptions = {
0x00: "null", 
0x01: "straight",
0x02: "tight right",
0x03: "curve right",
0x04: "straight -> tight right",
0x05: "straight -> curve right",
0x06: "tight right -> curve right",
0x07: "curve right -> tight right",
0x08: "tight right -> straight",
0x09: "curve right -> straight",
0x0a: "tight right -> tight left",
0x12: "tight left",
0x13: "curve left",
0x14: "straight -> tight left",
0x15: "straight -> curve left",
0x16: "tight left -> curve left",
0x17: "curve left -> tight left",
0x18: "tight left -> straight",
0x19: "curve left -> straight",
0x1a: "tight left -> tight right",
}


def dump_course(rom, offset, end):
    with open(rom, "rb") as f:
        f.seek(offset)
        distance = 0
        while f.tell() < end:
            b = ord(f.read(1))
            leftflag = b & 0x20 != 0
            rightflag = b & 0x80 != 0
            unknownflag = b & 0x40 != 0
            b = b & 0x1f
            s = ".db "
            distance_before = distance
            if (leftflag):
                s += "↙ + "
            if (rightflag):
                s += "↘ + "
            if (unknownflag):
                s += "$40 + "
            s += f"${b:02x}"
            if b & 0xf < 4:
                len = ord(f.read(1))
                s += f", {len}"
                distance += len
            else:
                distance += 1
            s = f"{s:18} ; {distance_before}"
            if distance > distance_before + 1:
                s += f"..{distance-1} "
            else:
                s += " "
            if b in course_descriptions:
                s += course_descriptions[b]
            if b & 0xf < 4:
                s += f", length {len}"
            print(s)


sys.stdout.reconfigure(encoding="utf-8")

verb = sys.argv[1]
if verb == 'dump_song':
    dump_song(sys.argv[2], int(sys.argv[3], 16))
elif verb == 'dump_sequence':
    dump_sequence_from_file(sys.argv[2], int(sys.argv[3], 16))
elif verb == 'dump_sprites':
    dump_sprites(sys.argv[2], int(sys.argv[3], 16))
elif verb == 'dump_course':
        dump_course(sys.argv[2], int(sys.argv[3], 16), int(sys.argv[4], 16))