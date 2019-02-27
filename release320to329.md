## get_iplayer 3.20 - 3.29 Release Notes

[get_iplayer 3.20](#release320) - 2019-02-25

<a name="release320"/>

## get_iplayer 3.20 Release Notes

## Changes in 3.20

- Fixed a bug in v3.19 that caused a "Can't use an undefined value as an ARRAY reference" error when using `--pid-recursive` or `--pid-recursive-list` with programmes that have no available episodes
- Fixed a bug in v3.19 that prevented Windows users from viewing and editing PVR searches in the Web PVR Manager.
- **EDIT:** If you find that BBC Scotland programmes of interest are missing from search results, force all available BBC Scotland programmes to be indexed and cached with (ignore any 404 errors): 

        get_iplayer --refresh --refresh-include="BBC Scotland" --refresh-limit=30

v3.20 was released soon after v3.19, which was withdrawn. See the [get_iplayer 3.19 release notes](release310to319#release319) for other recent changes.

## Installation

See: <https://github.com/get-iplayer/get_iplayer/wiki/installation>

## Documentation

See: <https://github.com/get-iplayer/get_iplayer/wiki>