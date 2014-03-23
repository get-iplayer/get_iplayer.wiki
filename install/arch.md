## Arch Linux

These instructions are for Arch Linux 3.13

### Command-line Interface (CLI)

1. Install packages available in official repositories

		sudo pacman -S rtmpdump ffmpeg mplayer id3v2 perl-xml-simple perl-mp3-info

2. Install remaining packages from Arch User Repository (AUR)

	Although not covered here, you may also be able to install the AUR packages with [Yaourt](https://wiki.archlinux.org/index.php/Yaourt).

	First, make a base directory for the package builds:

		mkdir ~/packages

	Then download, build and install each package in turn:

	get_iplayer: There are 2 AUR packages for get_iplayer. The *get_iplayer* package installs a release version of get_iplayer. The *get_iplayer-git* package installs the latest development version of get_iplayer, so it will contain new features or changes not incorporated in the current release version.

		cd ~/packages
		curl -kLO https://aur.archlinux.org/packages/ge/get_iplayer/get_iplayer.tar.gz
		tar xzf get_iplayer.tar.gz
		cd get_iplayer
		makepkg -s
		sudo pacman -U get_iplayer*.tar.xz

	OR

		cd ~/packages
		curl -kLO https://aur.archlinux.org/packages/ge/get_iplayer-git/get_iplayer-git.tar.gz
		tar xzf get_iplayer-git.tar.gz
		cd get_iplayer-git
		makepkg -s
		sudo pacman -U get_iplayer-git*.tar.xz

    AtomicParsley: You are encouraged to install a modern version of AtomicParsley from source.  Use the following procedure to build the latest version:

        sudo pacman -S --needed base-devel
        curl -kLO https://bitbucket.org/wez/atomicparsley/get/tip.zip
        unzip tip.zip
        cd wez*
        ./autogen.sh
        ./configure
        make
        sudo make install

    If you can't install from source, there are 2 AUR packages for AtomicParsley.  The *atomicparsley* package is quite old but will still work with get_iplayer.  The *atomicparsley-largefiles* package installs the latest development version of AtomicParsley, so it will contain new features or changes not incorporated in the current release version.

		cd ~/packages
		curl -kLO https://aur.archlinux.org/packages/at/atomicparsley/atomicparsley.tar.gz
		tar xzf atomicparsley.tar.gz
		cd atomicparsley
		makepkg -s
		sudo pacman -U atomicparsley*.tar.xz

	OR

		cd ~/packages
		curl -kLO https://aur.archlinux.org/packages/at/atomicparsley-largefiles/atomicparsley-largefiles.tar.gz
		tar xzf atomicparsley-largefiles.tar.gz
		cd atomicparsley-largefiles
		makepkg -s
		sudo pacman -U atomicparsley-largefiles*.tar.xz

	Perl modules:
	
		cd ~/packages
		curl -kLO https://aur.archlinux.org/packages/pe/perl-mp3-tag/perl-mp3-tag.tar.gz
		tar xzf perl-mp3-tag.tar.gz
		cd perl-mp3-tag
		makepkg -s
		sudo pacman -U perl-mp3-tag*.tar.xz
	
		cd ~/packages
		curl -kLO https://aur.archlinux.org/packages/pe/perl-net-smtp-tls-butmaintained/perl-net-smtp-tls-butmaintained.tar.gz
		tar xzf perl-net-smtp-tls-butmaintained.tar.gz
		cd perl-net-smtp-tls-butmaintained
		makepkg -s
		sudo pacman -U perl-net-smtp-tls-butmaintained*.tar.xz

NOTE: If you use SSL email, you may see a deprecation warning about the use of SSL_verify_mode, a parameter used by the IO::Socket::SSL module.  However, your emails should still be transmitted successfully.

### Web PVR Manager (WPM)

The WPM is not installed with the get_iplayer package.  Use the [manual installation procedure](manual).
