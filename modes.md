## get_iplayer Recording Modes

### Modes

BBC iPlayer makes programmes available in different streaming formats at multiple levels of video and audio quality. get_iplayer represents each combination of format and quality with an alphanumeric code, referred to as a "mode".  The mode value is a combination of a stream type prefix and bitrate/resolution suffix. You may have seen references to these: "hvf" + "hd" = "hvfhd", "dash" + "high" = "dashhigh", etc. You can find details of available recording modes [below](#mode-details), though in general you will not need to use them directly. Use shortcuts instead.

### Shortcuts

get_iplayer uses a system of recording mode shortcuts that should work for most users. A shortcut can be a stream type prefix, a quality level, or a combination of the two. A shortcut is expanded into a list of recording modes for get_iplayer to use in selecting which media stream to record. See [below](#shortcut-expansions) for details of how shortcuts are expanded into mode lists.

#### Stream types

|Prefix|Description|Usage
|------|-----------|-----
|**hvf**|HLS (Apple HTTP Live Streaming)|on-demand TV, live TV (default)
|**hls**|HLS (Apple HTTP Live Streaming)|on-demand TV (possibly obsolete), video clips
|**tv**|Combined **hvf** and **hls**|on-demand TV and video clips (default)
|**dash**|MPEG-DASH (Dynamic Adaptive Streaming over HTTP)|on-demand radio
|**haf**|HLS (Apple HTTP Live Streaming)|on-demand radio, live radio (default)
|**hlsaac**|HLS (Apple HTTP Live Streaming)|audio clips
|**radio**|Combined **dash**, **haf** and **hlsaac**|on-demand radio and audio clips (default)
|**flash** **[DEPRECATED]**|RTMP (Real-Time Messaging Protocol)|on-demand TV
|**flashaac** **[DEPRECATED]**|RTMP (Real-Time Messaging Protocol)|on-demand radio and audio clips
|**shoutcast**  **[DEPRECATED]**|Shoutcast MP3 (cannot be combined with quality levels)|live radio

#### Quality levels

Quality level can be one of six possible values (in order of decreasing bitrate and resolution):

- **best**
- **better**
- **vgood**
- **good**
- **worse**
- **worst**

The stream type prefixes and quality levels can be combined, e.g. `hvfbest`, `dashworst`, but there is rarely any reason to do so. If you specify only a stream type prefix for one of the mode options (e.g., `--radiomode=dash`), you will download the best available quality for that stream type.  If you specify only a quality level for the value of one of the mode options (e.g., `--tvmode=good`), you will download the best available quality - up to the level specified - in the default format for the given programme type.

The quality level is treated as a maximum. If a stream at the specified level is not available, the best available lower-quality version is used. If you wish to target a specific media stream, use the desired mode directly rather than a shortcut value

The mode shortcuts are used for the `--modes`, `--tvmode` and `--radiomode` options of the get_iplayer CLI (command-line interface), the **modes**, **tvmode** and **radiomode** options in your preferences or the **Recording Modes** field in the get_iplayer WPM (Web PVR Manager). Multiple shortcuts can be specified as a comma-delimited list, with multiple values being processed from left to right.

<a name="config-quality"></a>
### Configuring maximum recording quality

By default, get_iplayer will download the best quality available for the default format for the given programme type (TV or radio). If you are using the Web PVR Manager, you should remove any previous setting in the **Recording Modes** field in order to record with the default modes.

The only decision most users will need to make is whether or not to configure a maximum quality level for recordings. Some reasons you may wish to configure a maximum quality level:

- HD TV will require 2GB+ storage per hour of video, which may be too much for your needs 
- You may feel that 320kbps is unnecessary if you only record speech radio programmes
- You only record audiodescribed programmes and do not need good video resolution

You can enforce maximum quality levels by adding the necessary settings to your preferences. Use the tables below as a rough guide to configure your system.

#### TV

|Max Resolution|Max Frame Rate|Max Bit Rate|Max Mode|Max Quality Configuration|Notes
|---|---|---|---|---|---
|1280x720|50fps|5Mbps|hvfhd|`get_iplayer --prefs-add --tvmode=best`|**default**
|960x540|50fps|3Mbps|hvfhd|`get_iplayer --prefs-add --tvmode=better`|
|1280x720|25fps|2.5Mbps|hlshd|`get_iplayer --prefs-add --tvmode=tv25fps`|same as `hlshd,tvvgood`
|960x540|25fps|1.7Mbps|hvfvhigh|`get_iplayer --prefs-add --tvmode=vgood`|
|704x396|25fps|950kbps|hvfhigh|`get_iplayer --prefs-add --tvmode=good`|
|512x288|25fps|550kbps|hvfstd|`get_iplayer --prefs-add --tvmode=worse`|
|384x216|25fps|340kbps|hvflow|`get_iplayer --prefs-add --tvmode=worst`|

**NOTE**: For TV, get_iplayer will fall back to an **hls** mode at each quality level if the corresponding **hvf** mode is not available. This may often be the case for video clips. **hls** modes correspond to media streams with different video resolutions and bit rates than those for **hvf** modes. In particular, hlshd mode is 25fps. If get_iplayer has to fall back to **hls** modes for a recording, expect some variation from the values above. This applies to the combined TV and radio table below, as well as to the Web PVR Manager. If you're not interested in video clips and prefer to restrict your usage to **hvf** modes, you can use more specific shortcuts:

|Max Resolution|Max Frame Rate|Max Bit Rate|Max Mode|Max Quality Configuration|Notes
|---|---|---|---|---|---
|1280x720|50fps|5Mbps|hvfhd|`get_iplayer --prefs-add --tvmode=hvfbest`|**default**
|960x540|50fps|3Mbps|hvfsd|`get_iplayer --prefs-add --tvmode=hvfbetter`|
|960x540|25fps|1.7Mbps|hvfvhigh|`get_iplayer --prefs-add --tvmode=hvfvgood`|
|704x396|25fps|950kbps|hvfhigh|`get_iplayer --prefs-add --tvmode=hvfgood`|
|512x288|25fps|550kbps|hvfstd|`get_iplayer --prefs-add --tvmode=hvfworse`|
|384x216|25fps|340kbps|hvflow|`get_iplayer --prefs-add --tvmode=hvfworst`|

#### Radio

|Max Bit Rate|Max Mode|Max Quality Configuration|Notes
|---|---|---|---
|320kbps|dashhigh,hafhigh|`get_iplayer --prefs-add --radiomode=best`|**default**
|128kbps|dashstd,hafstd|`get_iplayer --prefs-add --radiomode=better`|
|128kbps|dashstd,hafstd|`get_iplayer --prefs-add --radiomode=vgood`|same as `better`
|96kbps|dashmed,hafmed|`get_iplayer --prefs-add --radiomode=good`|
|48kbps|dashlow,haflow|`get_iplayer --prefs-add --radiomode=worse`|
|48kbps|dashlow,haflow|`get_iplayer --prefs-add --radiomode=worst`|same as `worse`

**NOTE**: For radio, get_iplayer will fall back to **hlsaac** mode if the corresponding **dash** and **haf** modes are not available. This may often be the case for audio clips. get_iplayer will prefer **dash** modes to **haf** modes at each quality level. get_iplayer will automatically fall back to **haf** modes for old programmes produced before the advent of MPEG-DASH streaming. If you're not interested in audio clips or old programmes and prefer to restrict your usage to **dash** modes, you can use more specific shortcuts:

|Max Bit Rate|Max Mode|Max Quality Configuration|Notes
|---|---|---|---
|320kbps|dashhigh|`get_iplayer --prefs-add --radiomode=dashbest`|**default**
|128kbps|dashstd|`get_iplayer --prefs-add --radiomode=dashbetter`|
|128kbps|dashstd|`get_iplayer --prefs-add --radiomode=dashvgood`|same as `dashbetter`
|96kbps|dashmed|`get_iplayer --prefs-add --radiomode=dashgood`|
|48kbps|dashlow|`get_iplayer --prefs-add --radiomode=dashworse`|
|48kbps|dashlow|`get_iplayer --prefs-add --radiomode=dashworst`|same as `dashworse`

#### Combined TV and radio

You can use the `--modes` option to configure the maximum quality level for both TV and radio. If you do so, you should employ separate shortcuts for TV and radio, using a "tv" or "radio" prefix as appropriate. The table below assumes you wish to always download the best available radio streams while adjusting the maximum quality for TV, but the maximum quality for radio can be adjusted independently.

|Max Resolution|Max Frame Rate|Max Bit Rate|Max Mode|Max Quality Configuration|Notes
|---|---|---|---|---|---|
|1280x720|50fps|5Mbps|hvfhd|`get_iplayer --prefs-add --modes=tvbest,radiobest`|**default**
|960x540|50fps|3Mbps|hvfsd|`get_iplayer --prefs-add --modes=tvbetter,radiobest`|
|1280x720|25fps|2.5Mbps|hlshd|`get_iplayer --prefs-add --modes=tv25fps,radiobest`|same as `hlshd,tvvgood,radiobest`
|960x540|25fps|1.7Mbps|hvfvhigh|`get_iplayer --prefs-add --modes=tvvgood,radiobest`|
|704x396|25fps|950kbps|hvfhigh|`get_iplayer --prefs-add --modes=tvgood,radiobest`|
|512x288|25fps|550kbps|hvfstd|`get_iplayer --prefs-add --modes=tvworse,radiobest`|
|384x216|25fps|340kbps|hvflow|`get_iplayer --prefs-add --modes=tvworst,radiobest`|

#### Web PVR Manager

For the Web PVR Manager, use the **Recording Modes** field. The Web PVR Manager uses `--modes` behind the scenes, so configuration is much the same as the combined TV and radio settings. After entering the desired values in the **Recording Modes** field, click **Save As Default** to apply the new settings to all recordings. The table below assumes you wish to always download the best available radio streams while adjusting the maximum quality for TV, but the maximum quality for radio can be adjusted independently. 

|Max Resolution|Max Frame Rate|Max Bit Rate|Max Mode|Recording Modes|Notes
|---|---|---|---|---|---
|1280x720|50fps|5Mbps|hvfhd|`tvbest,radiobest`|**default**
|960x540|50fps|3Mbps|hvfsd|`tvbetter,radiobest`|
|1280x720|25fps|2.5Mbps|hlshd|`tv25fps,radiobest`|same as `hlshd,tvvgood,radiobest`
|960x540|25fps|1.7Mbps|hvfvhigh|`tvvgood,radiobest`|
|704x396|25fps|950kbps|hvfhigh|`tvgood,radiobest`|
|512x288|25fps|550kbps|hvfstd|`tvworse,radiobest`|
|384x216|25fps|340kbps|hvflow|`tvworst,radiobest`|

### Overriding configured maximum quality

There are somes circumstances in which you may wish to override the default maximum quality settings for single recordings. Any recording modes set on the command line will override the defaults and those configured in your preferences. Some examples are listed below.

You wish to record only a programme's HD stream without fallback to lower-quality streams:

    get_iplayer --tvmode=hvfhd [...]

You wish to record only the best available 50fps stream, e.g., for a sports programme:

    get_iplayer --tvmode=hvfhd,hvfsd [...]

You wish to limit recording to best available 25fps stream for a TV programme:

    # shorthand for --tvmode=hlshd,tvvgood
    get_iplayer --tvmode=tv25fps [...]

You usually record lower-quality audio described TV programmes, but you wish to record the best available quality for a single programme:

    get_iplayer --tvmode=best [...]

You usually record HD programmes, but you wish to record lower-quality TV because your internet connection is temporarily unstable:

    get_iplayer --tvmode=good [...]

You wish to revert to the pre-2.95 default for TV programmes **[DEPRECATED]**:

    get_iplayer --tvmode=flashbetter [...]

You usually record 128kbps speech radio programmes, but you wish to record the best available quality for a music programme:

    get_iplayer --radiomode=best [...]

<a name="mode-options"></a>
## Recording Mode Options

The recording quality for programmes is set by one of the mode options shown in the following table.  It is recommended that you set separate modes for radio and TV if you do not use the default values. If no type-specific mode (`--tvmode`, `--radiomode`) is defined, the `--modes` option (if supplied) will be used.  If you use the `--modes` option, take care to supply recording modes appropriate to the  type(s) of programmes you are downloading.  For example, using `--modes=hvfhd` in a command to download a radio programme will prevent the download from succeeding.

Mode values are supplied as a comma-separated list of values which get_iplayer processes from left to right, e.g., `--tvmode=hvfvhigh,hvfhigh,hvfstd,hvflow` will first try hvfvhigh, then hvfhigh, and so on. The first mode found that matches an available media stream will be used for the download. If the download for the first mode fails, subsequent modes will be tried.

#### Mode Options

Recording modes are configured using the options below.

|Options file|Command line|Description
|------------|------------|-----------
|modes|--modes &lt;mode&gt;,&lt;mode&gt;,...| Recording modes.  See --tvmode and --radiomode (with --long-help) for available modes and defaults. Shortcuts: tvworst,tvworse,tvgood,tvvgood,tvbetter,tvbest,radioworst,radioworse,radiogood,radiovgood,radiobetter,radiobest (default=default for programme type).
|radiomode|--radiomode &lt;mode&gt;,&lt;mode&gt;,...|Radio recording modes (overrides --modes): dashhigh,dashstd,dashmed,dashlow,flashaachigh,flashaacstd,flashaaclow,hafhigh,hafstd,hafmed,haflow,hlsaacstd,hlsaaclow. Shortcuts: worst,worse,good,vgood,better,best,dash,flashaac,haf,hlsaac (default=dashhigh,hafhigh,dashstd,hafstd,hlsaacstd,dashmed,hafmed,dashlow,haflow,hlsaaclow).
|tvmode|--tvmode &lt;mode&gt;,&lt;mode&gt;,...|TV recording modes (overrides --modes): flashhd,flashvhigh,flashhigh,flashstd,flashnormal,flashlow,hlshd,hlsvhigh,hlshigh,hlsstd,hlslow,hvfhd,hvfsd,hvfvhigh,hvfhigh,hvfstd,hvflow. Shortcuts: worst,worse,vgood,better,best,flash,hls,hvf (default=hvfhd,hlshd,hvfsd,hvfvhigh,hlsvhigh,hvfhigh,hlshigh,hvfstd,hlsstd,hvflow,hlslow).
|liveradiomode|--liveradiomode &lt;mode&gt;,&lt;mode&gt;,...|**[DEPRECATED]** Live Radio recording modes (overrides --modes): hafhigh,hafstd,hafmed,haflow,shoutcastmp3std,shoutcastaachigh (R3 only, UK only) Shortcuts: worst,worse,vgood,better,best,haf,shoutcast (default=hafshigh,hafstd,hafmed,haflow).
|livetvmode|--livetvmode &lt;mode&gt;,&lt;mode&gt;,...|**[DEPRECATED]** Live TV recording modes (overrides --modes): hvfhd,hvfsd,hvfvhigh,hvfhigh,hvfstd,hvflow. Shortcuts: worst,worse,vgood,good,better,best,hvf (default=hvfhd,hvfsd,hvfvhigh,hvfhigh,hvfstd,hvflow).

<a name="mode-details"></a>
## Recording Mode Details

The characteristics for all recording modes are shown below for reference: [TV Modes](#tv-modes), [Radio Modes](#radio-modes)

<a name="tv-modes"></a>
### TV Modes

Below are representative values for recordings made with each of the TV recording modes.

|Recording Mode|Stream Format|Video Codec|Video Resolution|Video Bitrate|Audio Codec|Audio Bitrate|Overall Bitrate
|--------------|-------------|-----------|----------------|-------------|-----------|-------------|---------------
|**hvfhd**|HLS **(50fps)**|H.264|1280 x 720|4780 kbps|AAC|128 kbps|4908 kbps
|**hvfsd**|HLS **(50fps)**|H.264|960 x 540|2719 kbps|AAC|128 kbps|2847 kbps
|**hvfvhigh**|HLS|H.264|960 x 540|1759 kbps|AAC|96 kbps|1855 kbps
|**hvfhigh**|HLS|H.264|704 x 396|956 kbps|AAC|96 kbps|1052 kbps
|**hvfstd**|HLS|H.264|512 x 288|551 kbps|AAC|96 kbps|647 kbps
|**hvflow**|HLS|H.264|385 x 216|390 kbps|AAC|96 kbps|486 kbps
|**hlshd**|HLS|H.264|1280 x 720|2280 kbps|AAC|96 kbps|2379 kbps
|**hlsvhigh**|HLS|H.264|832 x 468|1404 kbps|AAC|96 kbps|1496 kbps
|**hlshigh**|HLS|H.264|640 x 360|700 kbps|AAC|96 kbps|801 kbps
|**hlsstd**|HLS|H.264|640 x 360|416 kbps|AAC|96 kbps|516 kbps
|**hlslow**|HLS|H.264|512 x 288|304 kbps|AAC|96 kbps|404 kbps
|**flashhd** **[DEPRECATED]**|RTMP|H.264|1280 x 720|2301 kbps|AAC|96 kbps|2400 kbps
|**flashvhigh** **[DEPRECATED]**|RTMP|H.264|832 x 468|1404 kbps|AAC|96 kbps|1505 kbps
|**flashhigh** **[DEPRECATED]**|RTMP|H.264|640 x 360|700 kbps|AAC|96 kbps|801 kbps
|**flashstd** **[DEPRECATED]**|RTMP|H.264|640 x 360|416 kbps|AAC|96 kbps|516 kbps
|**flashlow** **[DEPRECATED]**|RTMP|H.264|512 x 288|304 kbps|AAC|96 kbps|404 kbps

<a name="radio-modes"></a>
### Radio Modes

Below are representative values for recordings made with each of the radio recording modes.

|Recording Mode|Stream Format|Audio Codec|Audio Bitrate|Notes
|--------------|-------------|-----------|-------------|-----
|**dashhigh**|MPEG-DASH|AAC|320 kbps|UK only
|**dashstd**|MPEG-DASH|AAC|128 kbps|UK only
|**dashmed**|MPEG-DASH|AAC|96 kbps|UK and Intl
|**dashlow**|MPEG-DASH|AAC|48 kbps|UK and Intl
|**hafhigh**|HLS|AAC|320 kbps|UK only
|**hafstd**|HLS|AAC|128 kbps|UK only
|**hafmed**|HLS|AAC|96 kbps|UK and Intl
|**haflow**|HLS|AAC|48 kbps|UK and Intl
|**hlsaacstd**|HLS|AAC|128 kbps|UK only
|**hlsaaclow**|HLS|AAC|48 kbps|UK and Intl
|**flashaachigh** **[DEPRECATED]**|RTMP|AAC|320 kbps|UK only, Radio 3 only
|**flashaacstd** **[DEPRECATED]**|RTMP|AAC|128 kbps|UK only
|**flashaaclow** **[DEPRECATED]**|RTMP|AAC|48 kbps|UK and Intl
|**shoutcastmp3** **[DEPRECATED]**|Shoutcast|MP3|128 kbps|live radio only, UK and Intl
|**shoutcastaac** **[DEPRECATED]**|Shoutcast|AAC|320 kbps|live radio only, UK only, Radio 3 only

<a name="shortcut-expansions"></a>
## Shortcut Expansions

The tables below detail how recording mode shortcuts are expanded into lists of mode values.

### TV Shortcuts

|Shortcut|Modes
|--------|-----
|**worst**|synonym for **tvworst**
|**worse**|synonym for **tvworse**
|**good**|synonym for **tvgood**
|**vgood**|synonym for **tvvgood**
|**better**|synonym for **tvbetter**
|**best**|synonym for **tvbest**
|**tvworst**|hvflow,hlslow
|**tvworse**|hvfstd,hlsstd,hvflow,hlslow
|**tvgood**|hvfhigh,hlshigh,hvfstd,hlsstd,hvflow,hlslow
|**tvvgood**|hvfvhigh,hlsvhigh,hvfhigh,hlshigh,hvfstd,hlsstd,hvflow,hlslow
|**tvbetter**|hvfsd,hvfvhigh,hlsvhigh,hvfhigh,hlshigh,hvfstd,hlsstd,hvflow,hlslow
|**tvbest**|hvfhd,hlshd,hvfsd,hvfvhigh,hlsvhigh,hvfhigh,hlshigh,hvfstd,hlsstd,hvflow,hlslow
|**hvfworst**|hvflow
|**hvfworse**|hvfstd,hvflow
|**hvfgood**|hvfhigh,hvfstd,hvflow
|**hvfvgood**|hvfvhigh,hvfhigh,hvfstd,hvflow
|**hvfbetter**|hvfsd,hvfvhigh,hvfhigh,hvfstd,hvflow
|**hvfbest**|hvfhd,hvfsd,hvfvhigh,hvfhigh,hvfstd,hvflow
|**hvf**|synonym for **hvfbest**
|**hlsworst**|hlslow
|**hlsworse**|hlsstd,hlslow
|**hlsgood**|hlshigh,hlsstd,hlslow
|**hlsvgood**|hlsvhigh,hlshigh,hlsstd,hlslow
|**hlsbetter**|hlsvhigh,hlshigh,hlsstd,hlslow
|**hlsbest**|hlshd,hlsvhigh,hlshigh,hlsstd,hlslow
|**hls**|synonym for **hlsbest**
|**flashworst** **[DEPRECATED]**|flashlow
|**flashworse** **[DEPRECATED]**|flashstd,flashlow
|**flashgood** **[DEPRECATED]**|flashhigh,flashstd,flashlow
|**flashvgood** **[DEPRECATED]**|flashvhigh,flashhigh,flashstd,flashlow
|**flashbetter** **[DEPRECATED]**|flashvhigh,flashhigh,flashstd,flashlow
|**flashbest** **[DEPRECATED]**|flashhd,flashvhigh,flashhigh,flashstd,flashlow
|**flash** **[DEPRECATED]**|synonym for **flashbest**

### Live TV Shortcuts

|Shortcut|Modes
|--------|-----
|**worst**|synonym for **hvfworst**
|**worse**|synonym for **hvfworse**
|**good**|synonym for **hvfgood**
|**vgood**|synonym for **hvfvgood**
|**better**|synonym for **hvfbetter**
|**best**|synonym for **hvfbest**
|**hvfworst**|hvflow
|**hvfworse**|hvfstd,hvflow
|**hvfgood**|hvfhigh,hvfstd,hvflow
|**hvfvgood**|hvfvhigh,hvfhigh,hvfstd,hvflow
|**hvfbetter**|hvfsd,hvfvhigh,hvfhigh,hvfstd,hvflow
|**hvfbest**|hvfhd,hvfsd,hvfvhigh,hvfhigh,hvfstd,hvflow
|**hvf**|synonym for **hvfbest**

### Radio Shortcuts

|Shortcut|Modes
|--------|-----
|**worst**|synonym for **radioworst**
|**worse**|synonym for **radioworse**
|**good**|synonym for **radiogood**
|**good**|synonym for **radiovgood**
|**better**|synonym for **radiobetter**
|**best**|synonym for **radiobest**
|**radioworst**|dashlow,haflow
|**radioworse**|dashlow,haflow
|**radiogood**|dashmed,hafmed,dashlow,haflow
|**radiovgood**|dashstd,hafstd,dashmed,hafmed,dashlow,haflow
|**radiobetter**|dashstd,hafstd,dashmed,hafmed,dashlow,haflow
|**radiobest**|dashhigh,hafhigh,dashstd,hafstd,dashmed,hafmed,dashlow,haflow
|**dashworst**|dashlow
|**dashworse**|dashlow
|**dashgood**|dashmed,dashlow
|**dashvgood**|dashstd,dashmed,dashlow
|**dashbetter**|dashstd,dashmed,dashlow
|**dashbest**|dashhigh,dashstd,dashmed,dashlow
|**dash**|synonym for **dashbest**
|**hafworst**|haflow
|**hafworse**|haflow
|**hafgood**|hafmed,haflow
|**hafvgood**|hafstd,hafmed,haflow
|**hafbetter**|hafstd,hafmed,haflow
|**hafbest**|hafhigh,hafstd,hafmed,haflow
|**haf**|synonym for **hafbest**
|**hlsaacworst**|hlsaaclow
|**hlsaacworse**|hlsaaclow
|**hlsaacgood**|hlsaaclow
|**hlsaacvgood**|hlsaacstd,hlsaaclow
|**hlsaacbetter**|hlsaacstd,hlsaaclow
|**hlsaacbest**|hlsaacstd,hlsaaclow
|**hlsaac**|synonym for **hlsaacbest**
|**flashaacworst** **[DEPRECATED]**|flashaaclow
|**flashaacworse** **[DEPRECATED]**|flashaaclow
|**flashaacgood** **[DEPRECATED]**|flashaaclow
|**flashaacvgood** **[DEPRECATED]**|flashaacstd,flashaaclow
|**flashaacbetter** **[DEPRECATED]**|flashaacstd,flashaaclow
|**flashaacbest** **[DEPRECATED]**|flashaachigh,flashaacstd,flashaaclow
|**flashaac** **[DEPRECATED]**|synonym for **flashaacbest**

### Live Radio Shortcuts

|Shortcut|Modes
|--------|-----
|**worst**|synonym for **hafworst**
|**worse**|synonym for **hafworse**
|**good**|synonym for **hafgood**
|**better**|synonym for **hafbetter**
|**best**|synonym for **hafbest**
|**hafworst**|hafslow
|**hafworse**|haflow
|**hafgood**|hafmed,haflow
|**hafvgood**|hafstd,hafmed,haflow
|**hafbetter**|hafstd,hafmed,haflow
|**hafbest**|hafhigh,hafstd,hafmed,haflow
|**haf**|synonym for **hafbest**
|**shoutcast** **[DEPRECATED]**|shoutcastaac,shoutcastmp3

## Modes and CDNs

BBC iPlayer programmes may be available from more than one content distribution network (CDN).  A CDN is an external provider of media streaming services and infrastructure.  get_iplayer internally differentiates between available CDNs with a number appended to recording modes.  The metadata for a radio programme might show the following:

	modes:    original: dashhigh1,dashhigh2,dashstd1,dashstd2,dashmed1,dashmed2,dashlow1,dashlow2

This indicates that the dash* streams are available from two CDNs. Some programmes may only be available from a single CDN:

	modes:    original: hafstd1,haflow1

The CDNs that correspond to the "1" and "2" may be different for each invocation of get_iplayer.  It is not possible to predict which CDN will be be used for a given recording.  In general it is not necessary to specifically designate a CDN when recording a programme.  If, for example, get_iplayer cannot download the dashhigh1 stream, it will roll over to the dashhigh2 stream and retry the download.

**NOTE:** get_iplayer does not roll over to another CDN when recording live streams.

There may be times when the #1 CDN is not responding properly or rejecting connections.  You can force the use of the #2 CDN by explicitly setting your recording modes with the "2" appended.  An example:

	get_iplayer --get 123 --tvmode=hvfhd2,hvfvhigh2

Be aware that the #2 CDN in your second attempt may correspond to the problematic #1 CDN from the previous download attempt, so a few retries may be required to get a connection to the working CDN.

If one of the iPlayer CDNs is unavailable or performing poorly, you can exclude its streams using the `--exclude-supplier` option. This option currently supports two possible values: `akamai` and `limelight`.

<a name="external-programs"></a>
## External Programs

The table below shows the external programmes required to download and - if applicable - convert and tag files produced from each combination of recording mode and output format used by get_iplayer.

**NOTE:** ffmpeg 2.5 or higher is required to re-mux **hvf** downloads. avconv and earlier versions of ffmpeg will not work.

|Type|Modes|Format|rtmpdump|ffmpeg|atomicparsley|id3v2/MP3::Tag
|----|----|------|--------|------|-------------|--------------
|TV|hvfhd, hvfsd, hvfvhigh, hvfhigh, hvfstd, hvflow|mp4 (h264/aac)|---|X|X|---
|TV|hvfhd, hvfsd, hvfvhigh, hvfhigh, hvfstd, hvflow (with --raw)|mpegts (h264/aac)|--|---|---|---
|TV|hvfhd, hvfsd, hvfvhigh, hvfhigh, hvfstd, hvflow (with --mkv)|mkv (h264/aac)|---|X|---|---
|TV|hlshd, hlsvhigh, hlshigh, hlsstd, hlslow|mp4 (h264/aac)|---|X|X|---
|TV|hlshd, hlsvhigh, hlshigh, hlsstd, hlslow (with --raw)|mpegts (h264/aac)|--|---|---|---
|TV|hlshd, hlsvhigh, hlshigh, hlsstd, hlslow (with --mkv)|mkv (h264/aac)|---|X|---|---
|TV|flashhd, flashvhigh, flashhigh, flashstd, flashlow|mp4 (h264/aac)|X|X|X|---
|TV|flashhd, flashvhigh, flashhigh, flashstd, flashlow (with --raw)|flv (h264/aac)|X|---|---|---
|TV|flashhd, flashvhigh, flashhigh, flashstd, flashlow (with --mkv)|mkv (h264/aac)|X|X|---|---
|Radio|dashhigh, dashstd, dashmed, dashlow|m4a (aac)|---|X|X|---
|Radio|dashhigh, dashstd, dashmed, dashlow (with --raw)|mpegts (aac)|---|X|---|---
|Radio|dashhigh, dashstd, dashmed, dashlow (with --aactomp3)|mp3|---|X|---|X
|Radio|hafhigh, hafstd, hafmed, haflow|m4a (aac)|---|X|X|---
|Radio|hafhigh, hafstd, hafmed, haflow (with --raw)|mpegts (aac)|---|X|---|---
|Radio|hafhigh, hafstd, hafmed, haflow (with --aactomp3)|mp3|---|X|---|X
|Radio|hlsaacstd, hlsaaclow|m4a (aac)|---|X|X|---
|Radio|hlsaacstd, hlsaaclow (with --raw)|mpegts (aac)|---|X|---|---
|Radio|hlsaacstd, hlsaaclow (with --aactomp3)|mp3|---|X|---|X
|Radio|flashaachigh, flashaacstd, flashaaclow|m4a (aac)|X|X|X|---
|Radio|flashaachigh, flashaacstd, flashaaclow (with --raw)|flv (aac)|X|---|---|---
|Radio|flashaachigh, flashaacstd, flashaaclow (with --aactomp3)|mp3|X|X|---|X
|Podcast|podcast|mp3|---|---|---|---