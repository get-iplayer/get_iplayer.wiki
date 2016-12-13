## Unix Package Installation

get_iplayer has been packaged for several distros (list below). **These packages are NOT part of get_iplayer itself and are not supported by the get_iplayer maintainer.** If you have any problems installing a packaged version of get_iplayer, or you are left with an incomplete or broken installation, contact the packager via whatever channel is appropriate for your distro.

The packages are maintained by volunteers and may not be updated for a while after a new release of get_iplayer, thus the version of get_iplayer packaged for your system may be obsolete. You can find the version number of the latest get_iplayer release [here](https://github.com/get-iplayer/get_iplayer/releases). If the version packaged for your system is older than the latest release, you may either wait for the new release to be packaged or else remove the obsolete package and perform a [manual installation](unix).

### Available Packages

- Arch (from [ArchLinux User Repository](https://aur.archlinux.org), [multiple packages](https://aur.archlinux.org/packages/?K=get_iplayer))
- CentOS/RHEL (from [Nux Dextop](http://li.nux.ro/repos.html))
- Debian (from [Debian testing](https://wiki.debian.org/DebianTesting), [package info](https://packages.debian.org/testing/get-iplayer))
    - Users of Debian 8 Jessie (and below) must install a modern version of ffmpeg, which is not available from default repositories. See Ubuntu/Mint instructions below.
- Fedora (from [RPMFusion](http://rpmfusion.org), [package info](http://rpm.pbone.net/index.php3?search=get_iplayer&stat=3&srodzaj=3))
- FreeBSD/TrueOS (in default repos, [package info](https://www.freshports.org/net/get_iplayer/))
- Mageia (in default repos, [package info](https://madb.mageia.org/package/show/application/0/name/get_iplayer))
- NetBSD (in default repos, [package info](http://pkgsrc.se/net/get_iplayer))
- NixOS (in default repos, [package info](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/get_iplayer))
- OpenBSD (in default repos, [package info](http://openports.se/multimedia/get_iplayer))
- OpenMandriva (in default repos)
- openSUSE (from [openSUSE Build Service](http://software.opensuse.org), [multiple packages](https://software.opensuse.org/search?q=get_iplayer))
- PCLinuxOS (in default repos, [package info](http://rpm.pbone.net/index.php3?stat=3&search=get_iplayer&dist%5B%5D=50&srodzaj=3))
- Raspbian Wheezy/Raspberry Pi (from [get_iplayer Raspbian Wheezy repo](http://packages.hedgerows.org.uk))
    - Do **NOT** install the get_iplayer package in the default repositories. It will likely be obsolete and at least partially broken. Use the get_iplayer Raspbian Wheezy repo.
    - Do **NOT** install the AtomicParsley package in the default repositories. It will fail on some files downloaded by get_iplayer. Use the get_iplayer Raspbian Wheezy repo.
    - A modern version of ffmpeg is required to re-mux downloaded files to MP4/M4A, but no such version is available for Raspbian Wheezy. Use `--ffmpeg=/usr/bin/avconv` to avoid the antiquated ffmpeg version supplied with Wheezy in the libav-tools package. You will also need to use `--tvmode=hls` to avoid problems re-muxing **hvf** TV streams with `avconv`, though it should still work for radio programmes. You can also use the `--raw` option to skip re-muxing altogether. The resulting .ts and .m4a files should still be playable.
- Raspbian Jessie
    - Perform a [manual installation](unix) of get_iplayer and dependencies.
    - It is unknown if the version of AtomicParsley supplied in the default repositories is usable with get_iplayer. If it doesn't work properly, remove it from your system.
    - A modern version of ffmpeg is required to re-mux downloaded MPEG-TS files to MP4/M4A, but no such version is available from the default repositories. Read this forum thread for information on how to install ffmpeg on Raspbian Jessie: <https://squarepenguin.co.uk/forums/thread-964.html>
    - The ffmpeg build referenced in the forum post requires libx264-142 (for iPlayer video), which must be installed separately.
- Slackware (from [SlackBuilds](https://slackbuilds.org), [package info](https://slackbuilds.org/result/?search=get_iplayer&sv=))
- Ubuntu/Mint (from [get-player PPA](https://launchpad.net/~jon-hedgerows/+archive/get-iplayer))
    - Ubuntu/Mint users should **NOT** install the get-iplayer package in the default Ubuntu/Mint repos. It will likely be obsolete and at least partially broken. It is particularly likely to be broken in long-term support releases. Use the get-iplayer PPA.
    - Users of Ubuntu 14.04/12.04 and Mint 17/13 must install a modern version of ffmpeg, which is not available from default repositories. Use the commands below as a guide to install and configure a suitable static build of ffmpeg. Change "64bit" to "32bit" for 32-bit systems. This does NOT apply to Ubuntu 16.04+ and Mint 18+.

            wget http://johnvansickle.com/ffmpeg/releases/ffmpeg-release-64bit-static.tar.xz
            tar -xf ffmpeg-release-64bit-static.tar.xz
            sudo install -m 755 ffmpeg-*-static/ffmpeg /usr/local/bin
            get_iplayer --prefs-add --ffmpeg=/usr/local/bin/ffmpeg