# get_iplayer 3.30 - 3.39 Release Notes

[get_iplayer 3.31](#release331) - 2023-01-21

[get_iplayer 3.30](#release330) - 2022-05-28

<a name="release331"/>

# get_iplayer 3.31 Release Notes

## Changes in 3.31

- Windows: Fixed a problem that could prevent the Web PVR Manager from launching in Windows Terminal/Windows 11. The PVR Service Manager is now launched in a new window, after which the Web PVR Manager window will close.
- Fixed a problem that could prevent cache refresh from working if a cache file was corrupted such that it contained future values in the `<timeadded>` field.
- Metadata files are no longer automatically overwritten on every download (with `--metadata` or `--metadata-only`). The `--overwrite` option is now required to replace metadata files, as with other auxiliary files.
- get_iplayer now writes distinct values for 720p and 1080p downloads in the `hdvd` MP4 atom where supported by recent versions of AtomicParsley. Some applications (e.g., Subler and Apple's TV app) can utilise the value of the `hdvd` atom when displaying file properties.

## Installation

See: <https://github.com/get-iplayer/get_iplayer/wiki/installation>

## Documentation

See: <https://github.com/get-iplayer/get_iplayer/wiki>

<a name="release330"/>

# get_iplayer 3.30 Release Notes

## Changes in 3.30

- Fixed a bug that produced audio-only downloads for some programmes when FHD quality was requested but no 1080p video was available.
- Progress display for FHD downloads only now iterates towards a closer approximation of final file size. FHD file size estimates shown with `--info` remain very inaccurate.

## Installation

See: <https://github.com/get-iplayer/get_iplayer/wiki/installation>

## Documentation

See: <https://github.com/get-iplayer/get_iplayer/wiki>
