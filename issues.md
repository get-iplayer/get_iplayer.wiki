## Known Issues

### 1. 2017-05-06: "File segment not available from server" warnings and failed downloads

Some programmes are producing the above warning when attempting to download streams for **hls** recording modes. Since **hlshd** streams are the default for TV programmes, many users are not getting 1280x720 downloads, but rather the fallback size of 960x540 (or lower). The warning message means exactly what it says: part of the file is not available from the server. It may be that the entire file is missing on the server. If you really, truly can't live without 1280x720 video, you can try your luck with the 50fps streams (not available for all programmes) by adding `--fps50` to your command, but that will double the storage required for programmes. This assumes you are using the default settings or the "best" quality level. If not, use "hvfhd" for 50fps HD streams.

This has happened before, and will likely happen again. The last time this problem arose, it affected quite a few programmes and lasted for nearly a month. There is no way to know yet whether this presages a change in the media streams available from the BBC or is merely reflective of a temporary problem in their production pipeline. Either way, We are well aware of the situation, but there is nothing you or get_iplayer can do about it.  Most importantly: 

#### Do not report broken streams in the forums unless: a) you are using get_iplayer 3.01 or higher; b) the first broadcast of the programme was on or after 6 May.

The date cutoff is necessary to ascertain whether this problem affects new programmes or merely affected older programmes but has now been rectified.

**2017-05-13**: No broken streams for new programmes have been reported to date, so the media production problems may have been rectified. There are still numerous programmes first broadcast before 6 May with broken **hls** streams, however.

### 2. 2017-05-11: DASH streams unavailable for radio programmes [RESOLVED]

The BBC has made some changes, and as a result DASH radio streams (**daf** modes, default for radio) are not currently available to get_iplayer. HLS radio streams (**haf** modes) are still available at time of writing. If you are using default settings or the suggested shortcut settings for recording quality, you shouldn't notice any hiccups except that HLS streams may download slower. Remember to use `--exclude-supplier=akamai` or `--exclude-supplier=limelight` to skip a CDN with slow HLS streaming. If you have configured get_iplayer to download only **daf** modes, you will need to change your configuration, at least temporarily.

This could be a temporary situation, but there is no way to know. If not, the problem appears to be fixable, but the BBC are in the midst of making other changes, so there will be no changes in get_iplayer until the scope of those BBC changes is known. DASH TV streams do not appear to be affected at this time.

**2017-05-15**: This problem seems to have been rectified on the BBC side. DASH radio streams (**daf** modes) appear to be available once again.
