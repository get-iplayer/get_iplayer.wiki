## get_iplayer Known Issues

#### v3.25: Cannot download programme credits

Due to BBC changes, The `--credits` and `--credits-only` options no longer work. Instead of producing a programme credits file, a "Credits not found" warning is shown. This does NOT affect programme download, so if you don't use the options mentioned above, this does NOT affect you. The problem will be fixed in a future release, but there is no workaround other than to manually copy credits from the episode information page (`https://www.bbc.co.uk/programmes/<pid>`).

#### v3.25: Cannot download unsupported box set episodes with only mislabelled BBC Store versions

Occasionally, some episodes in unsupported box sets (e.g, French And Saunders S06E01) cannot be downloaded because iPlayer metadata used by get_iplayer mistakenly labels them as belonging to the defunct BBC Store. BBC Store versions are ignored since they were never available to get_iplayer. There is no workaround - a code change is required. This restriction will be removed in a future release, though that may not guarantee that any unsupported programmes can be downloaded.

#### v3.25: Subtitle colours are not generated in SRT files

Due to BBC changes, subtitle colours are not generated in SRT files. Subtitles are rendered all in white, so you may wish to use `--subs-mono` temporarily to generate hyphens to denote change of speaker. There is no workaround, but this issue will be fixed in the next release. You would then be able to use `--subtitles-only` to regenerate colour subtitles, if you wish.
