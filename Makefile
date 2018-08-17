dummy:
	@echo No need to make anything.

ifdef VERSION
GIPDIR = ../get_iplayer/
WIKIDIR = ./

release:
	@echo "**get_iplayer v$(VERSION) Documentation**" > $(WIKIDIR)_Footer.md
	@cat $(GIPDIR)get_iplayer.1 | $(WIKIDIR)man2md.pl > $(WIKIDIR)manpage.md
	@$(GIPDIR)get_iplayer --nocopyright --dump-options | $(WIKIDIR)opt2md.pl > $(WIKIDIR)options.md
	@git commit -a -m "get_iplayer v$(VERSION)"
endif
