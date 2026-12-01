## Channel groups

([Return to ToC](documentation))

When indexing programme schedules, some channel variations are merged under a single channel name. See the list below. Use the merged channel names when [filtering search results](search#filter). Use the individual channel variations when [filtering channels for indexing](cache#filter) to include or exclude individual channels from the programme cache.

The contents of the "international", "national", "regional" and "local" channel groups for TV and radio are shown in the list below. Use these groups when [filtering channels for indexing](cache#filter) to include or exclude groups of channels from the programme cache. Note that the "international" groups are excluded by default. Include them with the `--refresh-incclude-groups{-tv,-radio}` options as desired.

The HD versions of TV channel schedules are no longer indexed by default since they do not contain distinct programming. However, for completeness you can use the new `--refresh-include-hd` option to index those HD schedules as well. They will be indexed with the corresponding main channel name, with no "HD" suffix.

```
TV
==

	international (excluded by default)
	-------------
		BBC News - includes:
			BBC News Africa
			BBC News Asia Pacific
			BBC News Europe
			BBC News Latin America
			BBC News Middle East
			BBC News North America
			BBC News South America

	national
	--------
		BBC One - includes:
			BBC One London
		BBC Two - includes:
			BBC Two England
		BBC Three
		BBC Four
		BBC News - includes:
			BBC News UK
		BBC Parliament
		CBBC
		CBeebies

	regional
	--------
		BBC One - includes:
			BBC One Northern Ireland
			BBC One Scotland
			BBC One Wales
		BBC Two - includes:
			BBC Two Northern Ireland
			BBC Two Wales
		BBC Scotland
		BBC Alba
		S4C

	local
	-----
		BBC One - includes:
			BBC One Cambridgeshire
			BBC One Channel Islands
			BBC One East
			BBC One East Midlands
			BBC One North East & Cumbria
			BBC One North West
			BBC One Oxfordshire
			BBC One South
			BBC One South East
			BBC One South West
			BBC One West
			BBC One West Midlands
			BBC One Yorks & Lincs
			BBC One Yorkshire

Radio
=====

	international (excluded by default)
	-------------
		BBC World Service - includes:
			BBC World Service Americas and the Caribbean
			BBC World Service Australasia
			BBC World Service East and Southern Africa
			BBC World Service East Asia
			BBC World Service Europe and the Middle East
			BBC World Service South Asia
			BBC World Service West and Central Africa

	national
	--------
		BBC Radio 1 
		BBC Radio 1 Anthems
		BBC Radio 1 Dance
		BBC Radio 1Xtra
		BBC Radio 2
		BBC Radio 3
		BBC Radio 3 Unwind
		BBC Radio 4
		BBC Radio 4 Extra
		BBC Radio 5 Live
		BBC Radio 5 Sports Extra - includes:
			BBC Radio 5 Sports Extra
			BBC Radio 5 Sports Extra 2
			BBC Radio 5 Sports Extra 3
		BBC Radio 6 Music
		BBC Radio 6 Indie Forever
		BBC Asian Network
		BBC World Service - includes:
			BBC World Service Online
			BBC World Service UK DAB & Freeview
		CBeebies Radio

	regional
	--------
		BBC Radio Foyle
		BBC Radio Ulster
		BBC Radio Scotland - includes:
			BBC Radio Scotland
			BBC Radio Scotland Extra
			BBC Radio Orkney
			BBC Radio Shetland
		BBC Radio Nan Gaidheal
		BBC Radio Wales - includes:
			BBC Radio Wales
			BBC Radio Wales Extra
		BBC Radio Cymru - includes:
			BBC Radio Cymru
			BBC Radio Cymru 2

	local
	-----
		BBC CWR
		BBC Radio Berkshire
		BBC Radio Bristol
		BBC Radio Cambridgeshire
		BBC Radio Cornwall
		BBC Radio Cumbria
		BBC Radio Derby
		BBC Essex
		BBC Radio Devon
		BBC Radio Gloucestershire
		BBC Radio Guernsey
		BBC Hereford & Worcester
		BBC Radio Humberside
		BBC Radio Jersey
		BBC Radio Kent
		BBC Radio Lancashire
		BBC Radio Leeds
		BBC Radio Leicester
		BBC Radio Lincolnshire
		BBC Radio London
		BBC Radio Manchester
		BBC Radio Merseyside
		BBC Radio Norfolk
		BBC Radio Newcastle
		BBC Radio Northampton
		BBC Radio Nottingham
		BBC Radio Oxford
		BBC Radio Sheffield
		BBC Radio Shropshire
		BBC Radio Solent - includes:
			BBC Radio Solent
			BBC Radio Solent Dorset
		BBC Radio Somerset
		BBC Radio Stoke
		BBC Radio Suffolk
		BBC Radio Surrey
		BBC Radio Sussex
		BBC Radio Tees
		BBC Three Counties Radio
		BBC Radio Wiltshire
		BBC Radio WM
		BBC Radio York
```