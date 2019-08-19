## get_iplayer Known Issues

**v3.21:** [2019-08-19] Cache updates are failing with a series of "WARNING: Got 0 programmes..." warnings. This due to changes by BBC. Your cache will not update until a fix is released. PVR searches won't detect new programmes, but they should be picked up after a fix is released. Direct download via `--pid` and `--url` is still available.

**v3.21:** When using `--pid-recursive` to download 2019 Proms programmes, the programme names in the episode list have a string "listeniplayerrecommend" appended, as shown below. This is due to a flaw in scraping the related pages in the iPlayer site. The appended string can be ignored. It should not appear in the file name or in the metadata tags for a Proms programme. 

```
Episodes:
BBC Proms, 2019listeniplayerrecommend - First Night of the Proms (Part One), , m0006w9b
BBC Proms, 2019listeniplayerrecommend - First Night of the Proms (Part Two), , m0006vs2
BBC Proms, 2019listeniplayerrecommend - Prom 1: First Night of the Proms, , m0006v4s
BBC Proms, 2019listeniplayerrecommend - Prom 2: Bohemian Rhapsody, , m0006zk5
INFO: 4 total programmes
```
