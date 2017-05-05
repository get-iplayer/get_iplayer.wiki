## Known Issues

**1. 2017-05-04: "Segment not available from server" warnings and failed downloads**

Numerous programmes are producing the above warning when attempting to download streams for **hls** recording modes. Since **hlshd** streams are the default for TV programmes, many users are not getting 1280x720 downloads, but rather the fallback size of 960x540 (or lower). The warning message means exactly what it says: part of the file is not available from the server. It may be that the entire file is missing on the server. This has happened before, and will likely happen again. The last time this problem arose, it affected quite a few programmes and lasted for nearly a month. There is no way to know yet whether this presages a change in the media streams available from the BBC or is merely reflective of a temporary problem in their production pipeline. Either way, there is nothing you or get_iplayer can do about it. If you really, truly can't live without 1280x720 video, you can try your luck with the 50fps streams (not available for all programmes) by adding `--fps50` to your command, but that will double the storage required for programmes. Most importantly: **DO NOT KEEP REPORTING THESE BROKEN STREAMS IN THE FORUMS**. We are well aware of the situation, but again, there is nothing get_iplayer can do about it.

**2. v3.00: Subtitles conversion fails for some programmes**

You may encounter errors like the following when downloading subtitles:

```
XPath error : Undefined namespace prefix
 error : xmlXPathCompiledEval: evaluation failed at ...
```

This is a bug that will be have to be fixed in the next release. The [v3.00 release notes](release300) and the [relevant documentation](documentation#subtitles-fail) tell you how to work around this problem

**3. v3.00: Future repeats may supersede original broadcast in cache, resulting in programmes not found in search results or not downloaded via --pid. This problem will also cause delayed or failed PVR downloads.**

If a programme is to be repeated later in the current week, that listing may supersede the cache entry for the original broadcast. This leads to search results without that programme and download attempts stopping with no output displayed because the programme is not found. Essentially, get_iplayer thinks the programme has not yet been broadcast. For such programmes, use `--future` with the CLI to download individual episodes. This problem also affects recursive recording, where the same workaround can be used. For example:

    get_iplayer --pid <xxxxxx> --future ...
    get_iplayer --pid <xxxxxx> --pid-recursive --future ...

Setting "Search Future Programmes" to "On" in the Web PVR will find the troublesome programmes in searches, but it does not appear to enable downloading those episodes. Use the CLI.

The above workarounds don't work with the PVR (CLI or Web). You can't do this:

    get_iplayer --pvr --future ...

However, the programmes in question will eventually be downloaded via PVR when the repeat broadcast date passes.  If you can't wait, download the episodes individually using `--future`. This is a bug that will be have to be fixed in the next release.

**4. v3.00: --pid-recursive saved in preferences breaks download of individual episodes with --pid**

This is a bug that will be have to be fixed in the next release. It manifests as a warning similar to:

    WARNING: Failed to fetch episode PIDs from http://www.bbc.co.uk/programmes/b08htmdj/episodes/player?page=1

and then get_iplayer stops. The workaround is to remove `--pid-recursive` from preferences until this is fixed. Only specify it on the command line when you are actually performing a recursive download, not downloading just a single episode.
