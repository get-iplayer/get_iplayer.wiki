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
- **Ubuntu/Mint (and other Ubuntu-based distros)** 
    - Users of Ubuntu/Mint (and other Ubuntu-based distros) should use the snap version - see "Distros with snap support" below.
    - **IMPORTANT**: Before installing the snap version you must remove any PPA version installed (get_iplayer v3.25-ppa33g or below, check with `get_iplayer -V`), or else the snap version may fail with the error message "ERROR: Cannot read options file: /etc/get_iplayer/options"

            sudo apt purge get-iplayer # remove get-iplayer package and configuration files
            sudo apt autoremove        # remove dependencies installed with get-iplayer and no longer needed

        To remove the PPA itself from your system:

            sudo add-apt-repository --remove  ppa:jon-hedgerows/get-iplayer

        See also: <https://itsfoss.com/how-to-remove-or-delete-ppas-quick-tip/>

        If the error still appears when you run the snap version, remove the problem directory (it is not required by get_iplayer):

            sudo rm -fr /etc/get_iplayer
        
    - **IMPORTANT**: After you remove the PPA version and install the snap version, you must move or copy the contents of your profile directory to the location used by the snap version (see below).

            get_iplayer # run once to ensure snap version initialises profile directory
            mv ~/.get_iplayer/* ~/snap/get-iplayer/common/.get_iplayer
            # OR
            cp -r ~/.get_iplayer/* ~/snap/get-iplayer/common/.get_iplayer

- **Distros with snap support**
    - Installation instructions can be found at [Snapcraft App Store](https://snapcraft.io/get-iplayer). Can also be installed from the Ubuntu Software/Snap Store application (if available). The snap is named "get-iplayer" (note the hyphen).
    - The default get_iplayer profile directory will be $HOME/snap/get-iplayer/common/.get_iplayer ($HOME is set to the value of $SNAP_USER_COMMON in snap environment)
    - get_iplayer will not be able to create files under /media unless the snap's "removable-media" interface is  connected:

            sudo snap connect get-iplayer:removable-media :removable-media

        You can also select "Read/write files on removable storage devices" in the permissions for get-iplayer in the Ubuntu Software/Snap Store application (if available) after installation.

    - A script is provided to launch the Web PVR Manager server. Run `get-iplayer.cgi` from a command prompt and open <http://127.0.0.1:1935> in your browser.

### ffmpeg and AtomicParsley for old or obsolete Linux distros

Old Linux distros or long-term support releases may not provide modern versions of ffmpeg (3.0+) and AtomicParsley (0.9.4+) required to support some get_iplayer functionality. You may be able to install alternate versions of those applications. See [manual installation](unix#external-programs).

### Upgrading

The system package manager or snap installer will handle upgrades to get_iplayer and its dependencies. If you have installed a separate version of ffmpeg or AtomicParsley on an old distro, you will need to update it manually if necessary.