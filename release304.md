## get_iplayer 3.04 Release Notes

## Changes in 3.04

- Fixed a serious bug introduced in v3.03 that could cause MP4 conversions to be skipped when using the PVR function. **If you are using v3.03, you are strongly urged to upgrade to v3.04 immediately**.
- `--force` no longer short-circuits `--history` when searching the download history. The previous behaviour would result in an empty Recordings tab in the Web PVR Manager.
- Suppressed unnecessary warnings about future programmes when running PVR searches.

## Future changes

In the next release of get_iplayer, a full wildcard search (i.e., listing the entire cache contents) will not be performed when get_iplayer is invoked without a search string. In the unlikely event you rely on that behaviour, begin using `get_iplayer ".*"` instead (note the quotes). The Web PVR Manager already does so by default.

## Installation

See: <https://github.com/get-iplayer/get_iplayer/wiki/installation>

## Documentation

See: <https://github.com/get-iplayer/get_iplayer/wiki>
