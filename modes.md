## get_iplayer Recording Quality

### Modes

BBC iPlayer makes programmes available in different streaming formats at multiple levels of video and audio quality. get_iplayer represents each combination of format and quality with an alphanumeric code, referred to as a "mode".  You can find details of available recording modes [here](modesref), though in general you will not need to use them directly. Most users will only need to configure the maximum recording quality for TV and radio programmes.

#### Quality levels

Recording quality level can be one of six possible values (in decreasing order of bitrate and resolution):

- **best**
- **better**
- **vgood**
- **good**
- **worse**
- **worst**

The quality is treated as a maximum. If a stream at the specified quality is not available, the best available lower-quality version is used. If you wish to target a specific media stream, use the desired [mode](modesref) directly rather than a quality level.

The quality levels are used for the `--modes`, `--tvmode` and `--radiomode` options of the get_iplayer CLI (command-line interface), the **modes**, **tvmode** and **radiomode** options in your preferences or the **Recording Modes** field in the get_iplayer WPM (Web PVR Manager).

<a name="config-quality"></a>
### Configuring maximum recording quality

By default, get_iplayer will download the best quality available for the default format for the given programme type (TV or radio). If you are using the Web PVR Manager, you should remove any previous setting in the **Recording Modes** field in order to record with the default settings.

The only decision most users will need to make is whether or not to configure a maximum quality level for recordings. Some reasons you may wish to configure a maximum quality level:

- HD TV will require 2GB+ storage per hour of video, which may be too much for your needs 
- You may feel that 320kbps is unnecessary if you only record speech radio programmes
- You only record audiodescribed programmes and do not need good video resolution

You can enforce maximum quality levels by adding the necessary settings to your preferences. Use the tables below as a guide to configure get_iplayer.

#### TV

|Max Resolution|Max Frame Rate|Max Bit Rate|Max Quality Configuration|Notes
|---|---|---|---|---
|1280x720|50fps|5Mbps|`get_iplayer --prefs-add --tvmode=best`|**default**
|960x540|50fps|3Mbps|`get_iplayer --prefs-add --tvmode=better`|
|1280x720|25fps|2.5Mbps|`get_iplayer --prefs-add --tvmode=tv25fps`|
|960x540|25fps|1.7Mbps|`get_iplayer --prefs-add --tvmode=vgood`|
|704x396|25fps|950kbps|`get_iplayer --prefs-add --tvmode=good`|
|512x288|25fps|550kbps|`get_iplayer --prefs-add --tvmode=worse`|
|384x216|25fps|340kbps|`get_iplayer --prefs-add --tvmode=worst`|

**NOTE**: For TV, the resolution and bit rate of available streams may vary slightly at a given quality level. The best variants are always tried first. Higher-quality streams may not be available for all programmes.

#### Radio

|Max Bit Rate|Max Quality Configuration|Notes
|---|---|---
|320kbps|`get_iplayer --prefs-add --radiomode=best`|**default**
|128kbps|`get_iplayer --prefs-add --radiomode=better`|
|128kbps|`get_iplayer --prefs-add --radiomode=vgood`|same as `better`
|96kbps|`get_iplayer --prefs-add --radiomode=good`|
|48kbps|`get_iplayer --prefs-add --radiomode=worse`|
|48kbps|`get_iplayer --prefs-add --radiomode=worst`|same as `worse`

**NOTE**: 96kbps is the highest bit rate available to international users.

#### Combined TV and radio

You can use the `--modes` option to configure the maximum quality level for both TV and radio. If you do so, you should employ separate quality levels for TV and radio, using a "tv" or "radio" prefix as appropriate. The table below assumes you wish to always download the best available radio streams while adjusting the maximum quality for TV, but the maximum quality for radio can be adjusted independently.

|Max Resolution|Max Frame Rate|Max Bit Rate|Max Quality Configuration|Notes
|---|---|---|---|---|---|
|1280x720|50fps|5Mbps|`get_iplayer --prefs-add --modes=tvbest,radiobest`|**default**
|960x540|50fps|3Mbps|`get_iplayer --prefs-add --modes=tvbetter,radiobest`|
|1280x720|25fps|2.5Mbps|`get_iplayer --prefs-add --modes=tv25fps,radiobest`|
|960x540|25fps|1.7Mbps|`get_iplayer --prefs-add --modes=tvvgood,radiobest`|
|704x396|25fps|950kbps|`get_iplayer --prefs-add --modes=tvgood,radiobest`|
|512x288|25fps|550kbps|`get_iplayer --prefs-add --modes=tvworse,radiobest`|
|384x216|25fps|340kbps|`get_iplayer --prefs-add --modes=tvworst,radiobest`|

NOTE: Do not insert spaces between mode values

#### Web PVR Manager

For the Web PVR Manager, use the **Recording Modes** field. The Web PVR Manager uses `--modes` behind the scenes, so configuration is much the same as the combined TV and radio settings. After entering the desired values in the **Recording Modes** field, click **Save As Default** to apply the new settings to all recordings. The table below assumes you wish to always download the best available radio streams while adjusting the maximum quality for TV, but the maximum quality for radio can be adjusted independently. 

|Max Resolution|Max Frame Rate|Max Bit Rate|Recording Modes|Notes
|---|---|---|---|---|---
|1280x720|50fps|5Mbps|`tvbest,radiobest`|**default**
|960x540|50fps|3Mbps|`tvbetter,radiobest`|
|1280x720|25fps|2.5Mbps|`tv25fps,radiobest`|
|960x540|25fps|1.7Mbps|`tvvgood,radiobest`|
|704x396|25fps|950kbps|`tvgood,radiobest`|
|512x288|25fps|550kbps|`tvworse,radiobest`|
|384x216|25fps|340kbps|`tvworst,radiobest`|

NOTE: Do not insert spaces between mode values

### Overriding configured maximum quality

There are somes circumstances in which you may wish to override the default maximum quality settings for single recordings. Any recording modes or quality levels set on the command line will override the defaults and those configured in your preferences. Some examples are listed below.

You wish to record only a programme's HD stream without fallback to lower-quality streams:

    get_iplayer --tvmode=hvfhd [...]

You wish to record only the best available 50fps stream, e.g., for a sports programme:

    get_iplayer --tvmode=hvfhd,hvfsd [...]

You wish to limit recording to best available 25fps stream for a TV programme:

    get_iplayer --tvmode=tv25fps [...]

You usually record lower-quality audio described TV programmes, but you wish to record the best available quality for a single programme:

    get_iplayer --tvmode=best [...]

You usually record HD programmes, but you wish to record lower-quality TV because your internet connection is temporarily unstable:

    get_iplayer --tvmode=good [...]

You wish to revert to the pre-2.95 default for TV programmes **[DEPRECATED]**:

    get_iplayer --tvmode=flashbetter [...]

You usually record 128kbps speech radio programmes, but you wish to record the best available quality for a music programme:

    get_iplayer --radiomode=best [...]