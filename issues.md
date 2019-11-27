## get_iplayer Known Issues

* v3.22: Typo in option spec generates error with Perl 5.16

https://github.com/get-iplayer/get_iplayer/pull/352

* v3.22: PVR is downloading TV programmes for Proms when only radio programmes specified

https://forums.squarepenguin.co.uk/showthread.php?tid=2090

* v3.22: Downloads may produce `403 Forbidden` error messages for non-VPN/non-proxy users in UK

https://forums.squarepenguin.co.uk/showthread.php?tid=2125

Downloads may produce error messages similar to the example below even if you are in UK and do not use a VPN or proxy. This only affects HLS-format streams and is due to changes made by the BBC. With default settings for recording modes, these errors can be ignored as indicated - get_iplayer will roll over to DASH-format streams for download. This condition will be remedied in the next release. Until then, the error messages can temporarily be minimised by using `--hls-lq-audio` for TV programmes and `--radiomode=dash` for radio programmes. If you do not use default settings for recording modes, temporarily adjust your values of `--modes`, `--tvmode`, or `--radiomode` as needed to use only DASH-format streams (`dvf` and `daf` modes).

```
ERROR: Failed to download URL (3/3): http://aod-hls-uk-live.akamaized.net/usp/auth/vod/piff_abr_full_audio/c37938-m000bmxy/vf_m000bmxy_deb8bbc2-3253-40f1-a818-addd496515ad.ism/vf_m000bmxy_deb8bbc2-3253-40f1-a818-addd496515ad.m3u8?__gda__=1574835722_8165af645946ec4b87140a40cb5f37ec
ERROR: Response: 403 Forbidden
ERROR: Access to this resource was blocked by the BBC
ERROR: Ignore this error if programme download is successful
```
