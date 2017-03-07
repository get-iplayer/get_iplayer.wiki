## Linux/BSD Package Installation

get_iplayer has been packaged for several distros (list below). **These packages are NOT part of get_iplayer itself and are not supported by the get_iplayer maintainer.** If you have any problems installing a packaged version of get_iplayer, or you are left with an incomplete or broken installation, contact the packager via whatever channel is appropriate for your distro.

The packages are maintained by volunteers and may not be updated for a long time after a new release of get_iplayer, thus the version of get_iplayer packaged for your system may be obsolete. You can find the version number of the latest get_iplayer release [here](https://github.com/get-iplayer/get_iplayer/releases). If the version packaged for your system is older than the latest release, you may either wait for the new release to be packaged or else remove the obsolete package and perform a [manual installation](unix). 

This page lists packages that have been updated within one month of the get_iplayer release following the one previously provided. If you find a previously-removed package has subsequently been updated, create an entry in the list below.

### Available Packages

<!--- - Arch (from [ArchLinux User Repository](https://aur.archlinux.org), [multiple packages](https://aur.archlinux.org/packages/?K=get_iplayer)) --->
- Arch (from [ArchLinux User Repository](https://aur.archlinux.org), [package info](https://aur.archlinux.org/packages/get_iplayer-git/))
<!--- - CentOS/RHEL (from [Nux Dextop](http://li.nux.ro/repos.html), [package info](https://pkgs.org/download/get_iplayer)) --->
<!--- - Debian (from [Debian testing](https://wiki.debian.org/DebianTesting), [package info](https://packages.debian.org/testing/get-iplayer)) --->
<!---      - Debian 8 (jessie) users must install a modern version of ffmpeg (3.0+), which is not available from default repositories. See ffmpeg instructions below. --->
- Fedora (from [RPMFusion](http://rpmfusion.org), [package info](https://pkgs.org/download/get_iplayer))
<!--- - FreeBSD/TrueOS (in default repos, [package info](https://www.freshports.org/net/get_iplayer/)) --->
<!--- - Mageia (in default repos, [package info](https://pkgs.org/download/get_iplayer)) --->
<!--- - NetBSD (in default repos, [package info](http://pkgsrc.se/net/get_iplayer)) --->
<!--- - NixOS (in default repos, [package info](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/get_iplayer)) --->
<!--- - OpenBSD (in default repos, [package info](http://openports.se/multimedia/get_iplayer)) --->
<!--- - OpenMandriva (in default repos, [package info](https://pkgs.org/download/get_iplayer)) --->
<!--- - openSUSE (from [openSUSE Build Service](http://software.opensuse.org), [multiple packages](https://software.opensuse.org/search?q=get_iplayer)) --->
- openSUSE (from [openSUSE Build Service](http://software.opensuse.org/search?q=get_iplayer), [package info](https://build.opensuse.org/package/show/home:malcolmlewis:openSUSE_General/get_iplayer))
    - If you have dependency errors or other problems with the ffmpeg build from the PackMan repo, see the ffmpeg instructions below to install a working build.
<!--- - PCLinuxOS (in default repos, [package info](https://pkgs.org/download/get_iplayer)) --->
- Raspbian Jessie/Raspberry Pi (from [get_iplayer Raspbian repo](http://packages.hedgerows.org.uk))
    - Raspbian Jessie users will find that ffmpeg and other dependencies are installed automatically when using the [get_iplayer Raspbian repo](http://packages.hedgerows.org.uk)
    - Raspbian users should **NOT** install the get_iplayer package in the default Raspbian repositories. It will likely be obsolete and at least partially broken. Use the get_iplayer Raspbian repo.
    - Raspbian users should **NOT** install the AtomicParsley package in the default Raspbian repositories. It will fail on some files downloaded by get_iplayer. Use the get_iplayer Raspbian repo.
<!--- - Slackware (from [SlackBuilds](https://slackbuilds.org), [package info](https://slackbuilds.org/result/?search=get_iplayer&sv=)) --->
- Ubuntu/Mint (from [get-player PPA](https://launchpad.net/~jon-hedgerows/+archive/get-iplayer))
    - Ubuntu/Mint users will find that ffmpeg, AtomicParsley, and other dependencies are installed automatically when using the [get-player PPA](https://launchpad.net/~jon-hedgerows/+archive/get-iplayer).

        **NOTE: the ffmpeg provided for Ubuntu 14.04/16.04 and Mint 17/18 via the get_iplayer PPA is not capable of converting all iPlayer formats. You are strongly encouraged to follow the instructions below to install a modern version of ffmpeg (3.0+).**
    
    - Ubuntu/Mint users should **NOT** install the get-iplayer package in the default Ubuntu/Mint repos. It will likely be obsolete and at least partially broken. It is particularly likely to be broken in long-term support releases. Use the get-iplayer PPA.
    - Ubuntu/Mint users should **NOT** install the AtomicParsley package in the default Ubuntu/Mint repositories. It will fail on some files downloaded by get_iplayer. Use the get-iplayer PPA.
    - A script is provided to launch the Web PVR Manager server. Run `get_iplayer_web_pvr` from a command prompt and open <http://127.0.0.1:1935> in your browser.

#### ffmpeg for old Linux distros

get_iplayer uses ffmpeg to convert raw downloads to MP4/M4A files. Old Linux distros or long-term support releases do not provide a modern version of ffmpeg (3.0+) that can support all of the raw formats used. In particular, users of Debian 8 (jessie) and below, Ubuntu 16.04 and below, and Mint 18.x and below must install a modern version of ffmpeg (3.0+), which is not available from default repositories. If you are not using the get_iplayer Raspbian repo to install get_iplayer on Raspberry Pi, you should also install ffmpeg 3.0+ as instructed below.

You can install a static build of the latest ffmpeg from <https://johnvansickle.com/ffmpeg>. Use the commands below as a guide to install and configure a suitable version of ffmpeg for get_iplayer. Change "64bit" to "32bit" for 32-bit systems. For Raspberry Pi, change "64bit" to "armhf-32bit" or "armel-32bit" as appropriate.  If you're not sure which, try "armhf-32bit" first. Before installing, check the version of ffmpeg supplied with your system with `ffmpeg -version`.

    wget http://johnvansickle.com/ffmpeg/releases/ffmpeg-release-64bit-static.tar.xz
    tar -xf ffmpeg-release-64bit-static.tar.xz
    sudo install -m 755 ffmpeg-*-static/ffmpeg /usr/local/bin
    get_iplayer --prefs-add --ffmpeg=/usr/local/bin/ffmpeg

These instructions should work for any Linux distro that lacks ffmpeg 3.0+. By installing a separate static build of ffmpeg, you can support get_iplayer without interfering with your system's ffmpeg or libav packages and their dependents.
