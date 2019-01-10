GIPDIR := ../get_iplayer/
WIKIDIR := ./

dummy:
	@echo No need to make anything.

update:
	@cat $(GIPDIR)get_iplayer.1 | $(WIKIDIR)man2md.pl > $(WIKIDIR)manpage.md
	@$(GIPDIR)get_iplayer --nocopyright --dump-options | $(WIKIDIR)opt2md.pl > $(WIKIDIR)options.md

ifdef VERSION
release: update
	@echo "**get_iplayer v$(VERSION) Documentation**" > $(WIKIDIR)_Footer.md
	@git commit -a -m "get_iplayer v$(VERSION)"
endif
