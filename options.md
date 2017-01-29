## get_iplayer Options

# Table of Contents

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

<a id="search-options"></a>

## Search Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--available-since &lt;hours&gt;|availablesince &lt;hours&gt;|Limit search to programmes that have become available in the last N hours
|--before &lt;hours&gt;|before &lt;hours&gt;|Limit search to programmes added to the cache before N hours ago
|--channel &lt;string&gt;|channel &lt;string&gt;|Narrow search to matched channel(s) (regex or comma separated values)
|--exclude &lt;string&gt;|exclude &lt;string&gt;|Narrow search to exclude matched programme names (regex or comma separated values)
|--exclude-channel &lt;string&gt;|excludechannel &lt;string&gt;|Narrow search to exclude matched channel(s) (regex or comma separated values)
|--expires-before &lt;hours&gt;|expiresbefore &lt;hours&gt;|Limit search to programmes that will expire in the next N hours
|--fields &lt;field1&gt;,&lt;field2&gt;,...|fields &lt;field1&gt;,&lt;field2&gt;,...|Searches only in the specified comma separated fields
|--future|future 1|Additionally search future programme schedule if it has been indexed (refresh cache with: --refresh --refresh-future).
|--history|history 1|Search/show recordings history
|--long, -l|long 1|Additionally search in programme descriptions and episode names (same as --fields=name,episode,desc )
|--search &lt;search term&gt;|search &lt;search term&gt;|GetOpt compliant way of specifying search args
|--since &lt;hours&gt;|since &lt;hours&gt;|Limit search to programmes added to the cache in the last N hours
|--type &lt;type&gt;,&lt;type&gt;,...|type &lt;type&gt;,&lt;type&gt;,...|Only search in these types of programmes: liveradio,livetv,localfiles,podcast,radio,tv,all (tv is default)

<a id="display-options"></a>

## Display Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--conditions||Shows GPLv3 conditions
|--debug||Debug output
|--dump-options||Dumps all options with their internal option key names
|--help, -h||Intermediate help text
|--helpbasic, --usage||Basic help text
|--helplong||Advanced help text
|--hide|hide 1|Hide previously recorded programmes
|--info, -i|info 1|Show full programme metadata and availability of modes and subtitles (max 40 matches)
|--listformat &lt;format&gt;|listformat &lt;format&gt;|Display programme data based on a user-defined format string (such as &lt;pid&gt;, &lt;name&gt; etc)
|--long, -l|long|Show long programme info
|--manpage &lt;file&gt;|manpage &lt;file&gt;|Create man page based on current help text
|--nocopyright|nocopyright 1|Don&#39;t display copyright header
|--page &lt;number&gt;|page &lt;number&gt;|Page number to display for multipage output
|--pagesize &lt;number&gt;|pagesize &lt;number&gt;|Number of matches displayed on a page for multipage output
|--quiet, -q|quiet 1|Reduce logging output
|--series|series 1|Display programme series names only with number of episodes
|--show-cache-age|showcacheage 1|Displays the age of the selected programme caches then exit
|--show-options|showoptions 1|Shows options which are set and where they are defined
|--silent||No logging output except PVR download report.  Cannot be saved in preferences or PVR searches.
|--sort &lt;fieldname&gt;|sortmatches &lt;fieldname&gt;|Field to use to sort displayed matches
|--sortreverse|sortreverse 1|Reverse order of sorted matches
|--streaminfo|streaminfo 1|Returns all of the media stream urls of the programme(s)
|--terse|terse 1|Only show terse programme info (does not affect searching)
|--tree|tree 1|Display Programme listings in a tree view
|--verbose, -v|verbose 1|Verbose
|--warranty||Displays warranty section of GPLv3
|-V|showver 1|Show get_iplayer version and exit.

<a id="recording-options"></a>

## Recording Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--attempts &lt;number&gt;|attempts &lt;number&gt;|Number of attempts to make or resume a failed connection.  --attempts is applied per-stream, per-mode.  TV modes typically have two streams available.
|--exclude-supplier &lt;supplier&gt;,&lt;supplier&gt;,...|excludesupplier &lt;supplier&gt;,&lt;supplier&gt;,...|Comma-delimited list of media stream suppliers to skip.  Possible values: level3,akamai,limelight,bidi
|--force|force 1|Ignore programme history (unsets --hide option also). Forces a script update if used with -u
|--get, -g||Start recording matching programmes. Search terms required unless --pid specified. Use  --search=.* to force download of all available programmes.
|--hash|hash 1|Show recording progress as hashes
|--include-supplier &lt;supplier&gt;,&lt;supplier&gt;,...|includesupplier &lt;supplier&gt;,&lt;supplier&gt;,...|Comma-delimited list of media stream suppliers to use if not included by default.  Possible values: level3,akamai,limelight,bidi
|--metadata-only|metadataonly 1|Create specified metadata info file without any recording or streaming (can also be used with thumbnail option).
|--modes &lt;mode&gt;,&lt;mode&gt;,...|modes &lt;mode&gt;,&lt;mode&gt;,...|Recording modes.  See --tvmode and --radiomode (with --long-help) for available modes and defaults. Shortcuts: tvworst,tvworse,tvgood,tvvgood,tvbetter,tvbest,radioworst,radioworse,radiogood,radiovgood,radiobetter,radiobest (default=default for programme type).
|--no-proxy|noproxy 1|Ignore --proxy setting in preferences
|--overwrite|overwrite 1|Overwrite recordings if they already exist
|--partial-proxy|partialproxy 1|Only uses web proxy where absolutely required (try this extra option if your proxy fails). If specified, value of http_proxy environment variable (if any) in parent process is retained and passed to child processes.
|--pid &lt;pid&gt;,&lt;pid&gt;,...|pid &lt;pid&gt;,&lt;pid&gt;,...|Record arbitrary PIDs that do not necessarily appear in the index.
|--pid-recursive|pidrecursive 1|Record all related episodes if value of --pid is a series or brand PID. Requires --pid.
|--pid-recursive-noclips|pidrecursivenoclips 1|When used with --pid and --pid-recursive, skip all associated programme clips if the value of --pid is a brand PID. Requires --pid and --pid-recursive.
|--proxy, -p &lt;url&gt;|proxy &lt;url&gt;|Web proxy URL e.g. &#39;http://USERNAME:PASSWORD@SERVER:PORT&#39; or &#39;http://SERVER:PORT&#39;. Sets http_proxy environment variable for child processes (e.g., ffmpeg) unless --partial-proxy is specified.
|--radiomode &lt;mode&gt;,&lt;mode&gt;,...|radiomode &lt;mode&gt;,&lt;mode&gt;,...|Radio recording modes (overrides --modes): dashhigh,dashstd,dashmed,dashlow,flashaachigh,flashaacstd,flashaaclow,hafhigh,hafstd,hafmed,haflow,hlsaacstd,hlsaaclow. Shortcuts: worst,worse,good,vgood,better,best,dash,flashaac,haf,hlsaac (default=dashhigh,hafhigh,dashstd,hafstd,hlsaacstd,dashmed,hafmed,dashlow,haflow,hlsaaclow).
|--raw|raw 1|Don&#39;t remux or change the recording in any way. Saves output file in native container format (RTMP-&gt;FLV, HLS-&gt;MPEG-TS, DASH-&gt;MP4)
|--start &lt;secs&#124;hh:mm:ss&gt;|start &lt;secs&#124;hh:mm:ss&gt;|Recording/streaming start offset (actual start may be several seconds earlier for HLS and DASH streams)
|--stop &lt;secs&#124;hh:mm:ss&gt;|stop &lt;secs&#124;hh:mm:ss&gt;|Recording/streaming stop offset (actual stop may be several seconds later for HLS and DASH streams)
|--suboffset &lt;offset&gt;|suboffset &lt;offset&gt;|Offset the subtitle timestamps by the specified number of milliseconds
|--subsfmt &lt;format&gt;|subsfmt &lt;format&gt;|Subtitles format.  One of: default, compact.  Default: &#39;default&#39;
|--subsraw|subsraw 1|Additionally save the raw subtitles file
|--subtitles|subtitles 1|Download subtitles into srt/SubRip format if available and supported
|--subtitles-only|subsonly 1|Only download the subtitles, not the programme
|--subtitles-required|subsrequired 1|Do not download TV programme if subtitles are not available.
|--tag-only|tagonly 1|Only update the programme metadata tag and not download the programme (can also be used with --history)
|--tag-only-filename &lt;filename&gt;|tagonlyfilename &lt;filename&gt;|Add metadata tags to specified file (ignored unless used with --tag-only)
|--test, -t|test 1|Test only - no recording (will show programme type)
|--thumb|thumb 1|Download Thumbnail image if available
|--thumbnail-only|thumbonly 1|Only Download Thumbnail image if available, not the programme
|--tvmode &lt;mode&gt;,&lt;mode&gt;,...|tvmode &lt;mode&gt;,&lt;mode&gt;,...|TV recording modes (overrides --modes): flashhd,flashvhigh,flashhigh,flashstd,flashnormal,flashlow,hlshd,hlsvhigh,hlshigh,hlsstd,hlslow,hvfhd,hvfsd,hvfvhigh,hvfhigh,hvfstd,hvflow. Shortcuts: worst,worse,vgood,better,best,flash,hls,hvf (default=hvfhd,hlshd,hvfsd,hvfvhigh,hlsvhigh,hvfhigh,hlshigh,hvfstd,hlsstd,hvflow,hlslow).
|--url &lt;url&gt;,&lt;url&gt;,...|url &lt;url&gt;,&lt;url&gt;,...|Record the embedded media in the specified iPlayer episode URLs. Use with --type.
|--versions &lt;versions&gt;|versionlist &lt;versions&gt;|Version of programme to record. List is processed from left to right and first version found is downloaded. Example: &#39;--versions=audiodescribed,default&#39; will prefer audiodescribed programmes if available.

<a id="output-options"></a>

## Output Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--command, -c &lt;command&gt;|command &lt;command&gt;|Run user command after successful recording using args such as &lt;pid&gt;, &lt;name&gt; etc
|--file-prefix &lt;format&gt;|fileprefix &lt;format&gt;|The filename prefix (excluding dir and extension) using formatting fields. e.g. &#39;&lt;name&gt;-&lt;episode&gt;-&lt;pid&gt;&#39;
|--metadata &lt;type&gt;|metadata &lt;type&gt;|Create metadata info file after recording. Valid types are: xbmc (or kodi), xbmc_movie (or kodi_movie), freevo, generic
|--output, -o &lt;dir&gt;|output &lt;dir&gt;|Recording output directory
|--outputradio &lt;dir&gt;|outputradio &lt;dir&gt;|Output directory for radio recordings (overrides --output)
|--outputtv &lt;dir&gt;|outputtv &lt;dir&gt;|Output directory for tv recordings (overrides --output)
|--subdir, -s|subdir 1|Put Recorded files into Programme name subdirectory
|--subdir-format &lt;format&gt;|subdirformat &lt;format&gt;|The format to be used for the subdirectory naming using formatting fields. e.g. &#39;&lt;nameshort&gt;-&lt;seriesnum&gt;&#39;
|--thumb-ext &lt;ext&gt;|thumbext &lt;ext&gt;|Thumbnail filename extension to use
|--thumbsize &lt;index&#124;width&gt;|thumbsize &lt;index&#124;width&gt;|Default thumbnail size/index to use for the current recording and metadata. index: 1-11 or width: 86,150,178,512,528,640,832,1024,1280,1600,1920
|--thumbsizecache &lt;index&#124;width&gt;|thumbsizecache &lt;index&#124;width&gt;|Default thumbnail size/index to use when building cache. index: 1-11 or width: 86,150,178,512,528,640,832,1024,1280,1600,1920
|--whitespace, -w|whitespace 1|Keep whitespace in file and directory names. Default behaviour is to replace whitespace with underscores.

<a id="pvr-options"></a>

## PVR Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--comment &lt;string&gt;||Adds a comment to a PVR search
|--pvr [pvr search name]||Runs the PVR using all saved PVR searches (intended to be run every hour from cron etc). The list can be limited by adding a regex to the command. Synonyms: --pvrrun, --pvr-run
|--pvr-add &lt;search name&gt;||Save the named PVR search with the specified search terms. Search terms required unless --pid specified. Synonyms: --pvradd
|--pvr-del &lt;search name&gt;||Remove the named search from the PVR searches. Synonyms: --pvrdel
|--pvr-disable &lt;search name&gt;||Disable (not delete) a named PVR search. Synonyms: --pvrdisable
|--pvr-enable &lt;search name&gt;||Enable a previously disabled named PVR search. Synonyms: --pvrenable
|--pvr-exclude &lt;string&gt;||Exclude the PVR searches to run by search name (regex or comma separated values). Synonyms: --pvrexclude
|--pvr-list||Show the PVR search list. Synonyms: --pvrlist
|--pvr-queue||Add currently matched programmes to queue for later one-off recording using the --pvr option. Search terms required unless --pid specified. Synonyms: --pvrqueue
|--pvr-scheduler &lt;seconds&gt;||Runs the PVR using all saved PVR searches every &lt;seconds&gt;. Synonyms: --pvrscheduler
|--pvr-single &lt;search name&gt;||Runs a named PVR search. Synonyms: --pvrsingle

<a id="config-options"></a>

## Config Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--cache-reset|cachereset 1|Reset cache to retain only latest update and discard previous contents.
|--expiry, -e &lt;secs&gt;|expiry &lt;secs&gt;|Cache expiry in seconds (default 4hrs)
|--limit-matches &lt;number&gt;|limitmatches &lt;number&gt;|Limits the number of matching results for any search (and for every PVR search)
|--nopurge|nopurge 1|Don&#39;t ask to delete programmes recorded over 30 days ago
|--prefs-add||Add/Change specified saved user or preset options
|--prefs-clear||Remove *ALL* saved user or preset options
|--prefs-del||Remove specified saved user or preset options
|--prefs-show||Show saved user or preset options
|--preset, -z &lt;name&gt;||Use specified user options preset
|--preset-list||Show all valid presets
|--profile-dir &lt;dir&gt;||Override the user profile directory/folder
|--refresh, --flush, -f|refresh 1|Refresh cache
|--refresh-abortonerror|refreshabortonerror 1|Abort cache refresh for programme type if data for any channel fails to download. Use --refresh-exclude to temporarily skip failing channels.
|--refresh-exclude &lt;channel&gt;,&lt;channel&gt;,...|refreshexclude &lt;channel&gt;,&lt;channel&gt;,...|Exclude matched channel(s) when refreshing cache (regex or comma separated values). Overrides --refresh-include-groups[-{tv,radio}] status for specified channel(s)
|--refresh-exclude-groups &lt;group&gt;,&lt;group&gt;,...|refreshexcludegroups &lt;group&gt;,&lt;group&gt;,...|Exclude channel groups when refreshing radio or tv cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;
|--refresh-exclude-groups-radio &lt;group&gt;,&lt;group&gt;,...|refreshexcludegroupsradio &lt;group&gt;,&lt;group&gt;,...|Exclude channel groups when refreshing radio cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;
|--refresh-exclude-groups-tv &lt;group&gt;,&lt;group&gt;,...|refreshexcludegroupstv &lt;group&gt;,&lt;group&gt;,...|Exclude channel groups when refreshing tv cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;
|--refresh-future|refreshfuture 1|Obtain future programme schedule when refreshing cache
|--refresh-include &lt;channel&gt;,&lt;channel&gt;,...|refreshinclude &lt;channel&gt;,&lt;channel&gt;,...|Include matched channel(s) when refreshing cache (regex or comma separated values). Overrides --refresh-exclude-groups[-{tv,radio}] status for specified channel(s)
|--refresh-include-groups &lt;group&gt;,&lt;group&gt;,...|refreshincludegroups &lt;group&gt;,&lt;group&gt;,...|Include channel groups when refreshing radio or tv cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;
|--refresh-include-groups-radio &lt;group&gt;,&lt;group&gt;,...|refreshincludegroupsradio &lt;group&gt;,&lt;group&gt;,...|Include channel groups when refreshing radio cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;
|--refresh-include-groups-tv &lt;group&gt;,&lt;group&gt;,...|refreshincludegroupstv &lt;group&gt;,&lt;group&gt;,...|Include channel groups when refreshing tv cache (comma-separated values).  Valid values: &#39;national&#39;, &#39;regional&#39;, &#39;local&#39;
|--refresh-limit &lt;days&gt;|refreshlimit &lt;days&gt;|Number of days of programmes to cache (max: 30)
|--refresh-limit-radio &lt;days&gt;|refreshlimitradio &lt;days&gt;|Number of days of radio programmes to cache. Makes cache updates VERY slow. Default: 7 Min: 1 Max: 30
|--refresh-limit-tv &lt;days&gt;|refreshlimittv &lt;days&gt;|Number of days of TV programmes to cache. Makes cache updates VERY slow. Default: 7 Min: 1 Max: 30
|--skipdeleted|skipdeleted 1|Skip the download of metadata/thumbs/subs if the media file no longer exists. Use with --history &amp; --metadataonly/subsonly/thumbonly.
|--webrequest &lt;urlencoded string&gt;|webrequest &lt;urlencoded string&gt;|Specify all options as a urlencoded string of &quot;name=val&amp;name=val&amp;...&quot;

<a id="external-program-options"></a>

## External Program Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--atomicparsley &lt;path&gt;|atomicparsley &lt;path&gt;|Location of AtomicParsley binary
|--ffmpeg &lt;path&gt;|ffmpeg &lt;path&gt;|Location of ffmpeg binary.
|--ffmpeg-obsolete|ffmpegobsolete 1|Indicates you are using an obsolete version of ffmpeg (&lt;0.7) that does not support the -loglevel or -stats options, so  --quiet, --verbose and --debug will not be applied to ffmpeg.

<a id="tagging-options"></a>

## Tagging Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--no-artwork|noartwork 1|Do not embed thumbnail image in output file. Also removes existing artwork. All other metadata values will be written.
|--no-tag|notag 1|Do not tag downloaded programmes
|--tag-format-show|tag_formatshow|Format template for programme name in metadata (use substitution parameters). Default: none
|--tag-format-title|tag_formattitle|Format template for episode title in metadata (use substitution parameters). Default: none
|--tag-isodate|tag_isodate 1|Use ISO8601 dates (YYYY-MM-DD) in album/show names and track titles
|--tag-podcast|tag_podcast 1|Tag downloaded radio and tv programmes as iTunes podcasts (requires MP3::Tag module for AAC/MP3 files)
|--tag-podcast-radio|tag_podcast_radio 1|Tag only downloaded radio programmes as iTunes podcasts (requires MP3::Tag module for AAC/MP3 files)
|--tag-podcast-tv|tag_podcast_tv 1|Tag only downloaded tv programmes as iTunes podcasts
|--tag-utf8|tag_utf8 1|Use UTF-8 encoding for non-ASCII characters in AtomicParsley parameter values (Linux/Unix/OS X only). Use only if auto-detect fails.

<a id="misc-options"></a>

## Misc Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--encoding-console-in &lt;name&gt;||Character encoding for standard input (currently unused). Encoding name must be known to Perl Encode module. Default (only if auto-detect fails): Linux/Unix/OSX = UTF-8, Windows = cp850
|--encoding-console-out &lt;name&gt;||Character encoding used to encode search results and other output. Encoding name must be known to Perl Encode module. Default (only if auto-detect fails): Linux/Unix/OSX = UTF-8, Windows = cp850
|--encoding-locale &lt;name&gt;||Character encoding used to decode command-line arguments. Encoding name must be known to Perl Encode module. Default (only if auto-detect fails): Linux/Unix/OSX = UTF-8, Windows = cp1252
|--encoding-locale-fs &lt;name&gt;||Character encoding used to encode file and directory names. Encoding name must be known to Perl Encode module. Default (only if auto-detect fails): Linux/Unix/OSX = UTF-8, Windows = cp1252
|--index-concurrent|indexconcurrent 1|Perform fork()-based concurrent (i.e., faster) indexing when web scraping TV schedules only. Requires --ybbcy and Parallel::ForkManager Perl module. Not supported on Windows.
|--index-maxconn &lt;number&gt;|indexmaxconn &lt;number&gt;|Maximum number of forks (connections) to use for concurrent indexing. Requires --index-concurrent. Default: 4 Max: 10
|--no-scrape-versions|noscrapeversions 1|Do not scrape episode web pages as extra measure to find audiodescribed/signed versions.
|--trim-history &lt;# days to retain&gt;|trimhistory &lt;# days to retain&gt;|Remove download history entries older than number of days specified in option value.  Cannot specify 0 - use &#39;all&#39; to completely delete download history
|--ybbcy|ybbcy 1|Use alternate programme indexing and metadata retrieval if the BBC removes its XML data sources. TV programme indexing will be extremely slow. Some metadata will be missing or incorrect.

<a id="deprecated-options"></a>

## Deprecated Options

|Command line|Options file|Description|
|------------|------------|-----------|
|--aactomp3|aactomp3 1|Transcode AAC audio to MP3 with ffmpeg (CBR appropriate for mode unless --mp3vbr is specified).  Applied only to radio programmes. (Synonyms: --mp3)
|--avi|avi 1|Output video in AVI container instead of MP4. There is no metadata tagging support for AVI output.
|--category &lt;string&gt;|category &lt;string&gt;|Narrow search to matched categories (regex or comma separated values). Supported only for podcasts (not tv or radio programmes).
|--check-duration|checkduration 1|Print message showing recorded duration, expected duration and difference between them. Ignored when recording live streams.
|--email &lt;address&gt;|email &lt;address&gt;|Email HTML index of matching programmes to specified address
|--email-password &lt;password&gt;|emailpassword &lt;password&gt;|Email password
|--email-port &lt;port number&gt;|emailport &lt;port number&gt;|Email port number (default: appropriate port for --email-security)
|--email-security &lt;TLS&#124;SSL&gt;|emailsecurity &lt;TLS&#124;SSL&gt;|Email security TLS, SSL (default: none)
|--email-sender &lt;address&gt;|emailsender &lt;address&gt;|Optional email sender address
|--email-smtp &lt;hostname&gt;|emailsmtp &lt;hostname&gt;|SMTP server IP address to use to send email (default: localhost)
|--email-user &lt;username&gt;|emailuser &lt;username&gt;|Email username
|--exclude-category &lt;string&gt;|excludecategory &lt;string&gt;|Narrow search to exclude matched categories (regex or comma separated values). Supported only for podcasts (not tv or radio programmes).
|--fatfilename|fatfilename 1|Remove FAT forbidden characters in file and directory names.  Always applied on Windows. Overrides --punctuation.
|--ffmpeg-liveradio-opts &lt;options&gt;|ffmpegliveradioopts &lt;options&gt;|Add custom options to ffmpeg re-muxing for liveradio
|--ffmpeg-livetv-opts &lt;options&gt;|ffmpeglivetvopts &lt;options&gt;|Add custom options to ffmpeg re-muxing for livetv
|--ffmpeg-radio-opts &lt;options&gt;|ffmpegradioopts &lt;options&gt;|Add custom options to ffmpeg re-muxing for radio
|--ffmpeg-tv-opts &lt;options&gt;|ffmpegtvopts &lt;options&gt;|Add custom options to ffmpeg re-muxing for tv
|--fxd &lt;file&gt;|fxd &lt;file&gt;|Create Freevo FXD XML of matching programmes in specified file
|--hfsfilename|hfsfilename 1|Remove colons in file and directory names. Prevents OS X Finder displaying colon as forward slash. Always applied on OS X. Overrides --punctuation.
|--hls-ffmpeg|hlsffmpeg 1|Use ffmpeg instead of built-in HLS downloader. Ignored for downloading on-demand radio programmes, which use DASH downloader. 320k on-demand radio programmes cannot be streamed with --hls-ffmpeg.
|--hls-ffmpeg-encode|hlsffmpegencode 1|Make ffmpeg HLS downloader re-encode streams. For old versions of ffmpeg (&lt;2.5). May record slower than real time and may not be able to stream higher-quality media.
|--hls-liveradio-opts &lt;options&gt;|hlsliveradioopts &lt;options&gt;|Add custom options to ffmpeg HLS download re-muxing for liveradio
|--hls-livetv-opts &lt;options&gt;|hlslivetvopts &lt;options&gt;|Add custom options to ffmpeg HLS download encoding for livetv
|--hls-radio-opts &lt;options&gt;|hlsradioopts &lt;options&gt;|Add custom options to ffmpeg HLS download re-muxing for radio
|--hls-tv-opts &lt;options&gt;|hlstvopts &lt;options&gt;|Add custom options to ffmpeg HLS download re-muxing for tv
|--html &lt;file&gt;|html &lt;file&gt;|Create basic HTML index of matching programmes in specified file
|--id3v2 &lt;path&gt;|id3v2 &lt;path&gt;|Location of id3v2 or id3tag binary
|--isodate|isodate 1|Use ISO8601 dates (YYYY-MM-DD) in filenames and subdirectory paths. Default: true
|--keep-all|keepall 1|Keep whitespace, all possible punctuation and non-ASCII characters in file and directory names. Shortcut for: --whitespace --non-ascii --punctuation.
|--list &lt;categories&#124;channel&gt;|list &lt;categories&#124;channel&gt;|Show a list of available categories/channels for the selected type and exit
|--listplugins|listplugins 1|Display a list of currently available plugins or programme types
|--liveradio-intl|liveradiointl 1|Force use of hard-coded international streams for HLS live radio.  Ignored for World Service
|--liveradio-uk|liveradiouk 1|Force use of hard-coded UK streams for HLS live radio (overrides --liveradio-intl). Ignored for World Service
|--liveradiomode &lt;mode&gt;,&lt;mode&gt;,...|liveradiomode &lt;mode&gt;,&lt;mode&gt;,...|Live Radio recording modes (overrides --modes): hafhigh,hafstd,hafmed,haflow,shoutcastmp3std,shoutcastaachigh (R3 only, UK only). Shortcuts: worst,worse,good,vgood,better,best,haf,shoutcast. (default=hafhigh,hafstd,hafmed,haflow)
|--livetvmode &lt;mode&gt;,&lt;mode&gt;,...|livetvmode &lt;mode&gt;,&lt;mode&gt;,...|Live TV recording modes (overrides --modes): hvfhd,hvfsd,hvfvhigh,hvfhigh,hvfstd,hvflow. Shortcuts: worst,worse,good,vgood,better,best,hvf. (default=hvfhd,hvfsd,hvfvhigh,hvfhigh,hvfstd,hvflow)
|--localfilesdirs &lt;dir&gt;[,dir,]|localfilesdirs &lt;dir&gt;[,dir,]|Directories/Folders to scan for new files
|--mediaselector &lt;identifier&gt;|mediaselector &lt;identifier&gt;|Identifier of mediaselector API to use when searching for media streams. One of: 4,5 Default: 5
|--mkv|mkv 1|Output video in MKV container instead of MP4. There is no metadata tagging support for MKV output.
|--mp3vbr &lt;vbr mode&gt;|mp3vbr &lt;vbr mode&gt;|Set LAME VBR mode to N (0 to 9) for AAC transcoding. 0 = target bitrate 245 Kbit/s, 9 = target bitrate 65 Kbit/s (requires --aactomp3). Applied only to radio programmes.
|--multimode|multimode 1|Allow the recording of more than one mode for the same programme - WARNING: will record all specified/default modes!!
|--mythtv &lt;file&gt;|mythtv &lt;file&gt;|Create Mythtv streams XML of matching programmes in specified file
|--non-ascii, --na|nonascii 1|Keep non-ASCII characters in file and directory names. Default behaviour is to remove all non-ASCII characters.
|--nowrite, -n|nowrite 1|No writing of file to disk (use with -x to prevent a copy being stored on disk)
|--outputliveradio &lt;dir&gt;|outputliveradio &lt;dir&gt;|Output directory for live radio recordings (overrides --output)
|--outputlivetv &lt;dir&gt;|outputlivetv &lt;dir&gt;|Output directory for live tv recordings (overrides --output)
|--outputlocalfiles &lt;dir&gt;|outputlocalfiles &lt;dir&gt;|Output directory for localfiles recordings (overrides --output)
|--outputpodcast &lt;dir&gt;|outputpodcast &lt;dir&gt;|Output directory for podcast recordings (overrides --output)
|--player &#39;&lt;command&gt; &lt;options&gt;&#39;|player &lt;options&gt;&#39;|Use specified command to directly play the stream
|--punctuation, --pu|punctuation 1|Keep punctuation characters and symbols in file and directory names, with ellipsis always replaced by underscore. Default behaviour is to remove all punctuation and symbols except underscore, hyphen and full stop. Overridden by --fatfilename and --hfsfilename.
|--rtmp-radio-opts &lt;options&gt;|rtmpradioopts &lt;options&gt;|Add custom options to rtmpdump for radio
|--rtmp-tv-opts &lt;options&gt;|rtmptvopts &lt;options&gt;|Add custom options to rtmpdump for tv
|--rtmpdump &lt;path&gt;|rtmpdump &lt;path&gt;|Location of rtmpdump binary. Synonyms: --flvstreamer
|--rtmpport &lt;port&gt;|rtmpport &lt;port&gt;|Override the RTMP port (e.g. 443)
|--shoutcast-liveradio-opts &lt;options&gt;|shoutcastliveradioopts &lt;options&gt;|Add custom options to ffmpeg Shoutcast download re-muxing for liveradio
|--stdout, -x|stdout 1|Additionally stream to STDOUT (so you can pipe output to a player)
|--stream|stream 1|Stream to STDOUT (so you can pipe output to a player)
|--swfurl &lt;URL&gt;|swfurl &lt;URL&gt;|URL of Flash player used by rtmpdump for verification.  Only use if default Flash player URL is not working.
|--symlink &lt;file&gt;|symlink &lt;file&gt;|Create symlink to &lt;file&gt; once we have the header of the recording
|--tag-cnid|tag_cnid 1|Use AtomicParsley --cnID argument (if supported) to add catalog ID used for combining HD and SD versions in iTunes
|--tag-fulltitle|tag_fulltitle 1|Prepend album/show title to track title
|--tag-hdvideo|tag_hdvideo 1|AtomicParsley accepts --hdvideo argument for HD video flag
|--tag-id3sync|tag_id3sync 1|Save ID3 tags for MP3 files in synchronised form. Provides workaround for corruption of thumbnail images in Windows. Has no effect unless using MP3::Tag Perl module.
|--tag-longdesc|tag_longdesc 1|AtomicParsley accepts --longdesc argument for long description text
|--tag-longdescription|tag_longdescription 1|AtomicParsley accepts --longDescription argument for long description text
|--tag-longepisode|tag_longepisode 1|Use &lt;episode&gt; (incl. episode number) instead of &lt;episodeshort&gt; for track title
|--tag-longtitle|tag_longtitle 1|Prepend &lt;series&gt; (if available) to track title. Ignored with --tag-fulltitle.
|--tag-shortname|tag_shortname 1|Use &lt;nameshort&gt; instead of &lt;name&gt; for album/show title
|--xml-alpha|xmlalpha 1|Create freevo/Mythtv menu sorted alphabetically by programme name
|--xml-channels|xmlchannels 1|Create freevo/Mythtv menu of channels -&gt; programme names -&gt; episodes
|--xml-names|xmlnames 1|Create freevo/Mythtv menu of programme names -&gt; episodes
