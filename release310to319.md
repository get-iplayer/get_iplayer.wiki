## get_iplayer 3.10 - 3.19 Release Notes

[get_iplayer 3.13](#release313) - 2018-03-24

[get_iplayer 3.12](#release312) - 2018-01-14

[get_iplayer 3.11](#release311) - 2018-01-14

[get_iplayer 3.10](#release310) - 2018-01-07

<a name="release313"/>

## get_iplayer 3.13 Release Notes

## Changes in 3.13

- Implemented the `--pvr-series` option, which provides a shortcut to create simple PVR searches to record specific series. This is analogous to an "Add Series" link in the Web PVR. For examples, see the [PVR usage](pvr) section of the documentation.
- Implemented the `--mark-downloaded` option to prevent downloading programmes found in search results that you already have or do not want. This is done by inserting records for one or more programmes into the download history. These entries can still be overridden by `--force`. Not configurable in Web PVR.  For examples, see the [Recording programmes](record) section of the documentation.
- Implemented the `--subs-embed` option, which embeds soft subtitles in the MP4 output file. Embedded subtitles can be used by iTunes, Apple TV, and some other media players that do not support external `.srt` files. The normal `.srt` files are still created.
	- Embedding is done by ffmpeg when converting the raw download to MP4, so there is a possibility that problems with the subtitles may prevent the MP4 conversion from completing. 
	- Colours likely will be ignored in embedded subtitles, so you may wish to use `--subs-mono`.
- Use the new `--tracklist` and `--tracklist-only` options to download music track lists available for some programmes. Track lists are generally available for radio music programmes, but may exist for some TV programmes, such as Top of the Pops. The track list is downloaded to a plain text `.trk` file in your output directory. Not configurable in Web PVR. Thanks to @StevenMaude for the original idea and the Python implementation.
	- Where available, track timings are included. Track timing data is usually only available for music programmes on national radio stations. The track timing data also may be incorrect at source. 
	- When track timing data is available and `--start` and `--stop` are used, all tracks are included in the list, but only tracks between `--start` and `--stop` will have timings.
- Use the new `--tag-tracklist` option to append the music track list decribed above to the output file's "lyrics" metadata tag. You do not need to specify `--tracklist` unless you wish to retain the `.trk` file as well. Not configurable in Web PVR.
- The output when using `--pid` or `--url` has changed slightly:
	- When using multple `--pid` or `--url` options (or `--pid-recursive`) all associated episodes are displayed in a single list before any downloads commence, rather than looping through those related to each `--pid` or `--url` option in turn.
	- If the value of `--pid` is a series or brand PID, get_iplayer will no longer retrieve and display an episode list unless `--pid-recursive` is also specified. A warning is shown instead.
	- The `--hide` option is now applied to episode lists generated with `--pid` and `--url` and `--pid-recursive` 
- The raw subtitles file produced with `--subs-raw` now has a file extension of `.ttml` rather than `.ttxt`. This allows the file to be recognised as a subtitles file by VLC 3.0+.
- Fixed a bug that prevented subtitles from being trimmed with `--start` and `--stop`.
- Restored `--pid-recursive` functionality for CBBC and CBeebies, which was broken by changes to BBC web sites.
- Restored cache updating, which was broken by changes to BBC web sites. If you find search results missing programmes from the week of 19 Feb, rebuild your cache with `--rebuild-cache` to fill any holes.

## Installation

See: <https://github.com/get-iplayer/get_iplayer/wiki/installation>

## Documentation

See: <https://github.com/get-iplayer/get_iplayer/wiki>

<a name="release312"/>

## get_iplayer 3.12 Release Notes

## Changes in 3.12

- Fixed a bug introduced in v3.11 that prevented programme version names from being shortened to one word, as in previous releases. With default file naming in force, this could cause duplicate downloads with `--force` even if previous download was in the same directory since the original file would have a slightly different name. For example, a file name may contain "originalversion" instead of just "original".
	- If you rename any files downloaded with v3.11, you also may wish to change the names in your download history (see [FAQ list](https://github.com/get-iplayer/get_iplayer/wiki/faq#where-is-the-download-history-stored) for location). However, this is only useful if you delete or play files via the web PVR `Recordings` tab. The file path in the history is not used for the normal overwrite check during downloading.

See [get_iplayer 3.09 release notes](release300to309#release309) for other recent changes.

## Installation

See: <https://github.com/get-iplayer/get_iplayer/wiki/installation>

## Documentation

See: <https://github.com/get-iplayer/get_iplayer/wiki>

<a name="release311"/>

## get_iplayer 3.11 Release Notes

## Changes in 3.11

- Fixed a bug that generated incorrect schedule URLs (used for cache refresh) for the first calendar week of 2018 (and some future years). (@welwood08) 
	- This would be a potential problem only if you plan to use `--cache-rebuild` or `--refresh-limit`. For example, if you did not update your cache at all between 1 Jan and 14 Jan and then attempt to backfill it with `--cache-rebuild` during the period 15 Jan to 31 Jan, you will need this fix to ensure that programmes from the week of 1 Jan are not omitted from the update. 
	- If you have been updating your cache in the normal manner, on a weekly (or more frequent) basis, it should be intact. There would be no need to rebuild it, so this change will not affect you.
	- This fix means that `--cache-rebuild` and `--refresh-limit` will no longer work by default with Perl 5.8 because they now rely on the 	Time::Piece module, which is a core module only in Perl 5.10+. If you use Perl 5.8 - which is no longer formally supported - you should be able to restore `--cache-rebuild` or `--refresh-limit` functionality by installing the Time::Piece module separately.
- Fixed a bug that caused resuming partial downloads to fail if the programme version contained a non-alphanumeric character, e.g., the hyphen in "pre-watershed". (@notnac)
- Fixed a spurious (but harmless) "ERROR: Search term(s) required." message when using `--cache-rebuild` if you also have any [search options](https://github.com/get-iplayer/get_iplayer/wiki/options#search-options) (e.g., `--since`, `--channel`) saved in your preferences.

See [get_iplayer 3.09 release notes](release300to309#release309) for other recent changes.

## Installation

See: <https://github.com/get-iplayer/get_iplayer/wiki/installation>

## Documentation

See: <https://github.com/get-iplayer/get_iplayer/wiki>

<a name="release310"/>

## get_iplayer 3.10 Release Notes

## Changes in 3.10

get_iplayer v3.10 contains only one minor change:

- Fixed a spurious (but harmless) "ERROR: Search term(s) required." message when using `--refresh` if you also have any [search options](https://github.com/get-iplayer/get_iplayer/wiki/options#search-options) (e.g., `--since`, `--channel`) saved in your preferences. (@welwood08)

See [get_iplayer 3.09 release notes](release300to309#release309) for other recent changes.

## Installation

See: <https://github.com/get-iplayer/get_iplayer/wiki/installation>

## Documentation

See: <https://github.com/get-iplayer/get_iplayer/wiki>
