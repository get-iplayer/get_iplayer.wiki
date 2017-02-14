## get_iplayer Recording Modes Reference

**STOP**: You almost certainly do not need the reference information contained in this document. Most users only need to configure maximum recording quality, and then only if the defaults are not acceptable. Read the [Recording Quality](modes) documentation instead and configure your maximum recording quality as described there. Only refer to this document if you need to know specifics for a particular recording mode or shortcut.

### Modes

BBC iPlayer makes programmes available in different streaming formats at multiple levels of video and audio quality. get_iplayer represents each combination of format and quality with an alphanumeric code, referred to as a "mode". The mode value is a combination of a stream type prefix and bit rate/video size suffix. You may have seen references to these: "hvf" + "hd" = "hvfhd", "dash" + "high" = "dafhigh", etc. You can find details of available recording modes [below](#mode-details), though in general you will not need to use them directly. Use shortcuts instead.

### Shortcuts

get_iplayer uses a system of recording mode shortcuts that should work for most users. A shortcut can be a stream type prefix, a quality level, or a combination of the two. A shortcut is expanded into a list of recording modes for get_iplayer to use in selecting which media stream to record. See [below](#shortcut-expansions) for details of how shortcuts are expanded into mode lists.

#### Stream types

|Prefix|Description|Usage
|------|-----------|-----
|**dvf**|MPEG-DASH (Dynamic Adaptive Streaming over HTTP)|TV
|**hvf**|HLS (Apple HTTP Live Streaming)|TV
|**hls**|HLS (Apple HTTP Live Streaming)|TV and video clips
|**tv**|Combined **hvf**, **dvf** and **hls**|TV and video clips (default)
|**daf**|MPEG-DASH (Dynamic Adaptive Streaming over HTTP)|radio
|**haf**|HLS (Apple HTTP Live Streaming)|radio
|**hlsaac**|HLS (Apple HTTP Live Streaming)|audio clips and podcast edits
|**radio**|Combined **daf**, **haf** and **hlsaac**|radio and audio clips (default)
|**flash** **[DEPRECATED]**|RTMP (Real-Time Messaging Protocol)|TV and video clips
|**flashaac** **[DEPRECATED]**|RTMP (Real-Time Messaging Protocol)|radio and audio clips

#### Quality levels

Quality level can be one of six possible values, in decreasing order of bit rate (radio) or video size (TV):

- **best**
- **better**
- **vgood**
- **good**
- **worse**
- **worst**

The stream type prefixes and quality levels can be combined, e.g. `hvfbest`, `dashworst`, but there is rarely any reason to do so. If you specify only a stream type prefix for one of the mode options (e.g., `--radiomode=daf`), you will download the best available quality for that stream type.  If you specify only a quality level for the value of one of the mode options (e.g., `--tvmode=good`), you will download the best available quality - up to the level specified - in the default mode list for the given programme type.

The quality level is treated as a maximum. If a stream at the specified level is not available, the best available lower-quality version is used. If you wish to target a specific media stream, use the desired mode directly rather than a shortcut value

The mode shortcuts are used for the `--modes`, `--tvmode` and `--radiomode` options of the get_iplayer CLI (command-line interface), the **modes**, **tvmode** and **radiomode** options in your preferences or the **Recording Modes** field in the get_iplayer WPM (Web PVR Manager). Multiple shortcuts can be specified as a comma-delimited list, with multiple values being processed from left to right. NOTE: Do not insert spaces between mode values.

<a name="mode-options"></a>
## Recording Mode Options

The recording quality for programmes is set by one of the mode options shown in the following table.  It is recommended that you set separate modes for radio and TV if you do not use the default values. If no type-specific mode (`--tvmode`, `--radiomode`) is defined, the `--modes` option (if supplied) will be used.  If you use the `--modes` option, take care to supply recording modes appropriate to the  type(s) of programmes you are downloading.  For example, using `--modes=hvfhd` in a command to download a radio programme will prevent the download from succeeding.

Mode values are supplied as a comma-separated list of values which get_iplayer processes from left to right, e.g., `--tvmode=hlshd,hlsvhigh,hlsstd` will first try hlshd, then hlsvhigh, and so on. The first mode found that matches an available media stream will be used for the download. If the download for the first mode fails, subsequent modes will be tried.

You can determine the recording modes available for a programme with `get_iplayer --info <index>|<pid>`. The listing of available modes will look like:

    modes:          original: dvfhd1,dvfhd2,dvfhd3,dvfhd4,dvfsd1,dvfsd2,dvfsd3,dvfsd4,dvfxsd1,dvfxsd2,dvfxsd3,dvfxsd4,dvfhigh1,dvfhigh2,dvfxhigh1,dvfxhigh2,dvfxhigh3,dvfxhigh4,dvflow1,dvflow2,dvflow3,dvflow4,flashhd1,flashvhigh1,flashvhigh2,flashstd1,flashstd2,flashxstd1,flashxstd2,hlshd1,hlsvhigh1,hlsstd1,hlsxstd1,hvfhd1,hvfhd2,hvfsd1,hvfsd2,hvfxsd1,hvfxsd2,hvfhigh1,hvfhigh2,hvfxhigh1,hvfxhigh2,hvflow1,hvflow2,subtitles1,subtitles2
    modesizes:      original: dvfhd1=126MB,dvfhd2=126MB,dvfhd3=126MB,dvfhd4=126MB,dvfsd1=70MB,dvfsd2=70MB,dvfsd3=70MB,dvfsd4=70MB,dvfxsd1=40MB,dvfxsd2=40MB,dvfxsd3=40MB,dvfxsd4=40MB,dvfhigh1=39MB,dvfhigh2=39MB,dvfxhigh1=21MB,dvfxhigh2=21MB,dvfxhigh3=21MB,dvfxhigh4=21MB,dvflow1=11MB,dvflow2=11MB,dvflow3=11MB,dvflow4=11MB,flashhd1=59MB,flashvhigh1=38MB,flashvhigh2=38MB,flashstd1=20MB,flashstd2=20MB,flashxstd1=13MB,flashxstd2=13MB,hlshd1=84MB,hlsvhigh1=54MB,hlsstd1=29MB,hlsxstd1=18MB,hvfhd1=197MB,hvfhd2=197MB,hvfsd1=111MB,hvfsd2=111MB,hvfxsd1=64MB,hvfxsd2=64MB,hvfhigh1=64MB,hvfhigh2=64MB,hvfxhigh1=35MB,hvfxhigh2=35MB,hvflow1=20MB,hvflow2=20MB,subtitles1=12KB,subtitles2=12KB

NOTE: The `modesizes` values are only estimates generated from programme metadata and may be quite inaccurate. The actual file sizes cannot be discovered before download.
#### Mode Options

Recording modes are configured using the options below.

|Options file|Command line|Description
|------------|------------|-----------
|modes|--modes &lt;mode&gt;,&lt;mode&gt;,...| Recording modes.  See --tvmode and --radiomode (with --long-help) for available modes and defaults. Shortcuts: tvworst,tvworse,tvgood,tvvgood,tvbetter,tvbest,radioworst,radioworse,radiogood,radiovgood,radiobetter,radiobest (default=default for programme type).
|radiomode|--radiomode &lt;mode&gt;,&lt;mode&gt;,...|Radio recording modes (overrides --modes): dafhigh,dafstd,dafmed,daflow,flashaachigh,flashaacstd,flashaaclow,hafhigh,hafstd,hafmed,haflow,hlsaacstd,hlsaaclow. Shortcuts: worst,worse,good,vgood,better,best,daf,flashaac,haf,hlsaac (default=dafhigh,hafhigh,dafstd,hafstd,hlsaacstd,dafmed,hafmed,daflow,haflow,hlsaaclow).
|tvmode|--tvmode &lt;mode&gt;,&lt;mode&gt;,...|TV recording modes (overrides --modes): dvfhd,dvfsd,dvfxsd,dvfhigh,dvfxhigh,dvflow,flashhd,flashvhigh,flashstd,flashxstd,hlshd,hlsvhigh,hlsstd,hlsxstd,hvfhd,hvfsd,hvfxsd,hvfhigh,hvfxhigh,hvflow. Shortcuts: worst,worse,vgood,better,best,dvf,flash,hls,hvf (default=hlshd,hvfxsd,hlsvhigh,hvfxhigh,hlsstd,hlsxstd,hvflow).

<a name="mode-details"></a>
## Recording Mode Details

The characteristics for all recording modes are shown below for reference: [TV Modes](#tv-modes), [Radio Modes](#radio-modes)

<a name="tv-modes"></a>
### TV Modes

Below are representative values for recordings made with each of the TV recording modes. Streams are 25fps unless indicated otherwise.

|Recording Mode|Stream Format|Video Codec|Video Size|Video FPS|Video Bit Rate|Audio Codec|Audio Bit Rate|Overall Bit Rate
|--------------|-------------|-----------|----------------|----------------|-------------|-----------|-------------|---------------
|**dvfhd**|MPEG-DASH|H.264|1280 x 720|**50**|4852 kbps|AAC|128 kbps|4991 kbps
|**dvfsd**|MPEG-DASH|H.264|960 x 540|**50**|2648 kbps|AAC|128 kbps|2787 kbps
|**dvfxsd**|MPEG-DASH|H.264|960 x 540|25|1542 kbps|AAC|96 kbps|1646 kbps
|**dvfhigh**|MPEG-DASH|H.264|704 x 396|**50**|1481 kbps|AAC|128 kbps|1604 kbps
|**dvfxhigh**|MPEG-DASH|H.264|704 x 396|25|810 kbps|AAC|96 kbps|914 kbps
|**dvflow**|MPEG-DASH|H.264|512 x 288|25|413 kbps|AAC|96 kbps|518 kbps
|**hvfhd**|HLS|H.264|1280 x 720|**50**|4852 kbps|AAC|128 kbps|4991 kbps
|**hvfsd**|HLS|H.264|960 x 540|**50**|2648 kbps|AAC|128 kbps|2787 kbps
|**hvfxsd**|HLS|H.264|960 x 540|25|1542 kbps|AAC|96 kbps|1646 kbps
|**hvfhigh**|HLS|H.264|704 x 396|**50**|1481 kbps|AAC|128 kbps|1604 kbps
|**hvfxhigh**|HLS|H.264|704 x 396|25|810 kbps|AAC|96 kbps|914 kbps
|**hvflow**|HLS|H.264|512 x 288|25|413 kbps|AAC|96 kbps|518 kbps
|**hlshd**|HLS|H.264|1280 x 720|25|2280 kbps|AAC|96 kbps|2379 kbps
|**hlsvhigh**|HLS|H.264|832 x 468|25|1404 kbps|AAC|96 kbps|1496 kbps
|**hlsstd**|HLS|H.264|640 x 360|25|700 kbps|AAC|96 kbps|801 kbps
|**hlsxstd**|HLS|H.264|640 x 360|25|416 kbps|AAC|96 kbps|516 kbps
|**flashhd** **[DEPRECATED]**|RTMP|H.264|1280 x 720|25|2301 kbps|AAC|96 kbps|2400 kbps
|**flashvhigh** **[DEPRECATED]**|RTMP|H.264|832 x 468|25|1404 kbps|AAC|96 kbps|1505 kbps
|**flashstd** **[DEPRECATED]**|RTMP|H.264|640 x 360|25|700 kbps|AAC|96 kbps|801 kbps
|**flashxstd** **[DEPRECATED]**|RTMP|H.264|640 x 360|25|416 kbps|AAC|96 kbps|516 kbps

<a name="radio-modes"></a>
### Radio Modes

Below are representative values for recordings made with each of the radio recording modes.

|Recording Mode|Stream Format|Audio Codec|Audio Bit Rate|Notes
|--------------|-------------|-----------|-------------|-----
|**dafhigh**|MPEG-DASH|AAC|320 kbps|UK only
|**dafstd**|MPEG-DASH|AAC|128 kbps|UK only
|**dafmed**|MPEG-DASH|AAC|96 kbps|UK and Intl
|**daflow**|MPEG-DASH|AAC|48 kbps|UK and Intl
|**hafhigh**|HLS|AAC|320 kbps|UK only
|**hafstd**|HLS|AAC|128 kbps|UK only
|**hafmed**|HLS|AAC|96 kbps|UK and Intl
|**haflow**|HLS|AAC|48 kbps|UK and Intl
|**hlsaacstd**|HLS|AAC|128 kbps|UK only
|**hlsaaclow**|HLS|AAC|48 kbps|UK and Intl
|**flashaachigh** **[DEPRECATED]**|RTMP|AAC|320 kbps|UK only, Radio 3 only
|**flashaacstd** **[DEPRECATED]**|RTMP|AAC|128 kbps|UK only
|**flashaaclow** **[DEPRECATED]**|RTMP|AAC|48 kbps|UK and Intl

<a name="shortcut-expansions"></a>
## Shortcut Expansions

The tables below detail how recording mode shortcuts (see [Recording Quality](modes)) are expanded into lists of mode values.

### TV Shortcuts

TV shortcut expansions depend on whether or not you use the `--fps50` option, which includes 50fps streams where available.

|Shortcut|Modes
|--------|-----
|**best**|synonym for **tvbest**
|**better**|synonym for **tvbetter**
|**vgood**|synonym for **tvvgood**
|**good**|synonym for **tvgood**
|**worse**|synonym for **tvworse**
|**worst**|synonym for **tvworst**
|**_Without --fps50_** (default)||
|**tvbest**|hlshd,hvfxsd,dvfxsd,hlsvhigh,hvfxhigh,dvfxhigh,hlsstd,hlsxstd,hvflow,dvflow
|**tvbetter**|hvfxsd,dvfxsd,hlsvhigh,hvfxhigh,dvfxhigh,hlsstd,hlsxstd,hvflow,dvflow
|**tvvgood**|hlsvhigh,hvfxhigh,dvfxhigh,hlsstd,hlsxstd,hvflow,hvflow
|**tvgood**|hvfxhigh,dvfxhigh,hlsstd,hlsxstd,hvflow,dvflow
|**tvworse**|hlsstd,hlsxstd,hvflow,dvflow
|**tvworst**|hvflow,dvflow
|**hvf**|synonym for **hvfbest**
|**hvfbest**|hvfxsd,hvfxhigh,hvflow
|**hvfbetter**|hvfxsd,hvfxhigh,hvflow
|**hvfvgood**|hvfxhigh,hvflow
|**hvfgood**|hvfxhigh,hvflow
|**hvfworse**|hvflow
|**hvfworst**|hvflow
|**dvf**|synonym for **dvfbest**
|**dvfbest**|dvfxsd,dvfxhigh,dvflow
|**dvfbetter**|dvfxsd,dvfxhigh,dvflow
|**dvfvgood**|dvfxhigh,dvflow
|**dvfgood**|dvfxhigh,dvflow
|**dvfworse**|dvflow
|**dvfworst**|dvflow
|**_With --fps50_**||
|**tvbest**|hvfhd,dvfhd,hlshd,hvfsd,dvfsd,hvfxsd,dvfxsd,hlsvhigh,hvfxhigh,dvfxhigh,hlsstd,hlsxstd,hvflow,dvflow
|**tvbetter**|hvfsd,dvfsd,hvfxsd,dvfxsd,hlsvhigh,hvfxhigh,dvfxhigh,hlsstd,hlsxstd,hvflow,dvflow
|**tvvgood**|hlsvhigh,hvfxhigh,dvfxhigh,hlsstd,hlsxstd,hvflow,hvflow
|**tvgood**|hvfhigh,dvfhigh,hvfxhigh,dvfxhigh,hlsstd,hlsxstd,hvflow,dvflow
|**tvworse**|hlsstd,hlsxstd,hvflow,dvflow
|**tvworst**|hvflow,dvflow
|**hvf**|synonym for **hvfbest**
|**hvfbest**|hvfhd,hvfsd,hvfxsd,hvfhigh,hvfxhigh,hvflow
|**hvfbetter**|hvfsd,hvfxsd,hvfhigh,hvfxhigh,hvflow
|**hvfvgood**|hvfhigh,hvfxhigh,hvflow
|**hvfgood**|hvfhigh,hvfxhigh,hvflow
|**hvfworse**|hvflow
|**hvfworst**|hvflow
|**dvf**|synonym for **dvfbest**
|**dvfbest**|dvfhd,dvfsd,dvfxsd,dvfhigh,dvfxhigh,dvflow
|**dvfbetter**|dvfsd,dvfxsd,dvfhigh,dvfxhigh,dvflow
|**dvfvgood**|dvfhigh,dvfxhigh,dvflow
|**dvfgood**|dvfhigh,dvfxhigh,dvflow
|**dvfworse**|dvflow
|**dvfworst**|dvflow
|**_Ignores --fps50_**||
|**hls**|synonym for **hlsbest**
|**hlsbest**|hlshd,hlsvhigh,hlsstd,hlsxstd
|**hlsbetter**|hlsvhigh,hlsstd,hlsxstd
|**hlsvgood**|hlsvhigh,hlsstd,hlsxstd
|**hlsgood**|hlsstd,hlsxstd
|**hlsworse**|hlsstd,hlsxstd
|**hlsworst**|hlsxstd
|**flash** **[DEPRECATED]**|synonym for **flashbest**
|**flashbest** **[DEPRECATED]**|flashhd,flashvhigh,flashstd,flashxstd
|**flashbetter** **[DEPRECATED]**|flashvhigh,flashstd,flashxstd
|**flashvgood** **[DEPRECATED]**|flashvhigh,flashstd,flashxstd
|**flashgood** **[DEPRECATED]**|flashstd,flashxstd
|**flashworse** **[DEPRECATED]**|flashstd,flashxstd
|**flashworst** **[DEPRECATED]**|flashxstd

### Radio Shortcuts

|Shortcut|Modes
|--------|-----
|**best**|synonym for **radiobest**
|**better**|synonym for **radiobetter**
|**vgood**|synonym for **radiovgood**
|**good**|synonym for **radiogood**
|**worse**|synonym for **radioworse**
|**worst**|synonym for **radioworst**
|**radiobest**|dafhigh,hafhigh,dafstd,hafstd,dafmed,hafmed,daflow,haflow
|**radiobetter**|dafstd,hafstd,dafmed,hafmed,daflow,haflow
|**radiovgood**|dafstd,hafstd,dafmed,hafmed,daflow,haflow
|**radiogood**|dafmed,hafmed,daflow,haflow
|**radioworse**|daflow,haflow
|**radioworst**|daflow,haflow
|**daf**|synonym for **dafbest**
|**dafbest**|dafhigh,dafstd,dafmed,daflow
|**dafbetter**|dafstd,dafmed,daflow
|**dafvgood**|dafstd,dafmed,daflow
|**dafgood**|dafmed,daflow
|**dafworse**|daflow
|**dafworst**|daflow
|**haf**|synonym for **hafbest**
|**hafbest**|hafhigh,hafstd,hafmed,haflow
|**hafbetter**|hafstd,hafmed,haflow
|**hafvgood**|hafstd,hafmed,haflow
|**hafgood**|hafmed,haflow
|**hafworse**|haflow
|**hafworst**|haflow
|**hlsaac**|synonym for **hlsaacbest**
|**hlsaacbest**|hlsaacstd,hlsaaclow
|**hlsaacbetter**|hlsaacstd,hlsaaclow
|**hlsaacvgood**|hlsaacstd,hlsaaclow
|**hlsaacgood**|hlsaaclow
|**hlsaacworse**|hlsaaclow
|**hlsaacworst**|hlsaaclow
|**flashaac** **[DEPRECATED]**|synonym for **flashaacbest**
|**flashaacbest** **[DEPRECATED]**|flashaachigh,flashaacstd,flashaaclow
|**flashaacbetter** **[DEPRECATED]**|flashaacstd,flashaaclow
|**flashaacvgood** **[DEPRECATED]**|flashaacstd,flashaaclow
|**flashaacgood** **[DEPRECATED]**|flashaaclow
|**flashaacworse** **[DEPRECATED]**|flashaaclow
|**flashaacworst** **[DEPRECATED]**|flashaaclow

## Modes and CDNs

BBC iPlayer programmes may be available from more than one content distribution network (CDN).  A CDN is an external provider of media streaming services and infrastructure.  get_iplayer internally differentiates between available CDNs with a number appended to recording modes.  The metadata for a radio programme might show the following:

	modes:    original: dafhigh1,dafhigh2,dafstd1,dafstd2,dafmed1,dafmed2,daflow1,daflow2

This indicates that the dash* streams are available from two CDNs. Some programmes may only be available from a single CDN:

	modes:    original: hafstd1,haflow1

The CDNs that correspond to the "1" and "2" may be different for each invocation of get_iplayer.  It is not possible to predict which CDN will be be used for a given recording.  In general it is not necessary to specifically designate a CDN when recording a programme.  If, for example, get_iplayer cannot download the dafhigh1 stream, it will roll over to the dafhigh2 stream and retry the download.

There may be times when the #1 CDN is not responding properly or rejecting connections.  You can force the use of the #2 (higher) CDN by explicitly setting your recording modes with the number appended.  An example:

	get_iplayer --get 123 --tvmode=hvfhd2,hvfhigh2

Be aware that the #2 CDN in your second attempt may correspond to the problematic #1 CDN from the previous download attempt, so a few retries may be required to get a connection to the working CDN.

If one of the iPlayer CDNs is unavailable or performing poorly, you can exclude its streams using the `--exclude-supplier` option. This option currently supports two possible values: `akamai` and `limelight`.

**NOTE:** If a CDN serves both HTTPS and HTTP stream URLs, each will receive a different number appended to the mode. For example, dvfhd1 would refer to an HTTPS URL and dvfhd2 may refer to an HTTP URL, but both point to the same media stream from the same CDN. Similar streams from an additional CDN would dvfhd3 and dvfhd4, etc. In general, you do not need to worry about this since get_iplaye will try all available CDNs in turn.

<a name="external-programs"></a>
## External Programs

The table below shows the external programmes required to download and - if applicable - convert and tag files produced from each combination of recording mode and output format used by get_iplayer.

**NOTE:** ffmpeg 3.0 or higher is required to remux **dvf** downloads. avconv and earlier versions of ffmpeg will not work.

**NOTE:** ffmpeg 2.5 or higher is required to remux **hvf** downloads. avconv and earlier versions of ffmpeg will not work.

|Type|Modes|Format|rtmpdump|ffmpeg|atomicparsley
|----|----|------|--------|------|-------------
|TV|dvfhd, dvfsd, dvfxsd, dvfhigh, dvfxhigh, dvflow|mp4 (h264/aac)|---|X|X
|TV|dvfhd, dvfsd, dvfxsd, dvfhigh, dvfxhigh, dvflow (with --raw)|fragmented m4v/m4a (separate h264/aac files)|---|---|---
|TV|hvfhd, hvfsd, hvfxsd, hvfhigh, hvfxhigh, hvflow|mp4 (h264/aac)|---|X|X
|TV|hvfhd, hvfsd, hvfxsd, hvfhigh, hvfxhigh, hvflow (with --raw)|mpegts (h264/aac)|---|---|---
|TV|hlshd, hlsvhigh, hlsstd, hlsxstd|mp4 (h264/aac)|---|X|X|---
|TV|hlshd, hlsvhigh, hlsstd, hlsxstd (with --raw)|mpegts (h264/aac)|---|---|---
|TV|flashhd, flashvhigh, flashstd, flashxstd|mp4 (h264/aac)|X|X|X|---
|TV|flashhd, flashvhigh, flashstd, flashxstd (with --raw)|flv (h264/aac)|X|---|---
|Radio|dafhigh, dafstd, dafmed, daflow|m4a (aac)|---|X|X
|Radio|dafhigh, dafstd, dafmed, daflow (with --raw)|fragmented m4a (aac)|---|X|---
|Radio|hafhigh, hafstd, hafmed, haflow|m4a (aac)|---|X|X
|Radio|hafhigh, hafstd, hafmed, haflow (with --raw)|mpegts (aac)|---|X|---
|Radio|hlsaacstd, hlsaaclow|m4a (aac)|---|X|X
|Radio|hlsaacstd, hlsaaclow (with --raw)|mpegts (aac)|---|X|---
|Radio|flashaachigh, flashaacstd, flashaaclow|m4a (aac)|X|X|X
|Radio|flashaachigh, flashaacstd, flashaaclow (with --raw)|flv (aac)|X|---|---
