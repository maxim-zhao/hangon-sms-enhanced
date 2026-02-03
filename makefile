WLAZ80 = wla-z80.exe
WLALINK = wlalink.exe
FLIPS = flips.exe
BMP2TILE = bmp2tile.exe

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
	copy /y /b road.bin+background-other.bin background-tiles.bin

# ...and compress
BackgroundTiles.pscompr: background-tiles.bin
	$(BMP2TILE) $< -noremovedupes -savetiles $@

TitleScreenLogoTiles.pscompr: TitleScreenLogoTiles.png
	$(BMP2TILE) $< -noremovedupes -tilerange 0-84 -savetiles $@

SpriteTiles1.pscompr: SpriteTiles1.png
	$(BMP2TILE) $< -noremovedupes -8x16 -tilerange 0-135 -savetiles $@

SpriteTiles2.pscompr: SpriteTiles2.png
	$(BMP2TILE) $< -noremovedupes -8x16 -tilerange 0-133 -savetiles $@

# Generate the dependencies list for assembly
auto.makefile: source.asm
	$(WLAZ80) -M -t -o hangon-patched.o source.asm > $@

# Now we add in the recipe to actually compile...
hangon-patched.o:
	$(WLAZ80) -o $@ source.asm

# And then link
hangon-patched.sms: hangon-patched.o
	echo [objects] > linkfile
	echo "$<" >> linkfile
	$(WLALINK) -d -r -v -S linkfile $@

-include auto.makefile

