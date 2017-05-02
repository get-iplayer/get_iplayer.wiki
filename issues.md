## Known Issues

**1. In v3.00, subtitles conversion fails for some programmes**

You may encounter errors like the following when downloading subtitles:

```
XPath error : Undefined namespace prefix
 error : xmlXPathCompiledEval: evaluation failed at ...
```

This is a bug that will be have to be fixed in the next release. The [v3.00 release notes](release300) and the [relevant documentation](documentation#subtitles-fail) tell you how to work around this problem

**2. In v3.00, future repeats may supersede original broadcast in cache, resulting in programmes not found by search or not downloaded via --pid**

If a programme is to be repeated later in the current week, that listing may supersede the cache entry for the original broadcast. This leads to search results without the repeated programmes and download attempts stopping with no output displayed because the programme is not found (i.e., get_iplayer thinks the programme has not yet been broadcast). To find/download such programmes, use `--future` with the CLI or set "Search Future Programmes" to "On" in the Web PVR.  This problem also affects recursive recording, where the same workaround can be used. This problem affects PVR searches as well, though setting "Search Future Programmes" to "On" will not help in the Web PVR. The programmes in question will eventually be downloaded via PVR when the repeat broadcast date passes. This is a bug that will be have to be fixed in the next release.
