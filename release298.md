## get_iplayer 2.98 Release Notes

## Read First

- Deprecated features have been removed in this release. Read the "Removed" section below before upgrading in case you wish to stay with get_iplayer 2.97 in order to retain access to removed features. However, get_iplayer 2.97 is no longer supported.
- Packagers - get_iplayer no longer uses the following:
	- External programs:
		- id3v2
	- Perl modules:
		- Authen::SASL
		- MP3::Info
		- MP3::Tag
		- Net::SMTP::SSL
		- Net::SMTP::TLS
		- Net::SMTP::TLS::ButMaintained

	If your package includes any of these as dependencies, you can remove them.
	
	Remaining dependencies are:

	- External programs:
		- atomicparsley
		- ffmpeg
		- rtmpdump
	- Perl modules:
		- LWP (incl. LWP::Protocol::https)
		- XML::LibXML
		- XML::Simple

- If you haven't already read the release notes for get_iplayer 2.97, [read them now](release297).
- If you haven't already read the release notes for get_iplayer 2.96, [read them now](release296).
- If you haven't already read the release notes for get_iplayer 2.95, [read them now](release295).

## New/Changed

### 1. Restored 25fps as default for TV programmes

There haven't been any more reports of the corrupted **hls** streams that were causing problems in July-August, so get_iplayer has reverted to using 25fps TV streams by default. This is the equivalent of the the `--tvmode=tv25fps` shortcut introduced with get_iplayer 2.96. You can still use that shortcut, but it is now redundant since it is the default setting. Be aware that some corrupted **hls** streams from July-August (and perhaps earlier) may still exist on the iPlayer service.

### 2. Use new --fps50 option to access 50fps streams

Access to 50fps TV streams is now configured with a new `--fps50` option. If you use that option, 50fps streams will be used in preference to 25fps streams where both are available for a given video size. Without the `--fps50` option, 50fps streams will never be used unless you specify the associated recording modes specifically.

- With `--tvmode=hvf` or `--tvmode=dvf`, no HD streams will be available without `--fps50` since there are no HD 25fps streams for those formats.
- Some programmes that are not available in HD may have a 704x396@50fps stream. But, since it will typically not have the best video size available - and thus won't be used by defauilt - you will need to target that 50fps stream explicitly by using `--tvmode=good --fps50`.

### 3. TV recording modes reorganised (a bit)

get_iplayer now uses a stream hierarchy organised by video size rather than bit rate. See [Recording Quality](modes) and [Recording Modes Reference](modesref). Some recording modes have been renamed to accomodate the new hierarchy. If you are using individual modes (not recommended), you can still use the old names, but they will automatically be remapped to the new values and a warning will be printed.

TV modes remapped:

		hlshigh   -> hlsstd
		hlslow    -> hlsxstd
		hvfvhigh  -> hvfhigh (NOTE: This is a bug. hvfvhigh should be remapped to hvfxsd. Fixed in 2.99.)
		hvfstd    -> hvflow
		flashhigh -> flashstd
		flashlow  -> flashxstd

The smallest video size now available is 512x288.

### 4. DASH TV support

get_iplayer now supports downloading DASH streams for on-demand TV programmes, to go with existing DASH support for radio. These streams are available using the **dvf** mode prefix (think **D**ASH **V**ideo **F**actory). The stream characteristics are the same as **hvf** streams. For each video size, **hvf** streams are used in preference to **dvf** streams for the present, but **dvf** will likely become the preferred format in a future release, so it is in your interest to test it (use `--tvmode=dvf`). There are a couple of things to keep in mind:

- ffmpeg 3.0 or higher is required to remux **dvf** downloads to MP4. avconv will not work, nor will earlier releases of ffmpeg.
- The audio and video for **dvf** streams must be downloaded separately (files have `.raw.m4a` and `.raw.m4v` extensions). That means if you use `--raw` with `--command` for **dvf** streams (not recommended), you will need to account for having two files to process. These are referenced with the new `<rawaudio>` and `<rawvideo>` substitution parameters, which only work with **dvf** downloads. You should use `--tvmode=dvf` to explicitly screen out **hvf** and **hls** streams, which will not work with `<rawaudio>` and `<rawvideo>`.

### 5. DASH radio modes renamed

With the addition of DASH TV support, DASH radio streams are now designated with the **daf** mode prefix (think **D**ASH **A**udio **F**actory). If you use the old **dash** prefix, it will automatically be remapped to the new value and a warning will be printed.

### 6. HLS/DASH downloads resumable across sessions

The HLS/DASH downloader can now resume downloads interrupted by dropped connections or other problems. You only need to re-run the exact same get_iplayer command and it will attempt to pick up where the previous download left off. This is accomplished through the use of a temporary file that stores download parameters and a log of already-downloaded segments. 

- The temporary file is created in the programme's output directory and has the same file prefix with a .txt extension. 
- The temporary .txt file is retained in the event of a complete download failure, but it can safely be deleted. The download will restart from the beginning in that case.
- The requested PID, version, mode and start/stop times must be the same for a partial download to be resumed
- If any problems are encountered in attempting to resume a download, get_iplayer will automatically restart the download from the beginning.
- The resume functionality can be suppressed with the `--no-resume` option.

### 7. Other changes

- get_iplayer now verifies that the size of each downloaded HLS/DASH stream segment matches the size reported by the CDN web server. If they don't match, an "Unexpected size for segment" message is displayed and the download is retried. This verification can be suppressed with the `--no-verify` option, but you may find the resulting file has gaps or corrupted segments.
- You can now configure separate custom commands for post-processing TV and radio programmes. Use the new `--command-tv` and `--command-radio` options. They will override `--command` if specified.
- get_iplayer now attempts to check your ffmpeg version and enables the `--raw` option if it is not suitable for converting the downloaded file to MP4. 
	- If the version cannot be determined (e.g., from a snapshot build), a warning is issued but MP4 conversion is still attempted. 
	- You can override the ffmpeg checks with the `--ffmpeg-force` option, which forces get_iplayer to attempt MP4 conversion for any downloaded file with whatever version of ffmpeg you are using.
	- This will only be a potential issue for users of some older Linux distros, who will be required to install a third-party build of ffmpeg. Windows and macOS users are already supplied with ffmpeg 3.0, and most recent Linux and BSD releases also provide ffmpeg 3.0 or higher.
- The various download progress displays are now suppressed in the Web PVR Manager and when capturing get_iplayer output to a file. The progress displays can be forced into a file with the new `--log-progress` option.
- HLS/DASH download progress values are now expressed in binary units to conform with the underlying arithmetic.
- If you use `--raw` with radio programmes, the output files from the default **daf** streams are now saved with a `.raw.m4a` extension rather than just `.m4a`. This distinguishes them from the normal remuxed and tagged output files.
- You can now use `--pid <series-pid> --pid-recursive` with `--pvr-add`. This has one very limited purpose: using the pvr functionality to download timed-release BBC Three series. Don't use it for any other programmes.
- Temporary files used to store downloaded media streams are retained if remuxing fails (e.g., if you have an obsolete version of ffmpeg) and checked on subsequent attempts. You can re-run the exact same get_iplayer command with `--force` added to attempt the remuxing again without re-downloading the media streams. The `--overwrite` option would also be required if the previous remux failed part-way through.

## Removed

The features below were deprecated in get_iplayer 2.95 and have now been removed.

- Any remaining support for news/sport videos, other embedded media, archive sites, special collections, educational material, programme clips or any content other than whole episodes of programmes broadcast on BBC linear services within the previous 30 days, plus episodes of BBC Three programmes posted within the same period (though BBC Three programmes are not searchable).
	- Some excluded content will still be downloadable via PID or URL, but such use is no longer supported. If downloading those items via PID or URL should stop working in the future, get_iplayer will not be modified to restore access.
	- Recursive downloading is still supported, but if for some reason any episodes older than 30 days can no longer be downloaded, get_iplayer will not be modified to restore access.
	- Programme clips are no longer included in recursive downloading. Although many will still be downloadable via PID or URL, such use is no longer supported. If downloading clips via PID or URL should stop working in the future, get_iplayer will not be modified to restore access.
	- For content not supported by get_iplayer try [youtube-dl](https://rg3.github.io/youtube-dl/).
- The `podcast` programme type
	- You can use a web browser or podcatcher application for BBC podcasts
	- BBC podcasts are found at <http://www.bbc.co.uk/podcasts>
	- A full OPML directory is at <http://www.bbc.co.uk/podcasts.opml>
	- If you prefer the podcast edit of a radio programme, use `--version=podcast` with get_iplayer
- The `localfiles` programme type
- Streaming and recording of live programmes
	- If you don't like the BBC/Radioplayer streaming service, live radio stream links can be found at: <http://www.radiofeeds.co.uk/query.asp?feedme=BBC> 
	- If you know of a similar resource for live TV stream links (FilmOn doesn't count), post it in the [support forums](https://squarepenguin.co.uk/forums).
	- If you have a DIY bent and you speak Perl, the test harness for HLS streams in [this gist](https://gist.github.com/dinkypumpkin/7dd022d20838dd4a840b32dd919ead9c) will show you how to retrieve and/or construct live stream links.
- Streaming of on-demand programmes
	- Includes removal of "Play" links in Web PVR search results
	- Web PVR can still stream downloaded programmes
- ID3 metadata tagging (for MP3 files)
- Built-in support for alternative media output formats or containers (MP3/AVI/MKV)
	- See custom command examples in documentation for some alternatives
	- There are many applications available that can convert get_iplayer output files to MP3/AVI/MKV
	- CLI converters can be used with `--command`
- Built-in support for alternative metadata formats (Kodi/Freevo/MythTV)
	- `--metadata=generic` is the only metadata option now available
	- See custom command examples in documentation for alternative method to create Kodi .nfo files
- Built-in support for alternative search results formats (HTML/Freevo/MythTV)
- Multimode recording
- Symbolic linking of output files
- Option to use ffmpeg for downloads
- Customisation of ffmpeg options for remux
	- You can still do custom remuxing with `--command`
- Email functions
- Some obsolete tagging options (replaced by auto-configuration) - see `--tag-*` options in list below
    - Use the `--tag-format-show` and `--tag-format-title` options to customise programme/episode names in tags.
    - Replace `--tag-fulltitle` with `--tag-format-title="<title>"` or `--tag-format-title="<name>: <episodeshort>"`. Use `--tag-format-title="<name>: <episode>"` if you wish to include episode numbers.
- File name sanitisation options (replaced by uniform naming scheme)
	- All file names are now always ASCII-only, with most punctuation removed.
	- All dates in episode titles are now always converted to YYYY-MM-DD format for use in file names

#### Options removed

With the removal of deprecated features, the following options have been removed. An error will be generated if you attempt to use these on the command line. A warning will be printed if any of these are found in saved preferences.

```
--aactomp3
--avi
--email
--email-password
--email-port
--email-security
--email-sender
--email-smtp
--email-user
--fatfilename
--ffmpeg-liveradio-opts
--ffmpeg-livetv-opts
--ffmpeg-radio-opts
--ffmpeg-tv-opts
--fxd
--hfsfilename
--hls-ffmpeg
--hls-ffmpeg-encode
--hls-liveradio-opts
--hls-livetv-opts
--hls-radio-opts
--hls-tv-opts
--html
--id3v2
--isodate
--keep-all
--listplugins
--liveradio-intl
--liveradio-uk
--liveradiomode
--livetvmode
--localfilesdirs
--mediaselector
--mkv
--mp3vbr
--multimode
--mythtv
--non-ascii
--nowrite
--outputliveradio
--outputlivetv
--outputlocalfiles
--outputpodcast
--pid-recursive-noclips
--player
--punctuation
--shoutcast-liveradio-opts
--stdout
--stream
--symlink
--tag-cnid
--tag-fulltitle
--tag-hdvideo
--tag-id3sync
--tag-longdesc
--tag-longdescription
--tag-longepisode
--tag-longtitle
--tag-shortname
--xml-alpha
--xml-channels
```

## Fixed

- Fixed a bug that caused some video clips to be incorrectly marked as geoblocked
- Fixed a bug that caused spurious warning messages during recursive downloads (thanks Will Elwood)
- Fixed a bug that broke use of `--refresh-limit` on certain days of the last week in a calendar year (thanks Will Elwood)

## Support Notes

### HTTPS URLs

The BBC is on a drive to use HTTPS for all services. Programme data now includes HTTPS URLs for subtitles and DASH media sources. That means you will see twice the number of available streams for those resources in programme information listings, though the HTTPS URLs refer to duplicates of the HTTP streams.

- The HTTPS URLs have a higher priority in metadata than HTTP URLs, so they will be tried first for each recording mode. 
- Typically, only the HTTPS subtitles URL for a programme will be used.
- macOS and Windows users will have HTTPS support already installed. 
- Linux/BSD users and those with a DIY Perl installation (e.g. Perlbrew) should ensure that the `LWP::Protocol::https` Perl module (or equivalent software package) is installed.

### Rescinded deprecations

- Remove support for searching by category: Rescinded since category search still works with download history, and users should now be accustomed to it not working with programme index.
- Remove some obsolete indexing options: Rescinded since the associated options were not worth the trouble to remove. Both `--refresh-abortonerror` and `--refresh-limit` will likely be kept as long as schedule data is used for the programme index cache.

### Current deprecations

- Remove RTMP (Flash) format media streams. RTMP support will be removed in the next general release even if it is still offered by the BBC.

## Install/Upgrade

Installation information can be found here:

<https://github.com/get-iplayer/get_iplayer/wiki/installation>

## More Information

See: [get_iplayer wiki](https://github.com/get-iplayer/get_iplayer/wiki)