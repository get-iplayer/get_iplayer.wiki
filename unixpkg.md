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
    
    - The [get_iplayer PPA](https://launchpad.net/~jon-hedgerows/+archive/ubuntu/get-iplayer) is no longer supported. get_iplayer v3.26 was the last version available from the PPA. You have two options:
    
        - Perform a [manual installation](unix), which is well-supported by Ubuntu and derivative distros.
    
        - Install the snap version (if available) - see "Distros with snap support" below.

        - Android note: If you have been using UserLAnd + Ubuntu + PPA to run get_iplayer on Android, you will need to switch to a manual installation since snap support is not available.
    
    - Upgrading from PPA version to manual installation
        
        - Remove the get_iplayer package, but leave configuration files and dependencies intact:
      
                # remove get-iplayer package
                sudo apt remove get-iplayer
        
        - Install the new CLI and Web PVR scripts as described in [manual installation](unix#command-line-interface-cli)
    
    - Upgrading from PPA version to snap version

        - **IMPORTANT**: Before installing the snap version you must remove any PPA package installed (get_iplayer v3.26-ppa33g or below, check with `get_iplayer -V`), along with its configuration files, or else the snap version may fail with the error message "ERROR: Cannot read options file: /etc/get_iplayer/options":
  
                # remove get-iplayer package and configuration files
                sudo apt purge get-iplayer
                # remove dependencies installed with get-iplayer and no longer needed
                sudo apt autoremove
    
        - Install the snap version as described in "Distros with snap support" below.
    
        - If the error still appears when you run the snap version, remove this directory (it is not required by get_iplayer):
      
                sudo rm -fr /etc/get_iplayer
      
        - **IMPORTANT**: After you remove the PPA version and install the snap version, you must move or copy the contents of your profile directory to the location used by the snap version (see below).
        
                # run once to ensure snap version initialises profile directory
                get_iplayer
                # move/copy contents of profile directory
                mv ~/.get_iplayer/* ~/snap/get-iplayer/common/.get_iplayer
                # OR
                cp -r ~/.get_iplayer/* ~/snap/get-iplayer/common/.get_iplayer
      
    - To remove the PPA itself from your system:

            sudo add-apt-repository --remove  ppa:jon-hedgerows/get-iplayer

        See also: <https://itsfoss.com/how-to-remove-or-delete-ppas-quick-tip/>

- **Distros with snap support**
  
    - Installation instructions for various distros can be found at the [Snap Store](https://snapcraft.io/get-iplayer). get_iplayer can also be installed from the Ubuntu Software/Snap Store desktop application (if available). The snap is named "get-iplayer" (note the hyphen).
  
    - The default get_iplayer profile directory will be $HOME/snap/get-iplayer/common/.get_iplayer ($HOME is set to the value of $SNAP_USER_COMMON in snap environment).
  
    - get_iplayer will not be able to create files on removable media under /media unless the snap's "removable-media" interface is  connected:
    
            sudo snap connect get-iplayer:removable-media :removable-media
    
        You can also select "Read/write files on removable storage devices" in the permissions for get-iplayer in the Ubuntu Software/Snap Store desktop application (if available) after installation.
  
    - To launch the Web PVR Manager: run `get-iplayer.cgi --port=1935` from a command prompt and open <http://127.0.0.1:1935> in your browser.

### ffmpeg and AtomicParsley for old or obsolete Linux distros

Old Linux distros or long-term support releases may not provide modern versions of ffmpeg (3.0+) and AtomicParsley (0.9.4+) required to support some get_iplayer functionality. You may be able to install alternate versions of those applications. See [external programs](unix#external-programs).

### Tutorials

Once get_iplayer is installed, [check out some tutorials](tutorials) to help you get started.

### Upgrading

The system package manager or snap system will handle upgrades to get_iplayer and its dependencies. If you have installed a separate version of ffmpeg or AtomicParsley on an old distro, you will need to update it manually if necessary.