## get_iplayer 3.02 Release Notes

## Changes in 3.02

- **Packagers**: get_iplayer no longer uses the XML::Simple Perl module, so you may remove it from your package dependencies.
- Added support for World Service programme PIDs beginning with "w". These WS programmes released since 11 Aug could not be downloaded because their PIDs were not recognised by get_iplayer.
- Added `--throttle=N` option (where N is in Mibit/s) to restrict bandwith usage during media file downloaded. Value may be < 1.0.
- HTTPS media URLs are no longer used by default. They are duplicates of HTTP URLs and thus may unnecessarily slow download initialisation. Use `--include-https` to bring them back.
- It is no longer necessary to specify "general" as the value of the `--metadata` option. You only need to use `--metadata`. Since "general" is the only valid value, get_iplayer now fills it in for you.
- Removed `--ffmpeg-verbose` option in favour of more general-purpose `--ffmpeg-loglevel` option, which allows setting the logging level for ffmpeg during conversion of downloaded files to MP4, e.g., `--ffmpeg-loglevel=verbose`. See ffmpeg documentation for permissible values. Default level is "fatal". This option is only useful for debugging problems with ffmpeg, so you almost certainly will never need to use it.
- Removed deprecated options: `--subsfmt`, `--noscrapeversions`, `--thumbsizecache`
- Reverted to pre-2.95 behaviour for selecting thumbnail images. Episode image is used if found, with fallback to series image. Force use of series image (with fallback to brand image) with `--thumbnail-series`.
- The default thumbnail size is now slightly larger (192x108). 
- Output now includes divider lines to demarcate programme downloads and PVR searches.
- Fixed a bug that could lead to a runaway process when parsing a corrupted HLS playlist.

## Future Changes

- In the next release of get_iplayer, the ability to specify the thumbnail size with an integer index will be removed. If you have a custom setting for `--thumbsize` that is not specified as an image width, now is your opportunity to change it.

## Installation

See: <https://github.com/get-iplayer/get_iplayer/wiki/installation>

## More Information

See: <https://github.com/get-iplayer/get_iplayer/wiki>