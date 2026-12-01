## get_iplayer Options

([Return to ToC](documentation))

## Table of Contents

* [Search Options](#search-options)

* [Display Options](#display-options)

* [Recording Options](#recording-options)

* [Recursive Recording Options](#recursive-recording-options)

* [Output Options](#output-options)

* [PVR Options](#pvr-options)

* [Config Options](#config-options)

* [External Program Options](#external-program-options)

* [Tagging Options](#tagging-options)

* [Misc Options](#misc-options)

* [Deprecated Options](#deprecated-options)

    Boolean options can be negated by adding a "no-" prefix, e.g., --no-subtitles or --no-whitespace. This applies even if the base option name already begins with "no-", e.g., --no-no-tag or --no-no-artwork

<a id="search-options"></a>

### Search Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--available-before &lt;hours&gt;|availablebefore &lt;hours&gt;|Limit search to programmes that became available before &lt;hours&gt; hours ago
|--available-since &lt;hours&gt;|availablesince &lt;hours&gt;|Limit search to programmes that have become available in the last &lt;hours&gt; hours
|--before &lt;hours&gt;|before &lt;hours&gt;|Limit search to programmes added to the cache before &lt;hours&gt; hours ago
|--category &lt;string&gt;|category &lt;string&gt;|Narrow search to matched categories (comma-separated regex list).  Defaults to substring match.  Only works with --history.
|--channel &lt;string&gt;|channel &lt;string&gt;|Narrow search to matched channel(s) (comma-separated regex list).  Defaults to substring match.
|--exclude &lt;string&gt;|exclude &lt;string&gt;|Narrow search to exclude matched programme names (comma-separated regex list).  Defaults to substring match.
|--exclude-category &lt;string&gt;|excludecategory &lt;string&gt;|Narrow search to exclude matched categories (comma-separated regex list).  Defaults to substring match.  Only works with --history.
|--exclude-channel &lt;string&gt;|excludechannel &lt;string&gt;|Narrow search to exclude matched channel(s) (comma-separated regex list).  Defaults to substring match.
|--expires-after &lt;hours&gt;|expiresafter &lt;hours&gt;|Limit search to programmes that will expire after &lt;hours&gt; hours from now
|--expires-before &lt;hours&gt;|expiresbefore &lt;hours&gt;|Limit search to programmes that will expire before &lt;hours&gt; hours from now
|--fields &lt;field1&gt;,&lt;field2&gt;,...|fields &lt;field1&gt;,&lt;field2&gt;,...|Searches only in the specified fields. The fields are concatenated with spaces in the order specified and the search term is applied to the resulting string.
|--future|future 1|Additionally search future programme schedule if it has been indexed (refresh cache with: --refresh --refresh-future).
|--history|history 1|Search recordings history (requires search term)
|--long, -l|long 1|Additionally search in programme descriptions and episode names (same as --fields=name,episode,desc )
|--search &lt;search term&gt;|search &lt;search term&gt;|GetOpt compliant way of specifying search args
|--since &lt;hours&gt;|since &lt;hours&gt;|Limit search to programmes added to the cache in the last &lt;hours&gt; hours
|--type &lt;type&gt;,&lt;type&gt;,...|type &lt;type&gt;,&lt;type&gt;,...|Only search in these types of programmes: tv,radio,all (tv is default)

<a id="display-options"></a>

### Display Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--conditions||Shows GPLv3 conditions
|--debug||Debug output (very verbose and rarely useful)
|--dump-options||Dumps all options with their internal option key names
|--help, -h||Intermediate help text
|--helpbasic, --usage||Basic help text
|--helplong||Advanced help text
|--hide|hide 1|Hide previously recorded programmes
|--info, -i|info 1|Show full programme metadata and availability of streams and subtitles (max 40 matches)
|--list &lt;element&gt;|list &lt;element&gt;|Show a list of distinct element values (with counts) for the selected programme type(s) and exit.  Valid elements are: &#39;channel&#39;
|--listformat &lt;format&gt;|listformat &lt;format&gt;|Display search results with a custom format. Use substitution parameters in format string (see docs for list).
|--long, -l|long|Show extended programme info
|--manpage &lt;file&gt;|manpage &lt;file&gt;|Create man page based on current help text
|--nocopyright|nocopyright 1|Don&#39;t display copyright header
|--page &lt;number&gt;|page &lt;number&gt;|Page number to display for multipage output
|--pagesize &lt;number&gt;|pagesize &lt;number&gt;|Number of matches displayed on a page for multipage output
|--quiet, -q|quiet 1|Reduce logging output
|--series|series 1|Display programme series names only with number of episodes
|--show-cache-age|showcacheage 1|Display the age of the selected programme caches then exit
|--show-options|showoptions 1|Show options which are set and where they are defined
|--silent||No logging output except PVR download report.  Cannot be saved in preferences or PVR searches.
|--sort &lt;fieldname&gt;|sortmatches &lt;fieldname&gt;|Field to use to sort displayed matches
|--sortreverse|sortreverse 1|Reverse order of sorted matches
|--streaminfo|streaminfo 1|Returns all of the media stream URLs of the programme(s)
|--terse|terse 1|Only show terse programme info (does not affect searching)
|--tree|tree 1|Display programme listings in a tree view
|--verbose, -v|verbose 1|Show additional output (useful for diagnosing problems)
|--warranty||Displays warranty section of GPLv3
|-V|showver 1|Show get_iplayer version and exit.

<a id="recording-options"></a>

### Recording Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--attempts &lt;number&gt;|attempts &lt;number&gt;|Number of attempts to make or resume a failed connection.  --attempts is applied per-stream. Programmes have multiple streams available for each recording quality.
|--audio-only|audioonly 1|Only download audio stream for TV programme. Produces .m4a file. Implies --force.
|--download-abort-onfail|downloadabortonfail 1|Exit immediately if any stream fails to download. Use to avoid repeated failed download attempts if connection is dropped or access is blocked.
|--exclude-format &lt;format&gt;,&lt;format&gt;,...|excludeformat &lt;format&gt;,&lt;format&gt;,...|Comma-separated list of media stream formats to ignore when recording. Valid values: hls,dash.
|--exclude-supplier &lt;supplier&gt;,&lt;supplier&gt;,...|excludesupplier &lt;supplier&gt;,&lt;supplier&gt;,...|Comma-separated list of media stream suppliers (CDNs) to skip. Valid values: akamai,bidi,cloudfront. Synonym: --exclude-cdn.
|--force|force 1|Ignore programme history (unsets --hide option also).
|--get, -g||Start recording matching programmes. Search terms required.
|--hash|hash 1|Show recording progress as hashes
|--include-format &lt;format&gt;,&lt;format&gt;,...|includeformat &lt;format&gt;,&lt;format&gt;,...|Comma-separated list of media stream to use when recording. Overrides --exclude-format. Valid values: hls,dash
|--include-supplier &lt;supplier&gt;,&lt;supplier&gt;,...|includesupplier &lt;supplier&gt;,&lt;supplier&gt;,...|Comma-separated list of media stream suppliers (CDNs) to use if not included by default or if previously excluded by --exclude-supplier. Valid values: akamai,bidi,cloudfront. Synonym: --include-cdn.
|--log-progress|logprogress 1|Force HLS/DASH download progress display to be captured when screen output is redirected to file.  Progress display is normally omitted unless writing to terminal.
|--mark-downloaded||Mark programmes in search results or specified with --pid/--url as downloaded by inserting records in download history.
|--no-merge-versions|nomergeversions 1|Do not merge programme versions with same name and duration.
|--no-proxy|noproxy 1|Ignore --proxy setting in preferences and/or http_proxy environment variable.
|--no-resume|noresume 1|Do not resume partial HLS/DASH downloads.
|--no-verify|noverify 1|Do not verify size of downloaded HLS/DASH file segments or file resize upon resume.
|--overwrite|overwrite 1|Overwrite recordings if they already exist
|--partial-proxy|partialproxy 1|Only uses web proxy where absolutely required (try this extra option if your proxy fails).
|--pid &lt;pid&gt;,&lt;pid&gt;,...|pid &lt;pid&gt;,&lt;pid&gt;,...|Record arbitrary PIDs that do not necessarily appear in the index.
|--pid-index|pidindex 1|Update (if necessary) and use programme index cache with --pid. Cache is not searched for programme by default with --pid. Synonym: --pid-refresh.
|--proxy, -p &lt;url&gt;|proxy &lt;url&gt;|Web proxy URL, e.g., http://username:password@server:port or http://server:port.  Value of http_proxy environment variable (if present) will be used unless --proxy is specified. Used for both HTTP and HTTPS. Overridden by --no-proxy.
|--quality &lt;quality&gt;,&lt;quality&gt;,...|modes &lt;quality&gt;,&lt;quality&gt;,...|TV and radio recording quality preference.  See --tv-quality and --radio-quality for available values and defaults. Default: default for programme type.
|--radio-quality &lt;quality&gt;,&lt;quality&gt;,...|radiomode &lt;quality&gt;,&lt;quality&gt;,...|Radio recording quality preference (overrides --quality): high,std,med,low,default (Aliases: 320k,128k,96k,48k). Comma-delimited list in descending order of preference. Default: high,std,med,low.
|--start &lt;secs&#124;hh:mm:ss&gt;|start &lt;secs&#124;hh:mm:ss&gt;|Recording/streaming start offset (actual start may be several seconds earlier for HLS and DASH streams)
|--stop &lt;secs&#124;hh:mm:ss&gt;|stop &lt;secs&#124;hh:mm:ss&gt;|Recording/streaming stop offset (actual stop may be several seconds later for HLS and DASH streams)
|--subtitles-required|subsrequired 1|Do not download TV programme if subtitles are not available.
|--test, -t|test 1|Test only - no recording (only shows search results with --pvr and --pid-recursive)
|--tv-lower-bitrate, --tvlbr|fps25 1|Prefer 25fps (or lower-bitrate 50fps) streams for TV programmes if available.
|--tv-quality &lt;quality&gt;,&lt;quality&gt;,...|tvmode &lt;quality&gt;,&lt;quality&gt;,...|TV recording quality preference (overrides --quality): fhd,hd,sd,web,mobile,default (Aliases: 1080p,720p,540p,396p,288p). Comma-delimited list in descending order of preference. Default: hd,sd,web,mobile
|--url &lt;url&gt;,&lt;url&gt;,...|url &lt;url&gt;,&lt;url&gt;,...|Record the PIDs contained in the specified iPlayer episode URLs. Alias for --pid.
|--versions &lt;versions&gt;|versionlist &lt;versions&gt;|Version of programme to record. List is processed from left to right and first version found is downloaded. Example: &#39;--versions=audiodescribed,default&#39; will prefer audiodescribed programmes if available. Versions: &#39;default,audiodescribed,signed,combined&#39;. Default: &#39;default&#39;.

<a id="recursive-recording-options"></a>

### Recursive Recording Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--pid-recursive|pidrecursive 1|Record all related episodes if value of --pid is a series or brand PID.  Requires --pid.
|--pid-recursive-channel &lt;channel&gt;[,&lt;channel&gt;,...]|pidrecursivechannel &lt;channel&gt;[,&lt;channel&gt;,...]|Filter episode list to include only programmes where &lt;channel&gt; (regex or comma-separated list of substrings) appears in channel name. Requires --pid-recursive.
|--pid-recursive-exclude &lt;exclude&gt;[,&lt;exclude&gt;,...]|pidrecursiveexclude &lt;exclude&gt;[,&lt;exclude&gt;,...]|Filter episode list to exclude all programmes where &lt;exclude&gt; (regex or comma-separated list of substrings) appears in series name or episode title. Requires --pid-recursive.
|--pid-recursive-exclude-channel &lt;channel&gt;[,&lt;channel|,...] pidrecursiveexcludechannel &lt;channel&gt;[,&lt;c|annel&gt;,...] Filter episode list to exclude all programmes where &lt;channel&gt; (regex or comma-separated list of substrings) appears in channel name. Requires --pid-recursive.
|--pid-recursive-list|pidrecursivelist 1|If value of --pid is a series or brand PID, list available episodes but do not download. Implies --pid-recursive. Requires --pid.
|--pid-recursive-search &lt;search&gt;[,&lt;searchl&gt;,...]|pidrecursivesearch &lt;search&gt;[,&lt;searchl&gt;,...]|Filter episode list to include only programmes where &lt;search&gt; (regex or comma-separated list of substrings) appears in series name or episode title. Requires --pid-recursive.
|--pid-recursive-type &lt;type&gt;|pidrecursivetype &lt;type&gt;| Filter episode list to include only programmes of type &lt;type&gt; (radio or tv). Requires --pid-recursive.

<a id="output-options"></a>

### Output Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--command, -c &lt;command&gt;|command &lt;command&gt;|User command to run after successful recording of programme. Use substitution parameters in command string (see docs for list).
|--command-radio &lt;command&gt;|commandradio &lt;command&gt;|User command to run after successful recording of radio programme. Use substitution parameters in command string (see docs for list). Overrides --command.
|--command-tv &lt;command&gt;|commandtv &lt;command&gt;|User command to run after successful recording of TV programme. Use substitution parameters in command string (see docs for list). Overrides --command.
|--credits|credits 1|Download programme credits, if available.
|--credits-only|creditsonly 1|Only download programme credits, if available.
|--cuesheet|cuesheet 1|Create cue sheet (.cue file) for programme, if data available. Radio programmes only. Cue sheet will be very inaccurate and will required further editing. Cue sheet may require addition of UTF-8 BOM (byte-order mark) for some applications to identify encoding.
|--cuesheet-offset [-]&lt;offset&gt;|cuesheetoffset|Offset track times in cue sheet and track list by the specified number of seconds. Synonym: --tracklist-offset
|--cuesheet-only|cuesheetonly 1|Only create cue sheet (.cue file) for programme, if data available. Radio programmes only.
|--file-prefix &lt;format&gt;|fileprefix &lt;format&gt;|The filename prefix template (excluding dir and extension). Use substitution parameters in template (see docs for list). Default: &lt;name&gt; - &lt;episode&gt; &lt;pid&gt; &lt;version&gt;
|--limitprefixlength &lt;length&gt;|limitprefixlength &lt;length&gt;|The maximum length for a file prefix.  Defaults to 240 to allow space within standard 256 limit.
|--metadata|metadata|Create metadata info file after recording. Valid values: generic,json. XML generated for &#39;generic&#39;, JSON for &#39;json&#39;. If no value specified, &#39;generic&#39; is used.
|--metadata-only|metadataonly 1|Create specified metadata info file without any recording or streaming.
|--mpeg-ts|mpegts 1|Ensure raw audio and video files are re-muxed into MPEG-TS file regardless of stream format. Overrides --raw.
|--no-metadata|nometadata 1|Do not create metadata info file after recording (overrides --metadata).
|--no-sanitise|nosanitise 1|Do not sanitise output file and directory names. Implies --whitespace. Invalid characters for Windows (&quot;*:&lt;&gt;?&#124;) and macOS (:) will be removed.
|--output, -o &lt;dir&gt;|output &lt;dir&gt;|Recording output directory
|--output-radio &lt;dir&gt;|outputradio &lt;dir&gt;|Output directory for radio recordings (overrides --output)
|--output-tv &lt;dir&gt;|outputtv &lt;dir&gt;|Output directory for tv recordings (overrides --output)
|--raw|raw 1|Don&#39;t remux or change the recording in any way.  Saves output file in native container format (HLS-&gt;MPEG-TS, DASH-&gt;MP4)
|--subdir, -s|subdir 1|Save recorded files into subdirectory of output directory.  Default: same name as programme (see --subdir-format).
|--subdir-format &lt;format&gt;|subdirformat &lt;format&gt;|The format to be used for subdirectory naming.  Use substitution parameters in format string (see docs for list).
|--suboffset &lt;offset&gt;|suboffset &lt;offset&gt;|Offset the subtitle timestamps by the specified number of milliseconds.  Requires --subtitles.
|--subs-embed|subsembed 1|Embed soft subtitles in MP4 output file. Ignored with --audio-only and --ffmpeg-obsolete. Requires --subtitles. Implies --subs-mono.
|--subs-embed-remove-srt|subsembedremovesrt 1|Remove SRT subttles file after embedding in output file. Implies --subs-embed. Default: false.
|--subs-mono|subsmono 1|Create monochrome titles, with leading hyphen used to denote change of speaker. Requires --subtitles. Not required with --subs-embed.
|--subs-raw|subsraw 1|Additionally save the raw TTML subtitles file.  Requires --subtitles.
|--subtitles|subtitles 1|Download subtitles in TTML format if available and convert into SRT/SubRip format
|--subtitles-only|subsonly 1|Only download the subtitles, not the programme
|--tag-only|tagonly 1|Only update the programme metadata tag and not download the programme. Use with --history or --tag-only-filename.
|--tag-only-filename &lt;filename&gt;|tagonlyfilename &lt;filename&gt;|Add metadata tags to specified file (ignored unless used with --tag-only)
|--thumb|thumb 1|Download thumbnail image if available
|--thumb-ext &lt;ext&gt;|thumbext &lt;ext&gt;|Thumbnail filename extension to use
|--thumbnail-only|thumbonly 1|Only download thumbnail image if available, not the programme
|--thumbnail-series|thumbseries 1|Force use of series/brand thumbnail (series preferred) instead of episode thumbnail
|--thumbnail-size &lt;width&gt;|thumbsize &lt;width&gt;|Thumbnail size to use for the current recording and metadata. Specify width: 192,256,384,448,512,640,704,832,960,1280,1920. Invalid values will be mapped to nearest available. Default: 1920 (1280 with --thumbnail-square)
|--thumbnail-square|thumbsquare 1|Download square version of thumbnail image. Limits --thumbnail-size to 1280.
|--tracklist|tracklist 1|Create track list of music played in programme, if data available. Track times and durations may be missing or incorrect.
|--tracklist-only|tracklistonly 1|Only create track list of music played in programme, if data available.
|--whitespace, -w|whitespace 1|Keep whitespace in file and directory names.  Default behaviour is to replace whitespace with underscores.

<a id="pvr-options"></a>

### PVR Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--comment &lt;string&gt;||Adds a comment to a PVR search
|--pvr &lt;search name&gt;||Runs the PVR using all saved PVR searches (intended to be run periodically, e.g., from cron or Task Manager). The list can be limited by adding a regex to the command. Synonyms: --pvrrun, --pvr-run
|--pvr-add &lt;search name&gt;||Save the named PVR search with the specified search terms. Search terms required unless --pid specified. Synonyms: --pvradd
|--pvr-del &lt;search name&gt;||Remove the named search from the PVR searches. Synonyms: --pvrdel
|--pvr-disable &lt;search name&gt;||Disable (not delete) a named PVR search. Synonyms: --pvrdisable
|--pvr-enable &lt;search name&gt;||Enable a previously disabled named PVR search. Synonyms: --pvrenable
|--pvr-exclude &lt;string&gt;||Exclude the PVR searches to run by search name (comma-separated regex list). Defaults to substring match. Synonyms: --pvrexclude
|--pvr-list||Show the PVR search list. Synonyms: --pvrlist
|--pvr-queue||Add currently matched programmes to queue for later one-off recording using the --pvr option. Search terms required unless --pid specified. Synonyms: --pvrqueue
|--pvr-scheduler &lt;seconds&gt;||Runs the PVR using all saved PVR searches every &lt;seconds&gt;. Synonyms: --pvrscheduler
|--pvr-series||Create PVR search for each unique series name in search results. Search terms required. Synonyms: --pvrseries
|--pvr-single &lt;search name&gt;||Runs a named PVR search. Synonyms: --pvrsingle

<a id="config-options"></a>

### Config Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--cache-rebuild||Rebuild cache with full 30-day programme index. Use --refresh-limit to restrict cache window.
|--expiry, -e &lt;secs&gt;|expiry &lt;secs&gt;|Cache expiry in seconds (default 4hrs)
|--limit-matches &lt;number&gt;|limitmatches &lt;number&gt;|Limits the number of matching results for any search (and for every PVR search)
|--prefs-add||Add/Change specified saved user or preset options
|--prefs-clear||Remove *ALL* saved user or preset options
|--prefs-del||Remove specified saved user or preset options
|--prefs-show||Show saved user or preset options
|--preset, -z &lt;name&gt;||Use specified user options preset
|--preset-list||Show all valid presets
|--profile-dir &lt;dir&gt;||Override the user profile directory
|--refresh|refresh 1|Refresh cache
|--refresh-abort-onerror|refreshabortonerror 1|Abort cache refresh for programme type if data for any channel fails to download.  Use --refresh-exclude{-tv,-radio} to temporarily skip failing channels.
|--refresh-exclude &lt;channel&gt;,&lt;channel&gt;,...|refreshexclude &lt;channel&gt;,&lt;channel&gt;,...|Exclude matched channel(s) when refreshing cache (comma-separated regex list).  Defaults to substring match.
|--refresh-exclude-groups &lt;group&gt;,&lt;group&gt;,...|refreshexcludegroups &lt;group&gt;,&lt;group&gt;,...|Exclude channel groups when refreshing radio or TV cache (comma-separated values).  Valid values: &#39;international&#39;, &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;. Default: &#39;international&#39;
|--refresh-exclude-groups-radio &lt;group&gt;,&lt;group&gt;,...|refreshexcludegroupsradio &lt;group&gt;,&lt;group&gt;,...|Exclude channel groups when refreshing radio cache (comma-separated values).  Valid values: &#39;international&#39;, &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;. Default: &#39;international&#39;
|--refresh-exclude-groups-tv &lt;group&gt;,&lt;group&gt;,...|refreshexcludegroupstv &lt;group&gt;,&lt;group&gt;,...|Exclude channel groups when refreshing TV cache (comma-separated values).  Valid values: &#39;international&#39;, &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;. Default: &#39;international&#39;
|--refresh-future|refreshfuture 1|Obtain future programme schedule when refreshing cache
|--refresh-include &lt;channel&gt;,&lt;channel&gt;,...|refreshinclude &lt;channel&gt;,&lt;channel&gt;,...|Include matched channel(s) when refreshing cache (comma-separated regex list).  Defaults to substring match.  Overrides --refresh-exclude-groups{-tv,-radio}] status for specified channel(s)
|--refresh-include-groups &lt;group&gt;,&lt;group&gt;,...|refreshincludegroups &lt;group&gt;,&lt;group&gt;,...|Include channel groups when refreshing radio or TV cache (comma-separated values).  Valid values: &#39;international&#39;, &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;
|--refresh-include-groups-radio &lt;group&gt;,&lt;group&gt;,...|refreshincludegroupsradio &lt;group&gt;,&lt;group&gt;,...|Include channel groups when refreshing radio cache (comma-separated values).  Valid values: &#39;international&#39;, &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;
|--refresh-include-groups-tv &lt;group&gt;,&lt;group&gt;,...|refreshincludegroupstv &lt;group&gt;,&lt;group&gt;,...|Include channel groups when refreshing TV cache (comma-separated values).  Valid values: &#39;international&#39;, &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;
|--refresh-include-hd|refreshincludehd 1|Include HD versions of channel schedules when refreshing TV programme cache. Default: false
|--refresh-limit &lt;days&gt;|refreshlimit &lt;days&gt;|Minimum number of days of programmes to cache. Default: 7 Min: 1 Max: 30
|--refresh-limit-radio &lt;days&gt;|refreshlimitradio &lt;days&gt;|Number of days of radio programmes to cache. Default: 7 Min: 1 Max: 30
|--refresh-limit-tv &lt;days&gt;|refreshlimittv &lt;days&gt;|Number of days of TV programmes to cache. Default: 7 Min: 1 Max: 30
|--skipdeleted|skipdeleted 1|Skip the download of metadata/thumbs/subs if the media file no longer exists.  Use with --history &amp; --metadataonly/subsonly/thumbonly.
|--webrequest &lt;urlencoded string&gt;|webrequest &lt;urlencoded string&gt;|Specify all options as a urlencoded string of &quot;name=val&amp;name=val&amp;...&quot;

<a id="external-program-options"></a>

### External Program Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--atomicparsley &lt;path&gt;|atomicparsley &lt;path&gt;|Location of AtomicParsley binary
|--ffmpeg &lt;path&gt;|ffmpeg &lt;path&gt;|Location of ffmpeg binary. Assumed to be ffmpeg 3.0 or higher unless --ffmpeg-obsolete is specified.
|--ffmpeg-force|ffmpegforce 1|Bypass version checks and assume ffmpeg is version 3.0 or higher
|--ffmpeg-loglevel &lt;level&gt;|ffmpegloglevel &lt;level&gt;|Set logging level for ffmpeg. Overridden by --quiet and --silent. Default: &#39;fatal&#39;
|--ffmpeg-obsolete|ffmpegobsolete 1|Indicates you are using an obsolete version of ffmpeg (&lt;1.0) that may not support certain options. Without this option, MP4 conversion may fail with obsolete versions of ffmpeg.

<a id="tagging-options"></a>

### Tagging Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--no-artwork|noartwork 1|Do not embed thumbnail image in output file. Also removes existing artwork. All other metadata values will be written.
|--no-tag|notag 1|Do not tag downloaded programmes.
|--tag-credits|tag_credits 1|Add programme credits (if available) to long description field.
|--tag-encoding &lt;name&gt;|tag_encoding &lt;name&gt;|(Windows only) Single-byte character encoding for non-ASCII characters in metadata tags. Encoding name must be known to Perl Encode module. Unicode (UTF* or UCS*) character encodings are not supported. Default: active code page or cp1252 (Windows code page 1252)
|--tag-format-show|tag_formatshow|Format template for programme name in tag metadata. Use substitution parameters in template (see docs for list). Default: &lt;name&gt;
|--tag-format-title|tag_formattitle|Format template for episode title in tag metadata. Use substitution parameters in template (see docs for list). Default: &lt;episodeshort&gt;
|--tag-isodate|tag_isodate 1|Use ISO8601 dates (YYYY-MM-DD) in album/show names and track titles
|--tag-no-unicode|tag_nounicode 1|(Windows only) Do not attempt to perform Unicode tagging and use single-byte character encoding instead (see --tag-encoding)
|--tag-podcast|tag_podcast 1|Tag downloaded radio and tv programmes as iTunes podcasts (incompatible with Music/Podcasts/TV apps on macOS 10.15 and higher)
|--tag-podcast-radio|tag_podcast_radio 1|Tag only downloaded radio programmes as iTunes podcasts (incompatible with Music/Podcasts/TV apps on macOS 10.15 and higher)
|--tag-podcast-tv|tag_podcast_tv 1|Tag only downloaded tv programmes as iTunes podcasts (incompatible with Music/Podcasts/TV apps on macOS 10.15 and higher)
|--tag-tracklist|tag_tracklist 1|Add track list of music played in programme (if available) to lyrics field.

<a id="misc-options"></a>

### Misc Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--encoding-console-in &lt;name&gt;||Character encoding for standard input (currently unused).  Encoding name must be known to Perl Encode module.  Default (only if auto-detect fails): Linux/Unix/macOS = UTF-8, Windows = cp850
|--encoding-console-out &lt;name&gt;||Character encoding used to encode search results and other output.  Encoding name must be known to Perl Encode module.  Default (only if auto-detect fails): Linux/Unix/macOS = UTF-8, Windows = cp850
|--encoding-locale &lt;name&gt;||Character encoding used to decode command-line arguments.  Encoding name must be known to Perl Encode module.  Default (only if auto-detect fails): Linux/Unix/OSX = UTF-8, Windows = cp1252
|--encoding-locale-fs &lt;name&gt;||Character encoding used to encode file and directory names.  Encoding name must be known to Perl Encode module.  Default (only if auto-detect fails): Linux/Unix/macOS = UTF-8, Windows = cp1252
|--encoding-webrequest &lt;name&gt;||Character encoding used to encode commands sent from Web PVR.  Encoding name must be known to Perl Encode module.  Default = UTF-8
|--index-maxconn &lt;number&gt;|indexmaxconn &lt;number&gt;|Maximum number of connections to use for concurrent programme indexing.  Default: 5 Min: 1 Max: 10
|--release-check|releasecheck 1|Forces check for new release if used on command line. Checks for new release weekly if saved in preferences.
|--throttle &lt;Mb/s&gt;|throttle &lt;Mb/s&gt;|Bandwidth limit (in Mb/s) for media file download. Default: unlimited. Synonym: --bw

<a id="deprecated-options"></a>

### Deprecated Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--no-index-concurrent|noindexconcurrent 1|Do not use concurrent indexing to update programme cache.  Cache updates will be very slow.
