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
default: hangon-patched.bps hangon-patched.ips

$(OBJDIR):
	md $(OBJDIR)

clean:
	rd /s /q $(OBJDIR)
	del *.ips;*.bps;hangon-patched.sms;*.sym

# Generate the dependencies list for assembly
$(OBJDIR)/auto.makefile: source.asm | $(OBJDIR)
	$(WLAZ80) -M -t -D COMPRESSION=$(COMPRESSION) -o $(OBJDIR)/hangon-patched.o source.asm > $@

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

$(OBJDIR)/RoadTilemap.$(COMPRESSION): art/road.png
	$(BMP2TILE) $< -tileoffset 256 -tilemaparea 256 96 0 96 -savetilemap $@

# The title screen tileset is built up from multiple images...
$(OBJDIR)/splash-tiles.bin: art/markiii-logo.png
	$(BMP2TILE) $< -replacefirsttilewith 32 -nomirroring -savetiles $@

$(OBJDIR)/splash-tilemap.lsbtilemap: art/markiii-logo.png
	$(BMP2TILE) $< -replacefirsttilewith 32 -tilemaparea 152 16 0 8 -tileoffset 359 -nomirroring -savetilemap $@

$(OBJDIR)/titlescreen-extra-tiles.bin: art/titlescreen-extra.png
	$(BMP2TILE) $< -savetiles $@

$(OBJDIR)/TitleScreenTiles.bin: $(OBJDIR)/titlescreen-extra-tiles.bin $(OBJDIR)/splash-tiles.bin 
	copy /y /b $(subst $(space),+,$(subst /,\,$+)) $(subst /,\,$@)

$(OBJDIR)/TitleScreenTiles.$(COMPRESSION): $(OBJDIR)/TitleScreenTiles.bin
	$(BMP2TILE) $< -noremovedupes -savetiles $@

# The sprite tiles are just tilesets...
$(OBJDIR)/SpriteTiles1.$(COMPRESSION): art/SpriteTiles1.png
	$(BMP2TILE) $< -noremovedupes -8x16 -tilerange 0-135 -savetiles $@

$(OBJDIR)/SpriteTiles2.$(COMPRESSION): art/SpriteTiles2.png
	$(BMP2TILE) $< -noremovedupes -8x16 -tilerange 0-133 -savetiles $@

# The title screen tiles are redone separately...
$(OBJDIR)/LogoTiles.$(COMPRESSION): art/hangon-logo.png
	$(BMP2TILE) $< -savetiles $@

$(OBJDIR)/LogoTilemap.$(COMPRESSION): art/hangon-logo.png
	$(BMP2TILE) $< -tileoffset 359 -spritepalette -savetilemap $@

$(OBJDIR)/LogoPalette.bin: art/hangon-logo.png
	$(BMP2TILE) $< -fullpalette -savepalette $@

# Now we add in the recipe to actually compile...
$(OBJDIR)/hangon-patched.o:
	$(WLAZ80) -D COMPRESSION=$(COMPRESSION) -o $@ source.asm

# And then link
hangon-patched.sms: $(OBJDIR)/hangon-patched.o
	echo [objects] > $(OBJDIR)/linkfile
	echo "$<" >> $(OBJDIR)/linkfile
	$(WLALINK) -d -r -v -S $(OBJDIR)/linkfile $@

%.bps: hangon-j.sms hangon-patched.sms
	$(FLIPS) --create hangon-j.sms hangon-patched.sms $@

%.ips: hangon-j.sms hangon-patched.sms
	$(FLIPS) --create hangon-j.sms hangon-patched.sms $@
