<a name="top"></a>

## get_iplayer Usage and Examples

## Table of Contents

* [Searching](#searching)
	* [Search examples](#search-examples) 
	* [Search strings as regular expressions](#search-strings-regex")
* [Recording](#recording)
	* [Recording with episode URL](#recording-url)
	* [Recording with episode PID](#recording-pid)
	* [Re-recording a programme](#recording-force)
	* [Recording alternate versions (audio described, signed)](#recording-versions)
	* [Recursive (series/brand) recording](#recording-recursive)
	* [Configuring recording quality](#recording-modes)
* [Searching the Future Programme Schedule](#searching-the-future-programme-schedule)
* [Searching the Recording History](#searching-the-recording-history)
* [Indexing and Caching Features](#indexing-and-caching-features)
	* [Filtering channels for indexing](#indexing-filtering-channels)
* [Using a Web Proxy](#using-a-web-proxy)
* [Setting Preferences](#setting-preferences)
* [Option Presets and Shortcuts](#option-presets-and-shortcuts)
* [Subtitles](#subtitles)
	* [When subtitles fail](#subtitles-fail)
* [More Programme Information](#more-programme-information)
* [Filenames and Directories](#filenames-and-directories)
* [PVR Usage](#pvr-usage)
* [Scheduling the PVR](#scheduling-the-pvr)
* [External Programs](#external-programs)
* [Metadata Tagging](#metadata-tagging)
	* [Re-tagging files](#metadata-retagging) 
* [Custom Commands](#custom-commands)
* [Substitution Parameters](#substitution-parameters)
* [Channel Groups](#channel-groups)

## Command Usage

The full get_iplayer UNIX manual page listing all available options can be viewed **[here](manpage)**.

For basic help run:

    get_iplayer -h

For advanced and extended options run:

    get_iplayer --long-help

## Examples

Examples of get_iplayer usage in various areas are described below.

<a name="searching"></a>

## Searching

**[Click Here for All Search Options](manpage#search-options)** ([return to top](#top))

**NOTE: get_iplayer can only search for programmes that were broadcast on BBC linear services within the previous 30 days, even if some are available for more than 30 days on the iPlayer site. BBC Three programmes are not searchable. Old programmes that are still available after 30 days must be located on the iPlayer site and downloaded directly via PID or URL (see below).**
 
get_iplayer performs searches against a local cache of the programme index it creates with data retrieved from BBC sites (see [below](#indexing-and-caching-features)). After your first installation of get_iplayer, you must refresh the programme index cache each calendar week for a month in order to build up 30 days of listings. Once that is done, the 30-day buffer will be maintained as long as you refresh once per calendar week.

BBC schedule data is used for indexing TV programmes, which means:

- You cannot search for programmes by category
- You cannot search for audio described or signed programmes
- You cannot search for web-only (e.g., BBC Three) and red button programmes

Some programmes that appear in the programme index will not be available via iPlayer, and thus will not be available with get_iplayer. Always check the iPlayer site for availability if a programme is not found by a get_iplayer search. 

Search output appears in this format:

	...
	208:  Doctor Who: Series 7 Part 2 - 1. The Bells of Saint John, BBC One, b01rryzz
	209:  Doctor Who: Series 7 Part 2 - 2. The Rings Of Akhaten, BBC One, b01rx0lj
	210:  Doctor Who: Series 7 Part 2 - 3. Cold War, BBC One, b01s1cz7
	...

Format = index: name - episode, channel, pid 

The index number is intended as an easy-to-type way to indicate a programme to download (see [recording](#recording)). However, index numbers are not persistent. They are regenerated every time the cache is updated. You can also use `<pid>` for recording. The `<pid>` value is persistent across cache refreshes.

<a name="search-examples"></a>

### Search examples

([return to top](#top))
 
List all TV programmes (`--type=tv` is default):

    get_iplayer

By default, searching uses substring matches. For example, to list all TV programmes with names containing 'news':

    get_iplayer --type=tv news

The `--type=tv` option may be used explicitly as well.

List all radio programmes with names containing 'news':

    get_iplayer --type=radio news

List all TV programmes with names containing 'news', but hide programmes already recorded:

    get_iplayer --hide news

List all TV programmes with names containing 'bad news':

    get_iplayer "bad news"

Search terms containing white space must be enclosed in quotes.

List all TV programmes showing only `pid`, `name` and `episode` fields and using a custom format:

    get_iplayer --listformat="<pid>: <name>-<episode>"

Search all TV programmes for the word 'hello' in the `name` or `episode` fields:

    get_iplayer --fields=name,episode hello

This applies your search term against a space-delimited concatenation of the indicated fields in the order given (`<name> <episode>`). The other field that may be useful for searching is `desc`, the episode description.

Search all TV programmes for the word 'hello' in the `name`, `episode` or `desc` fields, with expanded output:

    get_iplayer --long hello

The `--long` option implicitly sets `--fields=name,episode,desc`.

Results can be filtered by channel/station. To list all TV programmes from channel 'BBC One':

    get_iplayer --channel="BBC One"

To exclude all TV programmes from CBBC and CBeebies:

    get_iplayer --exclude-channel="CBBC,CBeebies"

Channel filters also employ substring matching by default. For example:

    get_iplayer --type=radio --channel="6 Music"

can be used in lieu of:

    get_iplayer --type=radio --channel="BBC Radio 6 Music"

List all TV programmes added to the cache since 24 hours ago:

    get_iplayer --since=24

List all available radio channels:

    get_iplayer --list=channel --type=radio

List all programme metadata and available recording modes for programme with index number 123:

    get_iplayer --info 123

<a name="search-strings-regex"></a>

### Search strings as regular expressions

([return to top](#top))

Search strings are interpreted as [regular expressions](http://www.regular-expressions.info/quickstart.html). If you don't use any regular expression metacharacters in your search string, get_iplayer looks for a substring match. get_iplayer searches are case-insensitive.

For example, this search would find all TV programmes with 'east' anywhere in the name ("EastEnders", "East Midlands Today", "Minibeast Adventure", etc.):

    get_iplayer "east"

whereas this search would only find TV programmes with 'east' at the beginning of their names (^ anchors match to beginning of string), followed by a whitespace character (represented by \s), which would match "East Midlands Today", but not "EastEnders"):

    get_iplayer "^east\s"

Search strings for other fields are also interpreted as regular expressions. To search for programmes on Radio 4 but not on Radio 4 Extra, use a regular expression to anchor a match for the channel name to the end of the string:

    get_iplayer --type=radio --channel="Radio 4$"

To search for a programme whose complete name is a number, use a regular expression to anchor a match at the beginning of the string.  The regular expression differentiates the search string from an index number:

    get_iplayer "^2012"

On the command line, always quote search strings containing regular expressions.

<a name="recording"></a>

## Recording

**[Click Here for All Recording Options](manage#recording-options)** ([return to top](#top))

**NOTE: get_iplayer does not support downloading news/sport videos, other embedded media, archive sites, special collections, educational material, programme clips or any content other than whole episodes of programmes broadcast on BBC linear services within the previous 30 days, plus episodes of BBC Three programmes posted within the same period. It may be possible to download other content directly via PID or URL (see below), but such use is not supported.**

In its simplest form, recording only requires you to add `--get` to your search command searches to record the matching programmes. You can also record single programs by PID or URL (see below).

Record TV programme number 123 (index number from search results):

    get_iplayer --get 123

Record radio programme number 10123 (index number from search results):

    get_iplayer --get 10123

Record TV programme number 123 and save in `/home/user/TV-files/`:

    get_iplayer --get 123 --output "/home/user/TV-files/"

Record radio programme number 10123 and TV programme number 324:

    get_iplayer --get 10123 324

Record all radio programmes with  "Bells on Sunday" in name:

    get_iplayer --type=radio --get "Bells on Sunday"

Record all TV programmes with "blue peter" in name:

    get_iplayer --get "blue peter"

Record all TV programmes with "blue peter" in the title, plus programme index 123:

    get_iplayer --get "blue peter" 123

Record all programmes with 'hello' in the name, episode or description:

    get_iplayer --long --get hello

<a name="recording-url"></a>

### Recording with episode URL

([return to top](#top))
 
If you cannot find a programme in get_iplayer search results, but it is available on the iPlayer site or iPlayer Radio site, you can download it directly using its episode URL (or episode PID - see below). The episode URL is the URL of the web page containing the media player for the specific episode of interest. In other words, it is the web page where you can actually play your programme.

Record a radio programme using its episode URL on the iPlayer Radio site:

    get_iplayer "http://www.bbc.co.uk/programmes/b07hfwrr"

Record a TV programme using its episode URL on the iPlayer site:

    get_iplayer "http://www.bbc.co.uk/iplayer/episode/b01sc0wf/Doctors_Series_15_Perfect/"

get_iplayer detects that you have provided a URL, but you may also use the more explicit form with `--url`:

    get_iplayer --url="http://www.bbc.co.uk/programmes/b07hfwrr"

You can record multiple URLs:

    get_iplayer --url="http://www.bbc.co.uk/programmes/b07hfwrr" --url="http://www.bbc.co.uk/programmes/b07hfwxx"

<a name="recording-pid"></a>

### Recording with episode PID

([return to top](#top))

See [BBC Programme Identifier](https://en.wikipedia.org/wiki/BBC_Programme_Identifier) for a description of PIDs.
    
You simply extract the PID from a programme's episode URL (see above):

	get_iplayer --pid=b07hfwrr
	get_iplayer --pid=b01sc0wf

You do not need to use `--get` with `--pid`.

There are several ways to download multiple PIDs.  For programmes from the last 30 days catalogued in the local index cache, you can explicitly match against the `pid` field (ignored by default) in the cache:

    get_iplayer --get --fields=pid b012h9yn b012hbg5

or you can use the `pid:` prefix to denote that your search terms are PIDs:

    get_iplayer --get pid:b012h9yn pid:b012hbg5

You can also bypass the index cache and record multiple PIDs with the `--pid` option:

Comma-separated list

    get_iplayer --pid=012h9yn,b012hbg5

Multiple `--pid` options

    get_iplayer --pid=b012h9yn --pid=b012hbg5

<a name="recording-force"></a>

### Re-recording a programme

([return to top](#top))
 
When a programme is successfully recorded, it is logged in the `download_history` file in get_iplayer's profile directory (`$HOME/.get_iplayer/options` or `%USERPROFILE%\.get_iplayer\options` in Windows). If a programme is in the download history it cannot be re-downloaded unless you explicitly use the `--force` option, e.g.:

    get_iplayer --pid=b01sc0wf --force

If an output file with exactly the same name already exists, `--force` will not overwrite it. You must also add the `--overwrite` option:

    get_iplayer --pid b01sc0wf --force --overwrite

Exercise caution when overwriting files.

<a name="recording-versions"></a>

### Recording alternate versions

([return to top](#top))
 
A single iPlayer programme episode may be available in several versions. For example, some TV programmes may be available with and without signing or audio description. Some programmes may be available in "original" and "editorial" versions, with the latter being edited after transmission. Some radio programmes may be available in "original" and "podcast" versions, with the latter having music clips removed or other edits made for podcast distribution. Use the `--versions` options to indicate the version you wish to download.

Download a TV programme with audio description, with no download if a version with audio description is not available:

    get_iplayer --get 123 --versions=audiodescribed

Download a TV programme with signing, with no download if a version with signing is not available:

    get_iplayer --get 123 --versions=signed

Multiple versions may be specified as a comma-delimited list, with values being processed from left to right. get_iplayer will attempt to download the first version found.  

Download a TV programme without audio description if a version *with* audio description is not available

    get_iplayer --get 123 --versions=audiodescribed,default

where "default" is used to indicate the first available version without audio description.

Download the "original" version of a radio programme, but use the "editorial" version if the "original" version is not available:

    get_iplayer --get 12345 --versions=original,editorial

Download the "podcast" version of a radio programme, but use the "original" version if the "podcast" version is not available:

    get_iplayer --get 12345 --versions=podcast,original

Unless you require TV programmes with audio description or signing, you are unlikely to need `--versions`. The default version determined by get_iplayer is nearly always what you want.

You can discover what versions of a programme are available by using the `--info` option:

    get_iplayer --info 123 

<a name="recording-recursive"></a>

### Recursive (series/brand) recording

([return to top](#top))

PIDs can also reference brands or series as well as individual programme episodes. You can find the relevant PID in the brand/series home page URL. For example, the brand home page for Casualty is:

<http://www.bbc.co.uk/programmes/b006m8wd>

so the brand PID is 'b006m8wd'. The brand home page can usually be accessed via the "Programme website" link on iPlayer episode pages for TV programmes or the "Home" link on iPlayer Radio episode pages for radio programmes.

get_iplayer can use brand/series PIDs to recursively download all episodes in the brand or series: 

    get_iplayer --pid=b006m8wd --pid-recursive

The value for `--pid` is the brand/series PID and `--pid-recursive` instructs get_iplayer to examine the brand/series metadata to pick out the associated episode PIDs and download them. If you are using a brand PID, be aware that programme clips will not be downloaded.

Recursive recording of a brand/series will first print a list of the enclosed series/episodes. If you don't want to record the entire brand and cannot find a home page for a particular series, run the recursive recording in test mode:

    get_iplayer --pid=b006m8wd --pid-recursive --test

Type Ctrl+C to stop get_iplayer after the list of series and episodes has been printed. You can then pick out the PID for the desired series and use it with `--pid-recursive`

**NOTE**: Recursive recording is crude and often unreliable. The metadata that get_iplayer relies upon for recursive recording may be incomplete or incorrect or absent, so not all brands/series can be recorded with `--pid-recursive`. You may also find many episodes listed in a brand/series are no longer available, but get_iplayer will attempt to process them anyway.

<a name="recording-modes"></a>

### Recording specific media streams or configuring maximum recording quality

([return to top](#top))

iPlayer programmes are streamed in several formats and quality levels.  However, you can also pick specific media streams or maximum quality levels for recording. See [Recording Quality](modes) for details.

With default settings, get_iplayer will download the best quality stream for your programme. "Best" means "largest video size" for TV programmes and "highest audio bit rate" for radio programmes. However, you may prefer to use lower quality streams to save bandwidth and disk space. For example, HD TV downloaded with default settings requires 1GB+ per hour of video, so if that is too much for your needs you may wish to configure get_iplayer to restrict the maximum quality of downloads. See [Configuring maximum recording quality](modes#config-quality) in [Recording Quality](modes) for information. 

<a name="searching-the-future-programme-schedule"></a>

## Searching the Future Programme Schedule

**[Click Here for All Search Options](manpage#search-options)** ([return to top](#top))

It is possible to index, search and queue recordings for specific programmes that have not yet been made available. This is currently only available for BBC TV and radio programmes up to 14 days in advance. Note that some of the programmes in the BBC schedules are never released on iPlayer and therefore will never get recorded even if you can find them in the search results. Note that indexing can take quite a bit longer with `--refresh-future` specified.

Refresh the cache with future schedules (e.g. for TV). You must do this otherwise you will not be able to search for future programmes:

    get_iplayer --refresh-future --refresh

Save the refreshing of future programmes into your default settings (a good idea if you want the above to be automatic):

    get_iplayer --add-prefs --refresh-future

To search for a programme additionally in the future just use any of the usual search commands but adding --future:

    get_iplayer "Eastenders" --future

You cannot record a programme in the future but you can queue it in the PVR for recording when it becomes available (if at all). In this example the index of the search results for a future episode of Eastenders was '123′:

    get_iplayer --pvr-queue 123

<a name="searching-the-recording-history"></a>

## Searching the Recording History

**[Click Here for All Search Options](manpage#search-options)** ([return to top](#top))

The recording history is a text database of the programmes you have recorded since you started using get_iplayer. Its primary purpose is to prevent get_iplayer from downloading the same programme more than once. You can search the recordings history much like the normal programme types.

Search for "Doctor Who" in the history

    get_iplayer --history "Doctor Who""

Show detailed programme metadata for all recorded programmes matching “Doctor Who” in the history

    get_iplayer --history "Doctor Who" --info

Download thumbnails for all recorded programmes matching “Doctor Who” in the history

    get_iplayer --history "Doctor Who" --thumbnailonly

Download thumbnails for all recorded programmes matching “Doctor Who” in the history and where the media file hasn't been deleted.

    get_iplayer --history "Doctor Who" --thumbnailonly --skipdeleted

<a name="indexing-and-caching-features"></a>

## Indexing and Caching Features

**[Click Here for All Config Options](manpage#config-options)** ([return to top](#top))

get_iplayer maintains a local cache of programme data indexed from BBC schedules. This is used for searching and support of PVR functionality. Key points to remember:

- Indexing only covers programmes scheduled for broadcast on BBC linear services. BBC Three, iPlayer exclusives and red button programmes are not indexed.
- **get_iplayer does NOT index 30 days of programme listings every time the cache is updated** - it indexes no further back than the beginning of the previous calendar week. This means that you must update your cache each calendar week for a month after installation in order to build up a full 30 days of programme data. From then on, the 30-day buffer should be maintained as long as you update the cache at least once per calendar week.
- All programmes will be retained in the cache for 30 days even if they should expire sooner (availability information is not available from schedule pages). This means that unavailable programmes will appear in search results. Many of these are ephemeral programmes such as newscasts and weather forecasts, but some unavailable entertainment programmes and films will also be returned in search results.
- No programme is retained in the cache for longer than 30 days, regardless of how long it is available from the iPlayer site.
- Whenever a cache file is updated, the previous version is now saved in your profile directory with `.old` appended to the file name. If you encounter any problems, you can restore the previous cache file by copying the `.old` backup over the current version.

#### Programme types

By default, get_iplayer only indexes and searches for TV programmes. You can configure it to index and search both TV and radio programmes with:

    get_iplayer --prefs-add --type=tv,radio

Or just radio programmes:

    get_iplayer --prefs-add --type=radio

#### Cache update period

The programme index cache is automatically updated the first time you run get_iplayer in any calendar week. There is typically no need to refresh it again during that week. However, you can use the `--refresh-limit` option with `--refresh` to force programme indexing to include.

Refresh the TV programme cache (or whatever you have defined for `--type` in preferences:

    get_iplayer --refresh

Refresh the TV and radio programme caches:

    get_iplayer --refresh --type=tv,radio

Alternative syntax to refresh the TV and radio caches:

    get_iplayer --refresh --type=all

Normal cache updates will only incorporate programme schedules for the current calendar week unless you didn't update during the previous calendar week, in which case it will be included as well. There is typically never any value in re-indexing programme schedules from the previous week. However, you can use an appropriate value for the `--refresh-limit` option with `--refresh` to force programme indexing to include a previous week.

#### Cache update frequency

From v3.00, the `--expiry` option no longer controls the frequency of cache updates. As noted above, the cache is only actually updated once per calendar week. However, the `--expiry` option is still used for checking the cache timestamp, which ultimately triggers the weekly update. That means you can configure get_iplayer to temporarily prevent cache updates by setting  `--expiry` to a very large value.

Suppress automatic cache update by setting `--expiry` to a huge number:

    get_iplayer --get 123 --expiry=99999999

<a name="indexing-filtering-channels"></a>

### Filtering channels for indexing

From v3.00, programme indexing is a very slow process. You can greatly speed up indexing by configuring get_iplayer to ignore channels that are not of interest. Examples:

Exclude kiddie channels, but index all others:

    get_iplayer --prefs-add --refresh-exclude="CBBC,CBeebies"

Index only kiddie channels:

    get_iplayer --prefs-add --refresh-include="CBBC,CBeebies"

Index only Radio 4 and Radio 4 Extra (assumes `--type` in preferences includes "radio"). The string "Radio 4" will match both channels:

    get_iplayer --prefs-add --refresh-include="Radio 4"

Index only Radio 4 (assumes `--type` in preferences includes "radio"). The regular expression "Radio 4$" will match only Radio 4:

    get_iplayer --prefs-add --refresh-include="Radio 4$"

You can also exclude/include channels by group. There are three groups for both TV and radio: "national", "regional" and "local". The contents of the groups can be found [here](#channel-groups). Examples:

Except for short-lived local news bulletins, there are very few unique programmes on local BBC One variants. They can be ignored with:

    get_iplayer --prefs-add --refresh-exclude-groups-tv="local"

If you are not interested in programmes on any local radio stations, they can be excluded with:

    get_iplayer --prefs-add --refresh-exclude-groups-radio="local"

There is also a combined syntax to exclude the same group(s) for both TV and radio:

    get_iplayer --prefs-add --refresh-exclude-groups="local"

Exclusion/inclusion of individual channels can layered onto group exclusions/inclusions. Examples:

To exclude all regional and local TV channels as well kiddie channels:

    get_iplayer --prefs-add --refresh-exclude-groups-tv="regional,local" --refresh-exclude="CBBC,CBeebies"

To exclude all regional and local radio stations as well as news/talk radio:

    get_iplayer --prefs-add --refresh-exclude-groups-radio="regional,local" --refresh-exclude="Radio 5 live,World Service"

To exclude all regional and local TV channels except BBC Two England and BBC One London:

    get_iplayer --prefs-add --refresh-exclude-groups-tv="regional,local" --refresh-include="BBC Two England,BBC One London"

To exclude all regional and local radio stations except Radio Scotland and Radio Kent:

    get_iplayer --prefs-add --refresh-exclude-groups-radio="regional,local" --refresh-include="Radio Scotland,Radio Kent"

<a name="using-a-web-proxy"></a>

## Using a Web Proxy

**[Click Here for All Recording Options](manpage#recording-options)** ([return to top](#top))

If you are behind a web proxy you can use the following to specify it:

    get_iplayer --proxy=http://[username:password@]<server:<port

To make only the metadata web requests go through the proxy add the `--partial-proxy` option.

<a name="saving-settings"></a>
<a name="setting-preferencess"></a>

## Setting Preferences

**[Click Here for All Config Options](manpage#config-options)** ([return to top](#top))

Default user preferences can be added, removed or changed as follows:

Save or update proxy settings and verbose mode as user defaults in get_iplayer profile directory (`$HOME/.get_iplayer/options` or `%USERPROFILE%\.get_iplayer\options` in Windows):

    get_iplayer --prefs-add --verbose --proxy=http://proxy.domain.com:3128

See below for options file format.

Additionally save programme type settings (this will only update the specified options - existing options will be retained):

    get_iplayer --prefs-add --type=radio,tv

Change your default file prefix:

    get_iplayer --prefs-add --file-prefix="<name> - <dldate> <pid> <version>"

Change your default output directory:

    get_iplayer --prefs-add --output="/home/user/get_iplayer"

Always create subdirectories in output directory and retain whitespace in file names:

    get_iplayer --prefs-add --subdir --whitespace

Set default recording qualities:

    get_iplayer --prefs-add --tvmode=best --radiomode=better

Remove a boolean option from those saved (e.g. --subdir):

    get_iplayer --prefs-del --subdir

Remove a string-valued option from those saved (e.g. --tvmode):

    get_iplayer --prefs-del --tvmode=best

You don't necessarily need to know the existing string value. A placeholder string will do:

    get_iplayer --prefs-del --tvmode=X

Show all saved default options:

    get_iplayer --prefs-show

Completely clear all saved default options:

    get_iplayer --prefs-clear

System-wide defaults can be added to `/etc/get_iplayer/options` on Unix/macOS and `%ALLUSERSPROFILE%\get_iplayer\options` in Windows. The format is as follows:

    <option key> <option value>

The key and value are separated by a space. The option key is the option name with hyphens removed (except for `--tag-xxx` options, where hyphens are replaced by underscores).  For example, `--file-prefix` becomes `fileprefix` and `--tag-utf8` becomes `tag_utf8`.  Boolean options (those that do not take an argument) have a value in the options file of 0 (off) or 1 (on). Example entries:

    output /path/for/output
    fileprefix <name>-<episode>
    raw 1

<a name="option-presets-and-shortcuts"></a>

## Option Presets and Shortcuts

**[Click Here for All Config Options](manpage#config-options)** ([return to top](#top))

User-defined groups of options can be added, removed or changed as presets. Preset files have the same format as the user settings files (see above).

Save or update several options in the preset named 'my\_preset' (saved in `~/.get_iplayer/presets/my_preset` or `%USERPROFILE%\.get_iplayer\presets\my_preset` in Windows):

    get_iplayer --preset=my_preset --prefs-add --hide --since=24

Additionally save programme type for preset named 'my\_preset' (this will only update the specified preset - existing preset options will be retained):

    get_iplayer --preset=my_preset --prefs-add --type=radio,tv

[Custom commands](#custom-commands) can be saved in presets:

Unix/macOS

    get_iplayer --preset=mp3_320k --prefs-add --command-radio='ffmpeg -i "<filename>" -c:v copy -c:a libmp3lame -ab 320k -y "<dir>/<fileprefix>.mp3"'

Windows

    get_iplayer --preset=mp3_320k --prefs-add --command-radio="ffmpeg -i \""<filename>"\" -c:v copy -c:a libmp3lame -ab 320k -id3v2_version 3 -write_id3v1 1 -y \""<dir>/<fileprefix>.mp3"\""

Remove a specific option from those saved in the preset named 'my\_preset' (e.g. `--since=24`):

    get_iplayer --preset=my_preset --prefs-del --since=24

Show all saved options in preset named 'my\_preset':

    get_iplayer --preset=my_preset --prefs-show

Completely clear all saved options in preset named 'my\_preset':

    get_iplayer --preset=my_preset --prefs-clear

Use the preset named 'my\_preset' to search for programmes with names containing 'news':

    get_iplayer --preset=my_preset news

Here is a more useful example: a preset that shows me the BBC iPlayer TV programmes added to my cache in the last 24hrs, hides ones I've already downloaded, and exclude some channels.

    get_iplayer --prefs-add --preset=last24 --type=tv --since=24 --hide --versionlist=default --exclude-channel=alba,cbbc,cbeebies,parliament

Now, to run the preset at any time simply type:

    get_iplayer --preset=last24

<a name="subtitles"></a>

## Subtitles

**[Click Here for All Recording Options](manpage#recording-options)** ([return to top](#top))

Record programme number 123 with subtitles (if available):

    get_iplayer --subtitles --get 123

A subtitle delay can be inserted (specified in milliseconds, here 5 secs):

    get_iplayer --subtitles --suboffset 5000 --get 123

(Re)download subtitles only (if available):

    get_iplayer --subtitles-only --get 123

get_iplayer automatically converts subtitles to [SRT (SubRip text)](https://en.wikipedia.org/wiki/SubRip) format. You can retain the raw [TTML (Timed Text Markup Language)](https://en.wikipedia.org/wiki/Timed_Text_Markup_Language) file with `--subsraw`:

    get_iplayer --subtitles --subsraw --get 123

The TTML file will have a `.ttxt` extension.

#### Subtitle colours (or not)

get_iplayer places `<font>` tags in SRT output to retain the subtitle colours in the TTML original. If your media player cannot use `<font>` tags in SRT files, or you don't like colour subtitles, you can configure get_iplayer to always produce monochrome subtitles with:

    get_iplayer --prefs-add --subs-mono

<a name="subtitles-fail"></a>

### When subtitles fail

If you receive error messages begining with "XPath error", or other similarly cryptic errors, it means the XML processing of subtitle files has failed due to some unanticipated XML content. If that happens, configure get_iplayer to revert to its old subtitle processing code (which is not reliant on XML processing):

    get_iplayer --prefs-add --subsfmt=default

<a name="more-programme-information"></a>

## More Programme Information

**[Click Here for All Display Options](manpage#display-options)** ([return to top](#top))

### Programme Detailed Stream Information

Display the Various stream URLs for programme index 123:

    get_iplayer --streaminfo 123

### Full Program Information Display

Display the programme metadata for index 123:

    get_iplayer --info 123

Display the programme metadata for PID b012hbg5:

    get_iplayer --info --pid=b012hbg5

### Metadata Files

The programme metadata can be additionally downloaded using the `--metadata=generic` option..

Save the metadata after a successful download into an xml file:

    get_iplayer --metadata=generic --get 123

Save **only** the metadata for a programme into an xml file (but don't record the programme). This is useful if you forgot to download the metadata when recording.

    get_iplayer --metadata-only --metadata=generic 123

### Thumbnail

 A programme thumbnail can be automatically downloaded using the `--thumbnail` option.

    get_iplayer --thumbnail --get 123

Save **only** the thumbnail(s) for a programme (but don't record the programme). This is useful if you forgot to get the thumbnail when recording.

    get_iplayer --thumbnail-only 123

### Update Your Entire Recording Collection with Thumbnails, Metadata and Subtitles

As long as your programmes remain in the directory they were originally recorded into you can retrospectively download the thumbnail, metadata or subtitles of the shows in your recordings history, provided that the resources are still available from the iPlayer site.

Get all thumbnails for files that still exist (in this case for programmes matching 'Doctor Who'):

    get_iplayer --thumbnail-only --history --skipdeleted "Doctor Who"

Get all the metadata files (in generic format) for files that still exist:

    get_iplayer --metadata-only --metadata=generic --history --skipdeleted

Get all subtitles for files that still exist (Note that you can only get subs if the programme is still available on iPlayer):

    get_iplayer --subtitles-only --history --skipdeleted

<a name="filenames-and-directories"></a>

## Filenames and Directories

**[Click Here for All Output Options](manpage#output-options)** ([return to top](#top))

### Recording to Specific Directories

Use a specific directory for all programmes recorded:

    get_iplayer --get 123 --output="/home/user/recordings/"

Override the above for all radio (or TV) programmes recorded:

    get_iplayer --get 12345 --outputradio="/home/user/recordings-radio/"
    get_iplayer --get 123 --outputtv="/home/user/recordings-tv/"

### Subdirectories

Use a subdirectory for each programme name:

    get_iplayer --get 123 --subdir 

Create a custom subdirectory format with [substitution parameters](#substitution-parameters):

    get_iplayer --get 123 --subdir --subdir-format="<nameshort>-<seriesnum>"

### Filenames

Create a custom filename prefix format with [substitution parameters](#substitution-parameters):

    get_iplayer --get 123 --file-prefix="<name> - <episode> <pid> <version>"

(This is the default file prefix)

Use the download date instead of episode name:

    get_iplayer --get 123 --file-prefix="<name> - <dldate> <pid> <version>"

Use an abbreviated format with first broadcast date instead of episode name:

    get_iplayer --get 123 --file-prefix="<name> - <firstbcastdate>"

### Valid Characters

All filenames and subdirectories are converted to ASCII-only with most punctuation removed. However, you can specify that whitespace be allowed (by default it is converted to '\_'):

    get_iplayer --get 123 --whitespace

### Conditional separators

If a substitution parameter has a separator as a prefix inside the left angle bracket, the prefix will be omitted if the associated parameter value is empty:

Use a filename format that is friendly to Kodi scrapers:

    get_iplayer --get 123 --fileprefix="<nameshort><.senum><.episodeshort>"

This would produce a file prefix like "Dancing_on_the_Edge.s01e01.Episode_1" for TV series episode, but just "The_Painted_Veil" for a film.

Use whitespace in Kodi-friendly filename:

    get_iplayer --get 123 --fileprefix="<nameshort><.senum><.episodeshort>" --whitespace

This would produce a file prefix like "Dancing on the Edge.s01e01.Episode 1" for TV series episode, but just "The Painted Veil" for a film.

**NOTE:** This separator syntax is only useful with `<senum>` and `<episodeshort>` since all other metadata fields will almost always be populated.  The new syntax was implemented primarily to make it easier (along with the `--whitespace` option, if desired) to create output file names compatible with Kodi scrapers.

### Dates in Episode Names

Some programmes (EastEnders, for example) have episode names that contain only the date of broadcast in UK short format: dd/mm/yyyy.  The date will be interpolated into the name of the output file as yyyy-mm-dd.

### Zero-padding in `<episodenum>` and `<seriesnum>`

In `--fileprefix` or `--subdir-format`, you can now use parameters in the form `<00episodenum>` or `<00seriesnum>` to produce values padded with zeroes. Padded string width is determined by number of zeroes, so the above would pad "5" to "05". If you are also using an optional prefix character, it must come before the padding indicator, e.g., `<.00episodenum>`.  Zero-padding is supported in get_iplayer 2.86+.

<a name="pvr-usage"></a>

## PVR Usage

**[Click Here for All PVR Options](manpage#pvr-options)** ([return to top](#top))

The PVR functionality allows you to record any number of iPlayer programmes using any combination of search terms that you would normally run on the command line. The PVR searches are saved in `$HOME/.get_iplayer/pvr/` or `%USERPROFILE%\.get_iplayer\pvr\` in Windows.

You can add, delete and list the PVR searches. This feature allows you to run multiple batch recordings from a scheduler such as Unix cron (and possibly the Windows scheduler). A tutorial is on how to set up and use the PVR with cron is **[here](pvrcron)**.

Add a new PVR search for a specific programme (i.e. 'series link'):

    get_iplayer --pvr-add=Top_Gear "Top Gear"

Add a new PVR search for a specific programme with lower recording quality:

    get_iplayer --pvr-add=Top_Gear "Top Gear" --tvmode=good

Add a new PVR search for a specific radio programme with lower recording quality:

    get_iplayer --pvr-add=Doctor_Who_Radio "Doctor Who" --type=radio --radiomode=good

Add a new one-off recording PVR search. This will effectively queue the programmes for recording and delete the PVR search after completion:

    get_iplayer --pvr-queue 123 231 32 "Blue Peter"

Add a new one-off recording PVR search for a specific PID:

    get_iplayer --pvr-queue --pid=b01a2b3c

List the PVR searches already added:

    get_iplayer --pvr-list

Remove a PVR search:

    get_iplayer --pvr-del=Top_Gear

Disable a PVR search:

    get_iplayer --pvr-disable=Top_Gear

Re-enable a PVR search:

    get_iplayer --pvr-enable=Top_Gear

Run the PVR (this really should be added to a scheduler such as cron):

    get_iplayer --pvr

<a name="scheduling-the-pvr"></a>

## Scheduling the PVR

**[Click Here for All PVR Options](manpage#pvr-options)** ([return to top](#top))

### Unix/macOS

Add this line to add to user's crontab (use `crontab -e` to edit) - this will run all of the PVR jobs every hour:

    0 * * * * /path/to/get_iplayer --pvr --quiet 2>> /tmp/get_iplayer.log

Optionally, to notify by email when programmes have been recorded, add this to the top of your crontab (this will take the stdout from the cron job and send it to the specified email address):

    MAILTO=me@mydomain.com

Or, run the PVR Scheduler from the command line. This will fire off the PVR every hour as long as the command is running:

    get_iplayer --pvrscheduler 3600

### Windows

With the latest installer there will be an entry in the Start menu to 'Run PVR Scheduler Now'. This will start a command window which will fire off the PVR every 4 hours. Alternatively if, you wish to use the Windows Scheduler see [this guide](http://www.beebotron.org/helper_get_iplayer_help.php) for full instructions.

<a name="external-programs"></a>

## External Programs

**[Click Here for All External Program Options](manpage#external-program-options)** ([return to top](#top))

Several external programs can be used by get_iplayer. The required programs for each mode and type are listed **[here](modes#external-programs)**. The following options are used to specify the exact path so that get_iplayer knows where they are. If they are already in $PATH then there is no need to specify them:

    --atomicparsley
    --ffmpeg

For example, to save the ffmpeg location to your default settings in Windows (you don't need to do this if you use the get_iplayer installer):

    get_iplayer --prefs-add --ffmpeg="C:\Program Files\ffmpeg\ffmpeg.exe"

To save the ffmpeg location to your default settings in Unix/macOS (you don't need to do this if ffmpeg is in $PATH):

    get_iplayer --prefs-add --ffmpeg="/usr/local/bin/ffmpeg"

<a name="metadata-tagging"></a>

## Metadata Tagging

**[Click Here for All Metadata Tagging Options](manpage#tagging-options)** ([return to top](#top))

get_iplayer adds metadata tags to output files in MP4 and M4A format.  Details on metadata tagging can be found in **[this page](tagging)**.

<a name="metadata-retagging"></a>

### Re-tagging files

Metadata tags can be added (or re-added) to existing files with the `--tag-only` option. Use `--pid` to identify the programme whose metadata is to be used and `--tag-only-filename` to identify the file to modify.

    get_iplayer --pid=b08h31x5 --tag-only --tag-only-filename="Weather_for_the_Week_Ahead_-_2017-03-13_b08h31x5_original.mp4"

<a name="custom-commands"></a>

## Custom Commands

**[Click Here for All Output Options](manpage#output-options)** ([return to top](#top))

### get_iplayer NO LONGER SUPPORTS CONVERTING FILES TO CUSTOM FORMATS
### THE EXAMPLES GIVEN BELOW ARE NOT SUPPORTED IN ANY WAY
### DO NOT ASK FOR HELP IF YOU DO NOT UNDERSTAND THEM
### YOU ARE RESPONSIBLE FOR YOUR OWN FILE CONVERSIONS AND OTHER CUSTOM COMMANDS

Use `--command` to run a custom user command using [substitution parameters](#substitution-parameters) after a successful recording of a TV or radio programme. Use  `--command-tv` or  `--command-radio` (which override `--command`) for TV or radio programmes, respectively

* Only one `--command{-tv,-radio}` option may be specified, but it can execute multiple commands though the use of command separators and conditional operators appropriate to your command shell. You can also use shell scripts or batch files.
* Custom commands may be added to preferences, presets and pvr jobs for ease of reuse. 
* You will find it helpful to first work out the syntax of your custom commands at a command prompt before using `--command{-tv,-radio}`. 

### Radio Examples

<a name="aactomp3"></a>

### Convert radio programmes to MP3

Examples of using custom commands to convert radio programmes to MP3 can be found **[here](aactomp3)**.

### TV Examples

Ignore `--get 123` in the following examples. It is merely a placeholder for whatever options you may be using to download programmes.

### Remux TV programme into an MKV file:

Unix/macOS:

	get_iplayer --get 123 --command-tv='ffmpeg -i "<filename>" -c:v copy -c:a copy  -y "<dir>/<fileprefix>.mkv"'

Windows:

	get_iplayer --get 123 --command-tv="ffmpeg -i \""<filename>"\" -c:v copy -c:a copy  -y \""<dir>/<fileprefix>.mkv"\""

You can remux to an AVI file by changing `.mkv` to `.avi` in the commands above.

### Create a preset named `mp4tomkv` that can be used to remux TV programmes into MKV files by setting `--command-tv` in preset:

Unix/macOS:

	get_iplayer --prefs-add --preset=mp4tomkv --command-tv='ffmpeg -i "<filename>" -c:v copy -c:a copy -y "<dir>/<fileprefix>.mkv"'

Windows:

	get_iplayer --prefs-add --preset=mp4tomkv --command-tv="ffmpeg -i \""<filename>"\" -c:v copy -c:a copy -y \""<dir>/<fileprefix>.mkv"\""

Use the preset with recording commands. Examples:

    get_iplayer --get 123 --preset=mp4tomkv
    get_iplayer --pvr-add myshow --preset=mp4tomkv "^My Show$"

### Always remux every TV programme into an MKV file by setting `--command-tv` in preferences:

Unix/macOS:

	get_iplayer --prefs-add --command-tv='ffmpeg -i "<filename>" -c:v copy -c:a copy -y "<dir>/<fileprefix>.mkv"'

Windows:

	get_iplayer --prefs-add --command-tv="ffmpeg -i \""<filename>"\" -c:v copy -c:a copy -y \""<dir>/<fileprefix>.mkv"\""

Remember to override `--command-tv` on the command line if you want to do something different with your TV programmes.

**NOTE:** When you set `--command-tv` in preferences, it will also be applied to downloads in the Web PVR Manager.

### Remux TV programmes into AVI files:

Use the instructions above for MKV and change `mkv` to `avi`.

### Remux raw MPEG-DASH TV download into an MKV file:

Raw MPEG-DASH TV downloads consist of two files (one for audio, one for video), so a slightly different ffmpeg command is required to combine the two files during remuxing.

Unix/macOS:

	get_iplayer --get 123 --tvmode=dvf --raw --command-tv='ffmpeg -i "<rawvideo>" -i "<rawaudio>" -c:v copy -c:a copy -y "<dir>/<fileprefix>.mkv"'

Windows:

	get_iplayer --get 123 --tvmode=dvf --raw --command-tv="ffmpeg -i \""<rawvideo>"\" -i \""<rawaudio>"\" -c:v copy -c:a copy -y \""<dir>/<fileprefix>.mkv"\""

### Remux raw MPEG-DASH TV download into an AVI file:

The "h264_mp4toannexb" video filter must be used when remuxing a raw MPEG-DASH TV download to an AVI file.

Unix/macOS:

	get_iplayer --get 123 --tvmode=dvf --raw --command-tv='ffmpeg -i "<rawvideo>" -i "<rawaudio>" -c:v copy -c:a copy -bsf:v h264_mp4toannexb -y "<dir>/<fileprefix>.avi"'

Windows:

	get_iplayer --get 123 --tvmode=dvf --raw --command-tv="ffmpeg -i \""<rawvideo>"\" -i \""<rawaudio>"\" -c:v copy -c:a copy -bsf:v h264_mp4toannexb -y \""<dir>/<fileprefix>.avi"\""

### Metadata Examples

### Create a Kodi `.nfo` file for a TV or radio programme:

You can use [XSLT](https://en.wikipedia.org/wiki/XSLT) to transform the XML metadata file for a programme into a `.nfo` file.

Unix/macOS (with [xsltproc](http://xmlsoft.org/XSLT/xsltproc2.html)):

    get_iplayer --get 123 --metadata=generic --command='xsltproc --output "<dir>/<fileprefix>.nfo" "/path/to/nfo.xsl" "<dir>/<fileprefix>.xml"'

Windows (with [xsltproc](http://xmlsoft.org/XSLT/xsltproc2.html)):

    get_iplayer --get 123 --metadata=generic --command="xsltproc --output \""<dir>/<fileprefix>".nfo\" \"c:\path\to\nfo.xsl\" \""<dir>/<fileprefix>".xml\""

Windows (with [xmlstarlet](http://xmlstar.sourceforge.net)):

    get_iplayer --get 123 --metadata=generic --command="xml tr \"c:\path\to\nfo.xsl\" \""<dir>/<fileprefix>".xml\" > \""<dir>/<fileprefix>".nfo\""

where `nfo.xsl` is:

    <?xml version="1.0"?>
    <xsl:stylesheet version="1.0"
        xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
        xmlns:gip="http://linuxcentre.net/xmlstuff/get_iplayer"
        exclude-result-prefixes="gip">
    <xsl:template match="gip:program_meta_data">
    <episodedetails>
        <aired><xsl:value-of select="gip:firstbcastdate"/></aired>
        <episode><xsl:value-of select="gip:episodenum"/></episode>
        <genre><xsl:value-of select="gip:category"/></genre>
        <id><xsl:value-of select="gip:pid"/></id>
        <plot><xsl:value-of select="gip:desclong"/></plot>
        <season><xsl:value-of select="gip:seriesnum"/></season>
        <studio><xsl:value-of select="gip:channel"/></studio>
        <title><xsl:value-of select="gip:episodeshort"/></title>
        <thumb><xsl:value-of select="gip:thumbnail"/></thumb>
    </episodedetails>
    </xsl:template>
    </xsl:stylesheet>

<a name="substitution-parameters"></a>

## Substitution Parameters

([return to top](#top))

The following substitution parameters are available to certain options such as `--command` and `--fileprefix`. They are expanded into the corresponding values for the current programme begin recorded. Preview the values for a specific programme with `--info`.

    <available>      = date/time made available (ISO8601 format)
    <brand>          = programme brand title
    <channel>        = programme channel
    <desc>           = brief description
    <desclong>       = long description
    <descmedium>     = medium description
    <descshort>      = short description
    <dir>            = directory of recorded file
    <dldate>         = date when the file was obtained in YYYY-MM-DD format
    <dltime>         = time when the file was obtained in HH:MM:SS format
    <duration>       = programme duration in seconds
    <episode>        = episode title (incl. episode number)
    <episodenum>     = episode number
    <episodepart>    = letter denoting part of multi-part episode
    <episodeshort>   = episode title with episode number stripped
    <expires>        = time when programme will expire (epoch format)
    <ext>            = filename extension of recorded file
    <filename>       = filename of recorded file
    <filepart>       = filename of partially recorded file
    <fileprefix>     = filename prefix of recorded file
    <firstbcast>     = date and time when programme was first broadcast
    <firstbcastdate> = date portion of <firstbcast> in YYYY-MM-DD format
    <firstbcastrel>  = relative time when programme was first broadcast
    <index>          = index number (changes with every cache refresh)
    <longname>       = programme long name
    <mode>           = mode used to record programme
    <name>           = programme name
    <nameshort>      = programme name with series number stripped
    <pid>            = programme ID
    <player>         = programme URL
    <rawaudio>       = audio file produced with --raw from DASH TV streams
    <rawvideo>       = video file produced with --raw from DASH TV streams
    <runtime>        = programme runtime in minutes
    <senum>          = series and episode numbers in s##e## format (may be absent)
    <series>         = series title (may be absent)
    <seriesnum>      = series number
    <thumbnail>      = programme thumbnail URL
    <timeadded>      = time when programme was added to cache (epoch format)
    <title>          = programme full title
    <type>           = programme type: tv, radio, etc.
    <version>        = selected version e.g 'signed'
    <versions>       = comma separated list of versions
    <web>            = series URL

<a name="channel-groups"></a>

## Channel Groups

([return to top](#top))

The contents of the "national", "regional" and "local" channel groups for TV and radio (used for [filtering channels in the programme index cache](#indexing-filtering-channels)) are shown below.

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
		BBC Radio Scotland FM
		BBC Radio Scotland MW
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