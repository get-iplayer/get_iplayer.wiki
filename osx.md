## macOS Installation

**Before you begin: Do not mix Homebrew installation and manual installation. Pick one.**

**NOTE: Only macOS 10.7 and higher are supported**

- [Homebrew](#homebrew)
- [Manual Installation](#manual)
- [MacPorts](#macports)

<a name="homebrew"></a>
### Homebrew

**NOTE: macOS 10.10 or higher is now required for Homebrew installation. Users of 10.7-10.9 must perform a manual installation. If you are upgrading from a Homebrew installation of get_iplayer 2.99 or lower on 10.7-10.9, see the "Manual Installation" section below**

**NOTE: If you are upgrading to Homebrew installation from a previous manual installation, delete your previous installation completely before installing from Homebrew.**

get_iplayer can be installed with the [Homebrew](http://brew.sh) package manager. If you don't already use Homebrew, the one-step installation process can be found at: <https://brew.sh>

With Homebrew installed, tap the get_iplayer repository and install with:

    brew install dinkypumpkin/get_iplayer/get_iplayer

If you do not use the macOS system Perl (e.g., you use Homebrew Perl or Perlbrew), you must install the CGI, LWP, LWP::Protocol::https, XML::Simple and XML::LibXML modules from CPAN. The get_iplayer Homebrew formula will install a private copy of the Mojolicious module by default.

#### Command-line Interface (CLI)

1. Run CLI at a command prompt with:

        get_iplayer [...]

#### Web PVR Manager (WPM)

1. Run WPM at a command prompt with:

        get_iplayer_web_pvr

2. The WPM server will launch in a console window and your default browser will be opened to this URL: 

    <http://127.0.0.1:1935>

    If not, click the link above or enter the URL in your web browser.

3. After the WPM has opened in your browser, select the programme types (e.g., BBC TV, BBC Radio) you wish to index, then click the `Refresh Cache` button. A new tab or window will open that shows the cache being refreshed.

4. Stop the WPM by typing Ctrl-C.

#### Updates

Upgrade to future releases via Homebrew with:

    brew update
    brew upgrade get_iplayer

<a name="manual"></a>
### Manual Installation

**NOTE: If you installed get_iplayer 2.99 or earlier on macOS 10.7-10.9 via Homebrew, run `brew uninstall --force get_iplayer` to remove it before proceeding with an upgrade via manual installation. If you keep Homebrew on your system, retain the AtomicParsley and ffmpeg from your prior get_iplayer installation instead of installing fresh copies. However, if you installed Homebrew only for get_iplayer, you are strongly recommended to completely remove it along with all applications installed with it, then use the instructions below, including the installation of AtomicParsley and ffmpeg**

<a name="perl"></a>
#### Perl

Perl is part of the macOS base system, so no installation is necessary. Note also that the CGI, LWP, LWP::Protocol::https, XML::Simple, and XML::LibXML modules are already installed with the system Perl. If you do not use the system Perl (e.g., you use Homebrew Perl or Perlbrew), you will need to install those modules, plus the Mojolicious module, from CPAN. These instructions assume you are using the system Perl.

You will first need to create a local libary for Perl modules. You can create a local module library with [cpanminus](http://search.cpan.org/~miyagawa/App-cpanminus/) and the Perl [local::lib](http://search.cpan.org/~ether/local-lib) module.  Your local library will contain just the additional Perl modules you need. The instructions below are taken from:

<http://stackoverflow.com/questions/2980297/how-can-i-use-cpan-as-a-non-root-user>

To install cpanminus and local::lib and set up your local library in ~/perl5, run these commands:

	curl -L "http://cpanmin.us" | perl - -l ~/perl5 App::cpanminus local::lib
	eval `perl -I ~/perl5/lib/perl5 -Mlocal::lib`
	echo 'eval `perl -I ~/perl5/lib/perl5 -Mlocal::lib`' >> ~/.bashrc

Because the Mojolicious module is not installed with the system Perl on macOS, you will need to install it in the local library you just set up. Install Mojolicious with:

    cpanm Mojolicous

<a name="external-programs"></a>
#### External Programs

1. Download AtomicParsley at: 
    
    <https://bitbucket.org/dinkypumpkin/atomicparsley/downloads/AtomicParsley-0.9.6-macos-bin.zip>

2. Download the latest release of ffmpeg from <https://evermeet.cx/pub/ffmpeg/> or <http://www.ffmpegmac.net/>

3. Extract the `AtomicParsley` and `ffmpeg` binaries from their respective archives into your working directory.

4. Install the programs

        sudo install -m 755 AtomicParsley ffmpeg /usr/local/bin

<a name="cli"></a>
#### Command-line Interface (CLI)

1. Download the latest release to working directory

        curl -kLO https://raw.github.com/get-iplayer/get_iplayer/master/get_iplayer

2. Install get_iplayer CLI script

    	sudo install -m 755 ./get_iplayer /usr/local/bin

3. Run CLI at a command prompt

    	get_iplayer [...]

<a name="wpm"></a>
#### Web PVR Manager (WPM)

1. Download the latest release to working directory

        curl -kLO https://raw.github.com/get-iplayer/get_iplayer/master/get_iplayer.cgi

2. Install get_iplayer.cgi WPM script

    	sudo install -m 755 ./get_iplayer.cgi /usr/local/bin

3. Launch the WPM server at a command prompt

    	get_iplayer.cgi --listen 127.0.0.1 --port 1935

4. Once the WPM server is running, connect to it by opening the URL below in your web browser:

    <http://127.0.0.1:1935>

5. After the WPM has opened in your browser, select the programme types (e.g., BBC TV, BBC Radio) you wish to index, then click the `Refresh Cache` button.  A new tab or window will open that shows the cache being refreshed.

6. Stop the WPM by typing Ctrl-C.

<a name="macports"></a>
### MacPorts

A [MacPorts](https://www.macports.org) package is available. Package info can be found [here](https://www.macports.org/ports.php?by=name&substr=get_iplayer). Ensure that it has been updated to the latest version of get_iplayer before installing (you can find the version number of the latest get_iplayer release [here](https://github.com/get-iplayer/get_iplayer/releases)). If not, you may either wait for the new release to be packaged or else remove the obsolete package and perform a [manual installation](#manual). 

**This package is NOT part of get_iplayer itself and is not supported by the get_iplayer maintainer**. If you have any problems installing the MacPorts package, or you are left with an incomplete or broken installation, contact the packager via whatever channel is appropriate for MacPorts.