dummy:
	@echo No need to make anything.

ifdef VERSION
GIPDIR = ../../get_iplayer/
WIKIDIR = ../
MYDIR = ./

release:
	@echo "**get_iplayer v$(VERSION) Documentation**" > $(WIKIDIR)_Footer.md
	@cat $(GIPDIR)get_iplayer.1 | $(MYDIR)man2md.pl > $(WIKIDIR)manpage.md
	@$(GIPDIR)get_iplayer --nocopyright --dump-options | $(MYDIR)opt2md.pl > $(WIKIDIR)options.md
	@git commit -a -m "get_iplayer $(VERSION)"
endif
