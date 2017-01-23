## get_iplayer Unix Manual Page

# Table of Contents

* [NAME](#name)

* [SYNOPSIS](#synopsis)

* [DESCRIPTION](#description)

* [OPTIONS](#options)

    * [Search Options](#search-options)

    * [Display Options](#display-options)

    * [Recording Options](#recording-options)

    * [Output Options](#output-options)

    * [PVR Options](#pvr-options)

    * [Config Options](#config-options)

    * [External Program Options](#external-program-options)

    * [Tagging Options](#tagging-options)

    * [Misc Options](#misc-options)

    * [Deprecated Options](#deprecated-options)

* [AUTHOR](#author)

* [COPYRIGHT NOTICE](#copyright-notice)

<a id="name"></a>

# NAME

get_iplayer - Stream Recording tool and PVR for BBC iPlayer

<a id="synopsis"></a>

# SYNOPSIS

get_iplayer [&lt;options&gt;] [&lt;regex|index&gt; ...]

get_iplayer --get [&lt;options&gt;] &lt;regex|index&gt; ...

get_iplayer &lt;url&gt; [--type=&lt;type&gt; &lt;options&gt;]

get_iplayer &lt;pid&gt; [--type=&lt;type&gt; &lt;options&gt;]

get_iplayer --refresh [--type=&lt;type&gt; &lt;options&gt;]

<a id="description"></a>

# DESCRIPTION

get_iplayer lists, searches and records BBC iPlayer TV and radio programmes.

get_iplayer has two modes: recording a complete programme for later playback, and as a Personal Video Recorder (PVR), subscribing to
search terms and recording programmes automatically.

If given no arguments, get_iplayer updates and displays the list of currently available TV programmes.
Use --type=radio for radio programmes Each available programme has an alphanumeric identifier (PID).

In PVR mode, get_iplayer can be called from cron to record programmes on a schedule.

<a id="options"></a>

# OPTIONS


<a id="search-options"></a>

## Search Options


**--available-since &lt;hours&gt;**
: Limit search to programmes that have become available in the last &lt;hours&gt; hours

**--before &lt;hours&gt;**
: Limit search to programmes added to the cache before &lt;hours&gt; hours ago

**--category &lt;string&gt;**
: Narrow search to matched categories (comma-separated regex list). Defaults to substring match. Only works with --history.

**--channel &lt;string&gt;**
: Narrow search to matched channel(s) (comma-separated regex list). Defaults to substring match.

**--exclude &lt;string&gt;**
: Narrow search to exclude matched programme names (comma-separated regex list). Defaults to substring match.

**--exclude-category &lt;string&gt;**
: Narrow search to exclude matched categories (comma-separated regex list). Defaults to substring match. Only works with --history.

**--exclude-channel &lt;string&gt;**
: Narrow search to exclude matched channel(s) (comma-separated regex list). Defaults to substring match.

**--expires-before &lt;hours&gt;**
: Limit search to programmes that will expire in the next &lt;hours&gt; hours

**--fields &lt;field1&gt;,&lt;field2&gt;,...**
: Searches only in the specified comma separated fields

**--future**
: Additionally search future programme schedule if it has been indexed (refresh cache with: --refresh --refresh-future).

**--history**
: Search/show recordings history

**--long, -l**
: Additionally search in programme descriptions and episode names (same as --fields=name,episode,desc )

**--search &lt;search term&gt;**
: GetOpt compliant way of specifying search args

**--since &lt;hours&gt;**
: Limit search to programmes added to the cache in the last &lt;hours&gt; hours

**--type &lt;type&gt;,&lt;type&gt;,...**
: Only search in these types of programmes: radio,tv,all (tv is default)

<a id="display-options"></a>

## Display Options


**--conditions**
: Shows GPLv3 conditions

**--debug**
: Debug output

**--dump-options**
: Dumps all options with their internal option key names

**--help, -h**
: Intermediate help text

**--helpbasic, --usage**
: Basic help text

**--helplong**
: Advanced help text

**--hide**
: Hide previously recorded programmes

**--info, -i**
: Show full programme metadata and availability of modes and subtitles (max 40 matches)

**--list &lt;element&gt;**
: Show a list of distinct element values (with counts) for the selected programme type(s) and exit. Valid elements are: &#39;channel&#39;

**--listformat &lt;format&gt;**
: Display programme data based on a user-defined format string containing substitution parameters (such as &lt;pid&gt;, &lt;name&gt;, &lt;episode&gt;, etc.)

**--long, -l**
: Show extended programme info

**--manpage &lt;file&gt;**
: Create man page based on current help text

**--nocopyright**
: Don&#39;t display copyright header

**--page &lt;number&gt;**
: Page number to display for multipage output

**--pagesize &lt;number&gt;**
: Number of matches displayed on a page for multipage output

**--quiet, -q**
: Reduce logging output

**--series**
: Display programme series names only with number of episodes

**--show-cache-age**
: Displays the age of the selected programme caches then exit

**--show-options**
: Shows options which are set and where they are defined

**--silent**
: No logging output except PVR download report.  Cannot be saved in preferences or PVR searches.

**--sort &lt;fieldname&gt;**
: Field to use to sort displayed matches

**--sortreverse**
: Reverse order of sorted matches

**--streaminfo**
: Returns all of the media stream urls of the programme(s)

**--terse**
: Only show terse programme info (does not affect searching)

**--tree**
: Display programme listings in a tree view

**--verbose, -v**
: Show additional output (useful for diagnosing problems)

**--warranty**
: Displays warranty section of GPLv3

**-V**
: Show get_iplayer version and exit.

<a id="recording-options"></a>

## Recording Options


**--attempts &lt;number&gt;**
: Number of attempts to make or resume a failed connection.  --attempts is applied per-stream, per-mode.  Many modes have two or more streams available.

**--exclude-supplier &lt;supplier&gt;,&lt;supplier&gt;,...**
: Comma-delimited list of media stream suppliers to skip.  Possible values: akamai,limelight

**--force**
: Ignore programme history (unsets --hide option also). Forces a script update if used with -u

**--fps50**
: Prefer 50 fps streams for TV programmes (not available for all video sizes).

**--get, -g**
: Start recording matching programmes. Search terms required unless --pid specified. Use  --search=.* to force download of all available programmes.

**--hash**
: Show recording progress as hashes

**--include-supplier &lt;supplier&gt;,&lt;supplier&gt;,...**
: Comma-delimited list of media stream suppliers to use if not included by default.  Possible values: level3,akamai,limelight,bidi

**--log-progress**
: Force HLS/DASH download progress display to be captured when screen output is redirected to file. Progress display is normally omitted unless writing to terminal.

**--metadata-only**
: Create specified metadata info file without any recording or streaming (can also be used with thumbnail option).

**--modes &lt;mode&gt;,&lt;mode&gt;,...**
: Recording modes.  See --tvmode and --radiomode (with --long-help) for available modes and defaults. Shortcuts: tvworst,tvworse,tvgood,tvvgood,tvbetter,tvbest,radioworst,radioworse,radiogood,radiovgood,radiobetter,radiobest (default=default for programme type).

**--no-proxy**
: Ignore --proxy setting in preferences

**--no-resume**
: Do not resume partial HLS/DASH downloads.

**--no-verify**
: Do not verify size of downloaded HLS/DASH segments or file resize upon resume.

**--overwrite**
: Overwrite recordings if they already exist

**--partial-proxy**
: Only uses web proxy where absolutely required (try this extra option if your proxy fails). If specified, value of http_proxy environment variable (if any) in parent process is retained and passed to child processes.

**--pid &lt;pid&gt;,&lt;pid&gt;,...**
: Record arbitrary PIDs that do not necessarily appear in the index.

**--pid-recursive**
: Record all related episodes if value of --pid is a series or brand PID. Requires --pid.

**--proxy, -p &lt;url&gt;**
: Web proxy URL e.g. &#39;http://USERNAME:PASSWORD@SERVER:PORT&#39; or &#39;http://SERVER:PORT&#39;. Sets http_proxy environment variable for child processes (e.g., ffmpeg) unless --partial-proxy is specified.

**--radiomode &lt;mode&gt;,&lt;mode&gt;,...**
: Radio recording modes (overrides --modes): dafhigh,dafstd,dafmed,daflow,flashaachigh,flashaacstd,flashaaclow,hafhigh,hafstd,hafmed,haflow,hlsaacstd,hlsaaclow. Shortcuts: worst,worse,good,vgood,better,best,daf,flashaac,haf,hlsaac (default=dafhigh,hafhigh,dafstd,hafstd,hlsaacstd,dafmed,hafmed,daflow,haflow,hlsaaclow).

**--raw**
: Don&#39;t remux or change the recording in any way. Saves output file in native container format (RTMP-&gt;FLV, HLS-&gt;MPEG-TS, DASH-&gt;MP4)

**--start &lt;secs|hh:mm:ss&gt;**
: Recording/streaming start offset (actual start may be several seconds earlier for HLS and DASH streams)

**--stop &lt;secs|hh:mm:ss&gt;**
: Recording/streaming stop offset (actual stop may be several seconds later for HLS and DASH streams)

**--suboffset &lt;offset&gt;**
: Offset the subtitle timestamps by the specified number of milliseconds

**--subsfmt &lt;format&gt;**
: Subtitles format.  One of: default, compact.  Default: &#39;default&#39;

**--subsraw**
: Additionally save the raw subtitles file

**--subtitles**
: Download subtitles into srt/SubRip format if available and supported

**--subtitles-only**
: Only download the subtitles, not the programme

**--subtitles-required**
: Do not download TV programme if subtitles are not available.

**--tag-only**
: Only update the programme metadata tag and not download the programme (can also be used with --history)

**--tag-only-filename &lt;filename&gt;**
: Add metadata tags to specified file (ignored unless used with --tag-only)

**--test, -t**
: Test only - no recording (will show programme type)

**--thumb**
: Download Thumbnail image if available

**--thumbnail-only**
: Only Download Thumbnail image if available, not the programme

**--tvmode &lt;mode&gt;,&lt;mode&gt;,...**
: TV recording modes (overrides --modes): dvfhd,dvfsd,dvfxsd,dvfhigh,dvfxhigh,dvflow,flashhd,flashvhigh,flashstd,flashxstd,hlshd,hlsvhigh,hlsstd,hlsxstd,hvfhd,hvfsd,hvfxsd,hvfhigh,hvfxhigh,hvflow. Shortcuts: worst,worse,vgood,better,best,dvf,flash,hls,hvf (default=hlshd,hvfxsd,hlsvhigh,hvfxhigh,hlsstd,hlsxstd,hvflow).

**--url &lt;url&gt;,&lt;url&gt;,...**
: Record the embedded media in the specified iPlayer episode URLs. Use with --type.

**--versions &lt;versions&gt;**
: Version of programme to record. List is processed from left to right and first version found is downloaded. Example: &#39;--versions=audiodescribed,default&#39; will prefer audiodescribed programmes if available.

<a id="output-options"></a>

## Output Options


**--command, -c &lt;command&gt;**
: Run user command after successful recording of programme using substitution paramaters such as &lt;dir&gt;, &lt;fileprefix&gt;, &lt;filename&gt;, etc.

**--command-radio &lt;command&gt;**
: Run user command after successful recording of radio programme using substitution paramaters such as &lt;dir&gt;, &lt;fileprefix&gt;, &lt;filename&gt;, etc. Overrides --command.

**--command-tv &lt;command&gt;**
: Run user command after successful recording of tv programme using substitution paramaters such as &lt;dir&gt;, &lt;fileprefix&gt;, &lt;filename&gt;, etc. Overrides --command.

**--file-prefix &lt;format&gt;**
: The filename prefix (excluding dir and extension) using formatting fields. e.g. &#39;&lt;name&gt;-&lt;episode&gt;-&lt;pid&gt;&#39;

**--metadata &lt;format&gt;**
: Create metadata info file after recording. Valid formats are: &#39;generic&#39;

**--output, -o &lt;dir&gt;**
: Recording output directory

**--outputradio &lt;dir&gt;**
: Output directory for radio recordings (overrides --output)

**--outputtv &lt;dir&gt;**
: Output directory for tv recordings (overrides --output)

**--subdir, -s**
: Save recorded files into subdirectory. Default: same name as programme.

**--subdir-format &lt;format&gt;**
: The format to be used for subdirectory naming. Use substitution parameters, e.g., &#39;&lt;nameshort&gt;-&lt;seriesnum&gt;&#39;

**--thumb-ext &lt;ext&gt;**
: Thumbnail filename extension to use

**--thumbsize &lt;index|width&gt;**
: Default thumbnail size/index to use for the current recording and metadata. index: 1-11 or width: 86,150,178,512,528,640,832,1024,1280,1600,1920

**--thumbsizecache &lt;index|width&gt;**
: Default thumbnail size/index to use when building cache. index: 1-11 or width: 86,150,178,512,528,640,832,1024,1280,1600,1920

**--whitespace, -w**
: Keep whitespace in file and directory names. Default behaviour is to replace whitespace with underscores unless --no-sanitise specified.

<a id="pvr-options"></a>

## PVR Options


**--comment &lt;string&gt;**
: Adds a comment to a PVR search

**--pvr [pvr search name]**
: Runs the PVR using all saved PVR searches (intended to be run every hour from cron etc). The list can be limited by adding a regex to the command. Synonyms: --pvrrun, --pvr-run

**--pvr-add &lt;search name&gt;**
: Save the named PVR search with the specified search terms. Search terms required unless --pid specified. Synonyms: --pvradd

**--pvr-del &lt;search name&gt;**
: Remove the named search from the PVR searches. Synonyms: --pvrdel

**--pvr-disable &lt;search name&gt;**
: Disable (not delete) a named PVR search. Synonyms: --pvrdisable

**--pvr-enable &lt;search name&gt;**
: Enable a previously disabled named PVR search. Synonyms: --pvrenable

**--pvr-exclude &lt;string&gt;**
: Exclude the PVR searches to run by search name (comma-separated regex list). Defaults to substring match. Synonyms: --pvrexclude

**--pvr-list**
: Show the PVR search list. Synonyms: --pvrlist

**--pvr-queue**
: Add currently matched programmes to queue for later one-off recording using the --pvr option. Search terms required unless --pid specified. Synonyms: --pvrqueue

**--pvr-scheduler &lt;seconds&gt;**
: Runs the PVR using all saved PVR searches every &lt;seconds&gt;. Synonyms: --pvrscheduler

**--pvr-single &lt;search name&gt;**
: Runs a named PVR search. Synonyms: --pvrsingle

<a id="config-options"></a>

## Config Options


**--cache-reset**
: Reset cache to retain only latest update and discard previous contents.

**--expiry, -e &lt;secs&gt;**
: Cache expiry in seconds (default 4hrs)

**--limit-matches &lt;number&gt;**
: Limits the number of matching results for any search (and for every PVR search)

**--nopurge**
: Don&#39;t ask to delete programmes recorded over 30 days ago

**--prefs-add**
: Add/Change specified saved user or preset options

**--prefs-clear**
: Remove *ALL* saved user or preset options

**--prefs-del**
: Remove specified saved user or preset options

**--prefs-show**
: Show saved user or preset options

**--preset, -z &lt;name&gt;**
: Use specified user options preset

**--preset-list**
: Show all valid presets

**--profile-dir &lt;dir&gt;**
: Override the user profile directory

**--refresh, --flush, -f**
: Refresh cache

**--refresh-abortonerror**
: Abort cache refresh for programme type if data for any channel fails to download. Use --refresh-exclude to temporarily skip failing channels.

**--refresh-exclude &lt;channel&gt;,&lt;channel&gt;,...**
: Exclude matched channel(s) when refreshing cache (comma-separated regex list). Defaults to substring match. Overrides --refresh-include-groups[-{tv,radio}] status for specified channel(s)

**--refresh-exclude-groups &lt;group&gt;,&lt;group&gt;,...**
: Exclude channel groups when refreshing radio or tv cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;

**--refresh-exclude-groups-radio &lt;group&gt;,&lt;group&gt;,...**
: Exclude channel groups when refreshing radio cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;

**--refresh-exclude-groups-tv &lt;group&gt;,&lt;group&gt;,...**
: Exclude channel groups when refreshing tv cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;

**--refresh-future**
: Obtain future programme schedule when refreshing cache

**--refresh-include &lt;channel&gt;,&lt;channel&gt;,...**
: Include matched channel(s) when refreshing cache (comma-separated regex list). Defaults to substring match. Overrides --refresh-exclude-groups[-{tv,radio}] status for specified channel(s)

**--refresh-include-groups &lt;group&gt;,&lt;group&gt;,...**
: Include channel groups when refreshing radio or tv cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;

**--refresh-include-groups-radio &lt;group&gt;,&lt;group&gt;,...**
: Include channel groups when refreshing radio cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;

**--refresh-include-groups-tv &lt;group&gt;,&lt;group&gt;,...**
: Include channel groups when refreshing tv cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;

**--refresh-limit &lt;days&gt;**
: Minimum number of days of programmes to cache. Makes cache updates slow. Default: 7 Min: 1 Max: 30

**--refresh-limit-radio &lt;days&gt;**
: Number of days of radio programmes to cache. Makes cache updates slow. Default: 7 Min: 1 Max: 30

**--refresh-limit-tv &lt;days&gt;**
: Number of days of TV programmes to cache. Makes cache updates slow. Default: 7 Min: 1 Max: 30

**--skipdeleted**
: Skip the download of metadata/thumbs/subs if the media file no longer exists. Use with --history &amp; --metadataonly/subsonly/thumbonly.

**--webrequest &lt;urlencoded string&gt;**
: Specify all options as a urlencoded string of &quot;name=val&amp;name=val&amp;...&quot;

<a id="external-program-options"></a>

## External Program Options


**--atomicparsley &lt;path&gt;**
: Location of AtomicParsley binary

**--ffmpeg &lt;path&gt;**
: Location of ffmpeg binary. Assumed to be ffmpeg 3.0 or higher unless --ffmpeg-obsolete is specified.

**--ffmpeg-force**
: Bypass version checks and assume ffmpeg is version 3.0 or higher

**--ffmpeg-obsolete**
: Indicates you are using an obsolete version of ffmpeg (&lt;1.0) that may not support certain options. Without this option, MP4 conversion may fail with obsolete versions of ffmpeg.

<a id="tagging-options"></a>

## Tagging Options


**--no-artwork**
: Do not embed thumbnail image in output file. Also removes existing artwork. All other metadata values will be written.

**--no-tag**
: Do not tag downloaded programmes. Note that moov atom will be at end of output file if --no-tag used. Remuxing would be necessary to stream file.

**--tag-format-show**
: Format template for programme name in tag metadata (use substitution parameters). Default: &lt;name&gt;

**--tag-format-title**
: Format template for episode title in tag metadata (use substitution parameters). Default: &lt;episodeshort&gt;

**--tag-isodate**
: Use ISO8601 dates (YYYY-MM-DD) in album/show names and track titles

**--tag-podcast**
: Tag downloaded radio and tv programmes as iTunes podcasts

**--tag-podcast-radio**
: Tag only downloaded radio programmes as iTunes podcasts

**--tag-podcast-tv**
: Tag only downloaded tv programmes as iTunes podcasts

**--tag-utf8**
: Use UTF-8 encoding for non-ASCII characters in AtomicParsley parameter values (Linux/Unix/macOS only). Use only if auto-detect fails.

<a id="misc-options"></a>

## Misc Options


**--encoding-console-in &lt;name&gt;**
: Character encoding for standard input (currently unused). Encoding name must be known to Perl Encode module. Default (only if auto-detect fails): Linux/Unix/OSX = UTF-8, Windows = cp850

**--encoding-console-out &lt;name&gt;**
: Character encoding used to encode search results and other output. Encoding name must be known to Perl Encode module. Default (only if auto-detect fails): Linux/Unix/OSX = UTF-8, Windows = cp850

**--encoding-locale &lt;name&gt;**
: Character encoding used to decode command-line arguments. Encoding name must be known to Perl Encode module. Default (only if auto-detect fails): Linux/Unix/OSX = UTF-8, Windows = cp1252

**--encoding-locale-fs &lt;name&gt;**
: Character encoding used to encode file and directory names. Encoding name must be known to Perl Encode module. Default (only if auto-detect fails): Linux/Unix/OSX = UTF-8, Windows = cp1252

**--index-concurrent**
: Perform fork()-based concurrent (i.e., faster) indexing when web scraping TV schedules only. Requires --ybbcy and Parallel::ForkManager Perl module. Not supported on Windows.

**--index-maxconn &lt;number&gt;**
: Maximum number of forks (connections) to use for concurrent indexing. Requires --index-concurrent. Default: 4 Max: 10

**--no-scrape-versions**
: Do not scrape episode web pages as extra measure to find audiodescribed/signed versions.

**--trim-history &lt;# days to retain&gt;**
: Remove download history entries older than number of days specified in option value.  Cannot specify 0 - use &#39;all&#39; to completely delete download history

**--ybbcy**
: Use alternate programme indexing and metadata retrieval if the BBC removes its XML data sources. TV programme indexing will be extremely slow. Some metadata will be missing or incorrect.

<a id="deprecated-options"></a>

## Deprecated Options


**--check-duration**
: Print message showing recorded duration, expected duration and difference between them.

**--rtmp-radio-opts &lt;options&gt;**
: Add custom options to rtmpdump for radio

**--rtmp-tv-opts &lt;options&gt;**
: Add custom options to rtmpdump for tv

**--rtmpdump &lt;path&gt;**
: Location of rtmpdump binary. Synonyms: --flvstreamer

**--rtmpport &lt;port&gt;**
: Override the RTMP port (e.g. 443)

**--swfurl &lt;URL&gt;**
: URL of Flash player used by rtmpdump for verification.  Only use if default Flash player URL is not working.

<a id="author"></a>

# AUTHOR

get_iplayer was written by Phil Lewis &lt;iplayer2 (at sign) linuxcentre.net&gt; and is now maintained by the contributors at http://www.infradead.org/get_iplayer/html/get_iplayer.html

This manual page was originally written by Jonathan Wiltshire &lt;jmw@debian.org&gt; for the Debian project (but may be used by others).

<a id="copyright-notice"></a>

# COPYRIGHT NOTICE

get_iplayer v2.98, Copyright (C) 2008-2010 Phil Lewis
  This program comes with ABSOLUTELY NO WARRANTY; for details use --warranty.
  This is free software, and you are welcome to redistribute it under certain
  conditions; use --conditions for details.
  NOTE: A UK TV licence is required to legally access BBC iPlayer TV content
