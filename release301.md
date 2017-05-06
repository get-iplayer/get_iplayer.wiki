## get_iplayer 3.01 Release Notes

## Read First

- [Read the release notes for get_iplayer 3.00](release300)
- [Read the release notes for get_iplayer 2.99](release299)
- [Read the release notes for get_iplayer 2.98](release298)
- [Read the release notes for get_iplayer 2.97](release297)
- [Read the release notes for get_iplayer 2.96](release296)
- [Read the release notes for get_iplayer 2.95](release295)

This is primarily a bug-fix release to address problems in get_iplayer 3.00. There are other changes, however - see below.

## New/Changed

### 1. Cache updating restored to pre-3.00 behaviour

- Just after get_iplayer 3.00 was released, the BBC rolled out significant improvements in the performance of their schedule pages, which are used by get_iplayer for programme indexing. There is no longer any benefit to rationing get_iplayer to weekly cache updates by default. So, cache updates work like they did before, and are once again completely controlled by `--expiry`.
- Cache updates continue to be noticeably slower than in v2.99 or lower, though the speed seems generally acceptable. get_iplayer 3.01 still uses concurrent indexing (based on Mojolicious Perl module) to reduce update time. However, the most effective way to reduce indexing time is to eliminate channels you don't need from your cache updates. See [the relevant documentation](documentation#indexing-and-caching-features) for examples.
- The default value for "Auto-Refresh Cache Interval" in the Web PVR Manager has been changed to 4 hours, to match the CLI. You can reset it to the previous default of 1 hour if you wish.

#### Upgrading from get_iplayer 2.99 or lower

If you are upgrading from v2.99 or lower, there will be holes in your cache, i.e., some programmes will be missing from the period after your last update before the old XML data sources were removed on 2017-04-26. You can rebuild a full new cache with:

    get_iplayer --cache-rebuild --type=tv,radio

Omit the `--type` option for TV programmes only. Note that you cannot rebuild your cache from the Web PVR.

Needless to say, a cache rebuild will take a while, depending on how many channels you index. A full update of all channels could take 15 mins or more. Your mileage may vary. 

**NOTE: A cache rebuild is not required.** If you don't care about missing programmes from 2-4 weeks ago, then just let get_iplayer refresh its cache as normal.

#### Upgrading from get_iplayer 3.00

There is no requirement to perform a full cache rebuild, but you may do so if you wish. Some (but not necessarily all) cache entries with erroneous availability dates in the future (see "Fixed" below) will be fixed automatically in the normal refresh process with v3.01, and all of them will eventually move into the past and thus appear in search results as they should.. However, to avoid doubt do a full cache rebuild.

### 2. Other changes

- Added `--ffmpeg-verbose` option. The existing `--verbose` option is no longer used to enable verbose logging by ffmpeg. It can produce a huge spew of "Invalid timestamp" messages in get_iplayer output that are not of very much use. If you want the spew, use `--ffmpeg-verbose`.
- Added `--limitprefixlength` option (from @abudden). Use to truncate the file prefix to less than default value of 240. This is for users with output directory on an ecryptfs volume, where file name lengths must be limited to approximately 140 chars.

## Removed

The features below were deprecated in get_iplayer 3.00 and have now been removed.

- The `--cache-init` option. Use `--cache-rebuild` instead when upgrading, if desired.

## Fixed

- Fixed a bug that caused XPath errors when generating colour subtitles for some programmes. If you have configured get_iplayer with `--subsfmt=default` to use its old subtitles code, please remove that setting and give the new colour subtitles another try.
- Fixed a bug that caused repeat programme availability dates to overwrite those of the corresponding original broadcasts in cache, thus requiring `--future` to locate some programmes that had actually already been broadcast.
- Fixed a bug that prevented downloading invidual episodes via `--pid` when `--pid-recursive` was configured in preferences.
- Fixed an incompatibility with very old versions of XML:LibXML that caused strings like "XML::LibXML::Text=SCALAR(0x55de870)" to be written in name/episode fields in cache.
- Whitespace and type code cleanup (from @praxilian)

## Support Notes

### "Segment not available from server" errors

In the week following the release of get_iplayer 3.00, a number of streams for **hls** recording modes began to fail with "Segment not available from server" warnings. These streams have been broken by the BBC - there is nothing you or get_iplayer can do to restore them. See [Known Issues](issues) for further information. The default configuration for recording modes remains the same in v3.01, but if this proves to be a long term problem, the **hls** streams will be removed.

## Install/Upgrade

Installation information can be found here:

<https://github.com/get-iplayer/get_iplayer/wiki/installation>

## More Information

See: [get_iplayer wiki](https://github.com/get-iplayer/get_iplayer/wiki)