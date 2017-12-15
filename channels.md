## Channel groups

([Return to ToC](documentation))

The contents of the "national", "regional" and "local" channel groups for TV and radio (used for [filtering channels in the programme index cache](cache#cache-filter)) are shown below.

Note that during indexing, channel name variants are merged as follows:

* BBC One variants are indexed with channel name "BBC One"
* BBC Two variants are indexed with channel name "BBC Two"
* BBC Radio 4 FM and BBC Radio 4 LW are indexed with channel name "BBC Radio 4"
* BBC Radio Scotland variants (incl. Orkney and Shetland) are indexed with channel name "BBC Radio Scotland"

Use the merged names when specifying cache refresh constraints with `--refresh-include `or `--refresh-exclude` and when filtering search results with `--channel` or `--exclude-channel`. To distinguish Radio 4 from Radio 4 Extra, use a regular expression: "Radio 4$".


```
tv
	national
		BBC Four
		BBC News
		BBC One
		BBC Parliament
		BBC Two
		CBBC
		CBeebies
	regional
		BBC Alba
		BBC One Northern Ireland
		BBC One Scotland
		BBC One Wales
		BBC Two England
		BBC Two Northern Ireland
		BBC Two Scotland
		BBC Two Wales
		S4C
	local
		BBC One Cambridge
		BBC One Channel Islands
		BBC One East Midlands
		BBC One East Yorkshire
		BBC One East
		BBC One London
		BBC One North East
		BBC One North West
		BBC One Oxford
		BBC One South East
		BBC One South
		BBC One West Midlands
		BBC One West
		BBC One Yorks

radio
	national
		BBC Asian Network
		BBC Radio 1
		BBC Radio 1Xtra
		BBC Radio 2
		BBC Radio 3
		BBC Radio 4 Extra
		BBC Radio 4 FM
		BBC Radio 4 LW
		BBC Radio 5 live sports extra
		BBC Radio 5 live
		BBC Radio 6 Music
		BBC World Service
	regional
		BBC Radio Cymru
		BBC Radio Foyle
		BBC Radio Nan Gaidheal
		BBC Radio Orkney 
		BBC Radio Scotland FM
		BBC Radio Scotland Highlands and Islands 
		BBC Radio Scotland MW
		BBC Radio Shetland 
		BBC Radio Ulster
		BBC Radio Wales
	local
		BBC Coventry & Warwickshire
		BBC Essex
		BBC Hereford & Worcester
		BBC Newcastle
		BBC Radio Berkshire
		BBC Radio Bristol
		BBC Radio Cambridgeshire
		BBC Radio Cornwall
		BBC Radio Cumbria
		BBC Radio Derby
		BBC Radio Devon
		BBC Radio Gloucestershire
		BBC Radio Guernsey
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
		BBC Radio Northampton
		BBC Radio Nottingham
		BBC Radio Oxford
		BBC Radio Sheffield
		BBC Radio Shropshire
		BBC Radio Solent
		BBC Radio Stoke
		BBC Radio Suffolk
		BBC Radio York
		BBC Somerset
		BBC Surrey
		BBC Sussex
		BBC Tees
		BBC Three Counties Radio
		BBC Wiltshire
		BBC WM 95.6
```