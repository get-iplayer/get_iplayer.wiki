## get_iplayer 2.99 Release Notes

## Read First

- get_iplayer 2.99 is a bug fix release.  No deprecated features have been removed. The primary purpose of this release is to restore downloading of DASH media streams that was broken by BBC changes.

- If you haven't already read the release notes for get_iplayer 2.98, [read them now](release298).
- If you haven't already read the release notes for get_iplayer 2.97, [read them now](release297).
- If you haven't already read the release notes for get_iplayer 2.96, [read them now](release296).
- If you haven't already read the release notes for get_iplayer 2.95, [read them now](release295).

## Fixed

- Implemented a workaround for a BBC change in DASH stream manifests. That change broke downloading of all DASH streams (**dvf** and **daf** recording modes) for programmes broadcast on or after 8 Feb. The problem manifested as an initial warning: 

		WARNING: Failed to download segment [0]) 

   followed by a different warning on subsequent retries similar to:

		WARNING: Invalid resume data: -1,637,0,637,0,1486640737`)

- Fixed a problem that sometimes prevented subtitles from being downloaded when using `--pid` combined with `--type=tv,radio`.
- Fixed erroneous remapping of old **hvfvhigh** recording mode to **hvfhigh**. It is now remapped to **hvfxsd**.

## Install/Upgrade

Installation information can be found here:

<https://github.com/get-iplayer/get_iplayer/wiki/installation>

## More Information

See: [get_iplayer wiki](https://github.com/get-iplayer/get_iplayer/wiki)