## Linux/BSD package installation

([Return to Installation ToC](installation))

Volunteers have packaged get_iplayer for several distros. **These packages are NOT part of get_iplayer itself and are not supported by the get_iplayer maintainer.** If you have any problems installing a packaged version of get_iplayer, or you are left with an incomplete or broken installation, contact the packager via whatever channel is appropriate for your distro. If the version packaged for your system is older than the latest release (found [here](https://github.com/get-iplayer/get_iplayer/releases)), you may either wait for the new release to be packaged or else remove the obsolete package and perform a [manual installation](unix).

### Available Packages

- **Arch** (from [ArchLinux User Repository](https://aur.archlinux.org), [multiple packages](https://aur.archlinux.org/packages/?K=get_iplayer))
- **Fedora** (from [RPMFusion](http://rpmfusion.org) Rawhide repo, [package info](http://download1.rpmfusion.org/free/fedora/development/rawhide/Everything/x86_64/os/repoview/get_iplayer.html))
- **OpenBSD** (in snapshot repo, [package info](http://cvsweb.openbsd.org/cgi-bin/cvsweb/ports/multimedia/get_iplayer/))
- **Raspbian Stretch/Raspberry Pi** (from [get_iplayer Raspbian repo](http://packages.hedgerows.org.uk))
    - Raspbian Stretch users will find that dependencies are installed automatically when using the [get_iplayer Raspbian repo](http://packages.hedgerows.org.uk)
    - Raspbian users should **NOT** install the get_iplayer package from the default Raspbian repositories. It is obsolete and broken. Use the [get_iplayer Raspbian repo](http://packages.hedgerows.org.uk).
- **Slackware** (from [Slackbuilds](https://slackbuilds.org), [package info](https://slackbuilds.org/repository/14.2/multimedia/get_iplayer/?search=get_iplayer))
- **Ubuntu/Mint** (from [get-player PPA](https://launchpad.net/~jon-hedgerows/+archive/get-iplayer))
    - Ubuntu/Mint users will find that ffmpeg, AtomicParsley, and other dependencies are installed automatically when using the [get-player PPA](https://launchpad.net/~jon-hedgerows/+archive/get-iplayer).

        **NOTE: the ffmpeg provided for Ubuntu 14.04 and Mint 17 via the get_iplayer PPA converts some, but not all, iPlayer formats. You are strongly encouraged to follow the instructions below to install a modern version of ffmpeg (3.0+).**
    
    - Ubuntu/Mint users should **NOT** install the get-iplayer, AtomicParsley or ffmpeg packages from the default Ubuntu/Mint repos. They are obsolete and at least partially broken.  Use the [get-player PPA](https://launchpad.net/~jon-hedgerows/+archive/get-iplayer).
    - A script is provided to launch the Web PVR Manager server. Run `get_iplayer_web_pvr` from a command prompt and open <http://127.0.0.1:1935> in your browser.
- **Distros with snap support** (from [Snapcraft Store](https://snapcraft.io/get-iplayer) or [uApp Explorer](https://uappexplorer.com/snap/ubuntu/get-iplayer))

### External programs

#### ffmpeg for old Linux distros

get_iplayer uses ffmpeg to convert raw downloads to MP4/M4A files. Old Linux distros and old long-term support releases do not provide a modern version of ffmpeg (3.0+) that can support all of the raw formats used. In particular, users of Debian 8 (jessie) and earlier, Ubuntu 14.04 and earlier, and Mint 17.x and earlier must install a modern version of ffmpeg (3.0+), which is not available from default repositories.

You can install a static build of the latest ffmpeg from <https://johnvansickle.com/ffmpeg>. Use the commands below as a guide to install and configure a suitable version of ffmpeg for get_iplayer. Change "64bit" to "32bit" for 32-bit systems. For Raspbian Jessie or earlier, change "64bit" to "armhf-32bit" or "armel-32bit" as appropriate.  If you're not sure which, try "armhf-32bit" first. Before installing, check the version of ffmpeg supplied with your system with `ffmpeg -version`.

    wget http://johnvansickle.com/ffmpeg/releases/ffmpeg-release-64bit-static.tar.xz
    tar -xf ffmpeg-release-64bit-static.tar.xz
    sudo install -m 755 ffmpeg-*-static/ffmpeg /usr/local/bin
    get_iplayer --prefs-add --ffmpeg=/usr/local/bin/ffmpeg

These instructions should work for any Linux distro that lacks ffmpeg 3.0+. By installing a separate static build of ffmpeg, you can support get_iplayer without interfering with your system's ffmpeg or libav packages and their dependencies.

#### AtomicParsley for old Linux distros

get_iplayer uses AtomicParsley to add metadata tags to downloaded media files, but some distros only provide an outdated version. If your version of AtomicParsley is <0.94, it is recommended that you install a modern version if possible. Check the version with `AtomicParsley --version`, or check version with package manager. Use the commands below as a guide to install and configure a suitable version of ffmpeg for get_iplayer. Change "64" to "32" for 32-bit systems.

    wget https://bitbucket.org/dinkypumpkin/atomicparsley/downloads/AtomicParsley-0.9.6-linux64-bin.zip
    unzip AtomicParsley-0.9.6-linux64-bin.zip AtomicParsley
    sudo install -m 755 AtomicParsley /usr/local/bin
    get_iplayer --prefs-add --atomicparsley=/usr/local/bin/AtomicParsley

Builds are for Linux on Intel only - no Raspberry Pi version available (use [get_iplayer Raspbian repo](http://packages.hedgerows.org.uk)).

### Upgrading

The system package manager will handle upgrades to get_iplayer and its dependencies. If you have installed a separate version of ffmpeg or AtomicParsley on an old distro, you will need to update it manually if necessary. 