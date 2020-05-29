## Linux/BSD package installation

([Return to Installation ToC](installation))

**Linux/BSD installation of get_iplayer is NOT supported by the developers.** Volunteers have packaged get_iplayer for several distros. If you have any problems installing a packaged version of get_iplayer, or you are left with an incomplete or broken installation, contact the packager via whatever channel is appropriate for your distro. If the version packaged for your system is older than the latest release (found [here](https://github.com/get-iplayer/get_iplayer/releases)), you may either wait for the new release to be packaged or else remove the obsolete package and perform a [manual installation](unix).

### Available Packages

- **Arch** (from [ArchLinux User Repository](https://aur.archlinux.org), [multiple packages](https://aur.archlinux.org/packages/?K=get_iplayer))
- **Fedora** (from [RPMFusion](https://rpmfusion.org) Rawhide repo, [package info](https://download1.rpmfusion.org/free/fedora/development/rawhide/Everything/x86_64/os/repoview/get_iplayer.html))
- **OpenBSD** (in snapshot repo, [package info](https://cvsweb.openbsd.org/cgi-bin/cvsweb/ports/multimedia/get_iplayer/))
- **Raspbian Stretch/Raspberry Pi** (from [get_iplayer Raspbian repo](https://packages.hedgerows.org.uk))
    - Raspbian users should **NEVER** install get_iplayer from default repositories. It will be obsolete and broken. Use the [get_iplayer Raspbian repo](https://packages.hedgerows.org.uk).
    - Appropriate versions of all dependencies (including ffmpeg and AtomicParsley) will be installed when using the [get_iplayer Raspbian repo](https://packages.hedgerows.org.uk).
    - A script is provided to launch the Web PVR Manager server. Run `get_iplayer_web_pvr` from a command prompt and open <http://127.0.0.1:1935> in your browser.
- **Ubuntu/Mint (and other Ubuntu-based distros)** (from [get-player PPA](https://launchpad.net/~jon-hedgerows/+archive/get-iplayer))
    - Users of Ubuntu/Mint (and other Ubuntu-based distros) should **NEVER** install get_iplayer from default repositories. It will be obsolete and broken. get_iplayer is no longer offered in default repositories from Ubuntu/Mint 18.04/19 onwards. Use the [get-player PPA](https://launchpad.net/~jon-hedgerows/+archive/get-iplayer).
    - Users of Ubuntu/Mint versions before 18.04/19 (and equivalent Ubuntu-based distros) should **NOT** install ffmpeg or AtomicParsley from default repositories. For earlier supported releases of Ubuntu-based distros, appropriate versions of those utilities will be installed when using the [get-player PPA](https://launchpad.net/~jon-hedgerows/+archive/get-iplayer).

        **NOTE: the ffmpeg provided for Ubuntu 14.04 and Mint 17 via the get_iplayer PPA converts some, but not all, iPlayer formats. You are strongly encouraged to follow the instructions [here](unix#external-programs) to install a modern version of ffmpeg (3.0+).**

    - A script is provided to launch the Web PVR Manager server. Run `get_iplayer_web_pvr` from a command prompt and open <http://127.0.0.1:1935> in your browser.
- **Distros with snap support** (from [Snapcraft Store](https://snapcraft.io/get-iplayer))
    - The default get_iplayer profile directory will be $HOME/snap/get-iplayer/common/.get_iplayer ($SNAP_USER_COMMON/.get_iplayer in snap environment)
    - get_iplayer will not be able to create files under /media unless the snap's "removable-media" interface is  connected
      `snap connect get-iplayer:removable-media :removable-media`

### ffmpeg and AtomicParsley for old or obsolete Linux distros

Old Linux distros or long-term support releases may not provide modern versions of ffmpeg (3.0+) and AtomicParsley (0.9.4+) required to support some get_iplayer functionality. You may be able to install alternate versions of those applications. See [manual installation](unix#external-programs).

### Upgrading

The system package manager will handle upgrades to get_iplayer and its dependencies. If you have installed a separate version of ffmpeg or AtomicParsley on an old distro, you will need to update it manually if necessary.