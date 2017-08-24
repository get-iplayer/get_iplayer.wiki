## Known Issues

**2017-08-24:** A bug introduced in v3.02 prevents `--info`, `--metadata-only`, `--subtitles-only`, `--thumbnail-only` and `--tag-only` from working with `--pid` and `--url` when the programme is not in get_iplayer's programme index cache. get_iplayer will print "0 matching programmes" and exit. This affects web-only offerings (e.g., BBC3) as well as future episodes of series that have been posted to iPlayer but not yet broadcast. However, downloading should still work as normal with `--pid` and `--url`.
