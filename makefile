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
	$(BMP2TILE) $< -noremovedupes -tilerange 0-155 -savetiles $@

# Then merge them together...
background-tiles.bin: road.bin background-other.bin
	copy /y /b road.bin+background-other.bin background-tiles.bin

# ...and compress
BackgroundTiles.$(COMPRESSION): background-tiles.bin
	$(BMP2TILE) $< -noremovedupes -savetiles $@

TitleScreenLogoTiles.$(COMPRESSION): TitleScreenLogoTiles.png
	$(BMP2TILE) $< -noremovedupes -tilerange 0-84 -savetiles $@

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

