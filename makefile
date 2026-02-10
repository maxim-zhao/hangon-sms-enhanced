WLAZ80 = wla-z80.exe
WLALINK = wlalink.exe
FLIPS = flips.exe
BMP2TILE = bmp2tile.exe

COMPRESSION = lzsa2

# These are targets that aren't files
.PHONY: all clean default

# Disable built-in rules
.SUFFIXES:

# Default target is all the patch files
default: hangon-patched.sms

# Optimize tiles in the road image
road.bin: road.png
	$(BMP2TILE) $< -savetiles $@

# The rest of the backgorund tileset
background-other.bin: background-other.png
	$(BMP2TILE) $< -noremovedupes -tilerange 0-153 -savetiles $@

# Then merge them together...
background-tiles.bin: road.bin background-other.bin
	copy /y /b road.bin+background-other.bin $@

# ...and compress
BackgroundTiles.$(COMPRESSION): background-tiles.bin
	$(BMP2TILE) $< -noremovedupes -savetiles $@

# The title screen tileset is built up from multiple images...
logo-tiles.bin: hangon-logo.png
	$(BMP2TILE) $< -replacefirsttilewith 32 -nomirroring -savetiles $@

logo-tilemap.lsbtilemap: hangon-logo.png
	$(BMP2TILE) $< -replacefirsttilewith 32 -tileoffset 352 -replacefirsttilewith 32 -nomirroring -savetilemap $@

splash-tiles.bin: markiii-logo.png
	$(BMP2TILE) $< -replacefirsttilewith 32 -nomirroring -savetiles $@

splash-tilemap.lsbtilemap: markiii-logo.png
	$(BMP2TILE) $< -replacefirsttilewith 32 -tilemaparea 152 16 0 8 -tileoffset 402 -nomirroring -savetilemap $@

titlescreen-extra-tiles.bin: titlescreen-extra.png
	$(BMP2TILE) $< -savetiles $@

empty:=
space:= $(empty) $(empty)
TitleScreenLogoTiles.bin: logo-tiles.bin splash-tiles.bin titlescreen-extra-tiles.bin
	copy /y /b $(subst $(space),+,$+) $@

TitleScreenLogoTiles.$(COMPRESSION): TitleScreenLogoTiles.bin
	$(BMP2TILE) $< -noremovedupes -savetiles $@

SpriteTiles1.$(COMPRESSION): SpriteTiles1.png
	$(BMP2TILE) $< -noremovedupes -8x16 -tilerange 0-135 -savetiles $@

SpriteTiles2.$(COMPRESSION): SpriteTiles2.png
	$(BMP2TILE) $< -noremovedupes -8x16 -tilerange 0-133 -savetiles $@

# Generate the dependencies list for assembly
auto.makefile: source.asm
	$(WLAZ80) -M -t -D COMPRESSION=$(COMPRESSION) -o hangon-patched.o source.asm > $@

# Now we add in the recipe to actually compile...
hangon-patched.o:
	$(WLAZ80) -D COMPRESSION=$(COMPRESSION) -o $@ source.asm

# And then link
hangon-patched.sms: hangon-patched.o
	echo [objects] > linkfile
	echo "$<" >> linkfile
	$(WLALINK) -d -r -v -S linkfile $@

-include auto.makefile

