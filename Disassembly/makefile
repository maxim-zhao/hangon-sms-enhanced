WLAZ80 = wla-z80.exe
WLALINK = wlalink.exe
BMP2TILE = bmp2tile.exe

OBJDIR := generated

# These are targets that aren't files
.PHONY: all clean default

# Disable built-in rules
.SUFFIXES:

default: hangon-j.sms

$(OBJDIR):
	md $(OBJDIR)

clean:
	rd /s /q $(OBJDIR)
	del *.ips;*.bps;hangon-j.sms;*.sym

# Generate the dependencies list for assembly
$(OBJDIR)/auto.makefile: hangon-j.asm | $(OBJDIR)
	$(WLAZ80) -M -t -o $(OBJDIR)/hangon-j.o hangon-j.asm > $@

-include $(OBJDIR)/auto.makefile

# Now we add in the recipe to actually compile...
$(OBJDIR)/hangon-j.o:
	$(WLAZ80) -o $@ hangon-j.asm

# And then link
hangon-j.sms: $(OBJDIR)/hangon-j.o
	echo [objects] > $(OBJDIR)/linkfile
	echo "$<" >> $(OBJDIR)/linkfile
	$(WLALINK) -d -r -v -S $(OBJDIR)/linkfile $@
