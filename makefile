WLAZ80 = wla-z80.exe
WLALINK = wlalink.exe
FLIPS = flips.exe
BMP2TILE = bmp2tile.exe

COMPRESSION = zx0

OBJDIR := generated

# These are targets that aren't files
.PHONY: all clean default

# Disable built-in rules
.SUFFIXES:

# Helpers for later
empty:=
space:= $(empty) $(empty)

# Default target is the patch
default: hangon-enhanced.bps hangon-enhanced.ips

$(OBJDIR):
	md $(OBJDIR)

clean:
	rd /s /q $(OBJDIR)
	del *.ips;*.bps;hangon-enhanced.sms;*.sym

# Generate the dependencies list for assembly
$(OBJDIR)/auto.makefile: hangon-enhanced.asm | $(OBJDIR)
	$(WLAZ80) -M -t -D COMPRESSION=$(COMPRESSION) -o $(OBJDIR)/hangon-enhanced.o hangon-enhanced.asm > $@

-include $(OBJDIR)/auto.makefile

# Now the asset generation...

# Optimize tiles in the road image
$(OBJDIR)/road.bin: art/road.png
	$(BMP2TILE) $< -savetiles $@

# The rest of the backgorund tileset
$(OBJDIR)/background-other.bin: art/background-other.png
	$(BMP2TILE) $< -noremovedupes -tilerange 0-155 -savetiles $@

# Then merge them together...
$(OBJDIR)/background-tiles.bin: $(OBJDIR)/road.bin $(OBJDIR)/background-other.bin
	copy /y /b $(subst $(space),+,$(subst /,\,$+)) $(subst /,\,$@)

# ...and compress
$(OBJDIR)/BackgroundTiles.$(COMPRESSION): $(OBJDIR)/background-tiles.bin
	$(BMP2TILE) $< -noremovedupes -savetiles $@

$(OBJDIR)/InGameTilemap.$(COMPRESSION): art/ingame.png
	$(BMP2TILE) $< -tileoffset 256 -tilemaparea 256 192 0 360 -savetilemap $@

$(OBJDIR)/DigitsTiles.inc: art/ingame.png
	$(BMP2TILE) $< -tileoffset 256 -tilemaparea 80 16 0 184 -savetilemap $@

$(OBJDIR)/light-tilemap.lsbtilemap: art/ingame.png
	$(BMP2TILE) $< -tileoffset 256 -tilemaparea 16 56 0 224 -savetilemap $@

# The title screen tileset is built up from multiple images...
$(OBJDIR)/SplashScreenTiles.$(COMPRESSION): art/markiii-logo.png
	$(BMP2TILE) $< -replacefirsttilewith 32 -nomirroring -savetiles $@

$(OBJDIR)/splash-tilemap.lsbtilemap: art/markiii-logo.png
	$(BMP2TILE) $< -replacefirsttilewith 32 -tilemaparea 152 16 0 8 -tileoffset 346 -nomirroring -savetilemap $@

# The sprite tiles are just tilesets...
$(OBJDIR)/SpriteTiles1.$(COMPRESSION): art/SpriteTiles1.png
	$(BMP2TILE) $< -noremovedupes -8x16 -tilerange 0-135 -savetiles $@

$(OBJDIR)/SpriteTiles2.$(COMPRESSION): art/SpriteTiles2.png
	$(BMP2TILE) $< -noremovedupes -8x16 -tilerange 0-133 -savetiles $@

# The title screen tiles are redone separately...
$(OBJDIR)/TitleScreenTiles.$(COMPRESSION): art/title-screen.png
	$(BMP2TILE) $< -nomirroring -tilerange 45-999 -savetiles $@

$(OBJDIR)/TitleScreenTilemap.$(COMPRESSION): art/title-screen.png
	$(BMP2TILE) $< -nomirroring -spritepalette -replacefirsttilewith 0 -tileoffset 302 -tilemaparea 256 192 0 40 -savetilemap $@

$(OBJDIR)/LogoPalette.bin: art/title-screen.png
	$(BMP2TILE) $< -fullpalette -savepalette $@

# Now we add in the recipe to actually compile...
$(OBJDIR)/hangon-enhanced.o:
	$(WLAZ80) -D COMPRESSION=$(COMPRESSION) -o $@ hangon-enhanced.asm

# And then link
hangon-enhanced.sms: $(OBJDIR)/hangon-enhanced.o
	echo [objects] > $(OBJDIR)/linkfile
	echo "$<" >> $(OBJDIR)/linkfile
	$(WLALINK) -d -r -v -S $(OBJDIR)/linkfile $@

%.bps: hangon-j.sms hangon-enhanced.sms
	$(FLIPS) --create hangon-j.sms hangon-enhanced.sms $@

%.ips: hangon-j.sms hangon-enhanced.sms
	$(FLIPS) --create hangon-j.sms hangon-enhanced.sms $@
