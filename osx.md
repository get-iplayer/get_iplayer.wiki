## macOS installation

([Return to Installation ToC](installation))

- [Before you begin](#before)
- [Homebrew installation](#homebrew)
- [Manual installation](#manual)
- [Upgrading](#upgrading)

<a name="before"></a>

### Before you begin

- Only macOS 10.10 (Yosemite) or higher is supported
- If you are upgrading from a previous version, read the "Upgrading" section before installing.
- Only macOS system Perl is supported for use with get_iplayer. If you use perlbrew, plenv, ActivePerl, MacPorts Perl, Homebrew Perl, etc., you are responsible for configuring it correctly and installing the modules required by get_iplayer.
- Do not mix Homebrew installation and manual installation. Pick one.

<a name="homebrew"></a>

### Homebrew installation

- **macOS 10.10 (Yosemite) or higher is now required for get_iplayer installation via Homebrew.**

- **If you do not understand how Homebrew works, DO NOT install it just to use get_iplayer. Perform a manual installation as described below.**

- **get_iplayer installed via Homebrew requires using the system Perl.** These instructions assume you are using the system Perl on macOS 10.10+.

- **The get_iplayer Homebrew package is no longer maintained as part of get_iplayer. If you have problems installing or running get_iplayer via Homebrew, do NOT report them in the get_iplayer forums.** Go to the Homebrew forum: <https://discourse.brew.sh/>

- **If the get_iplayer Homebrew package has not been updated to the latest version of get_iplayer, do NOT report that in the get_iplayer forums.** Go to the Homebrew forum: <https://discourse.brew.sh/> Or better yet, submit a pull request to Homebrew with the necessary updates.

- **If you have problems installing Homebrew itself, do NOT report them in the get_iplayer forums.** Go to the Homebrew forum: <https://discourse.brew.sh/>

- **Use `brew doctor` to check your Homebrew setup BEFORE attempting to install get_iplayer.**

get_iplayer can be installed with the [Homebrew](http://brew.sh) package manager. If you don't already use Homebrew, the one-step installation process can be found at: <https://brew.sh>

With Homebrew itself installed, install get_iplayer with:

    brew install get_iplayer

Note that the get_iplayer Homebrew formula will install a private copy of the Mojolicious Perl module.

#### Command-line interface (CLI)

1. Run CLI at a command prompt with:

        get_iplayer [...]

#### Web PVR Manager (WPM)

1. Launch the WPM server at a command prompt

    	get_iplayer.cgi --listen 127.0.0.1 --port 1935

2. Once the WPM server is running, connect to it by opening the URL below in your web browser:

    <http://127.0.0.1:1935>

3. After the WPM has opened in your browser, select the programme types (e.g., BBC TV, BBC Radio) you wish to index, then click the `Refresh Cache` button. A new tab or window will open that shows the cache being refreshed.

4. Stop the WPM by typing Ctrl-C.

#### WPM launcher script

You can use a shell script to launch the WPM server and your web browser together.

1. Copy the following into a new text file named `get_iplayer_web_pvr` in your working directory. Adjust paths if necessary.

```bash
#!/bin/bash
# path to get_iplayer CLI
GIPCLI=/usr/local/bin/get_iplayer
# path to get_iplayer WPM server
GIPWPM=/usr/local/bin/get_iplayer.cgi
# use 0.0.0.0 to bind to all interfaces
LISTEN=127.0.0.1
# port must be higher than 1024 for unprivileged users
PORT=1935
echo "Starting Web PVR Manager (Ctrl-C to stop)..."
/usr/bin/screen -d -m /usr/bin/perl "$GIPWPM" -g "$GIPCLI" -l $LISTEN -p $PORT
echo "Waiting for Web PVR Manager to start..."
sleep 5
echo "Opening Web PVR Manager..."
open "http://$LISTEN:$PORT"
echo "Showing Web PVR Manager output..."
/usr/bin/screen -r
```
2. Install the script

        sudo install -m 755 get_iplayer_web_pvr /usr/local/bin

3. Launch the WPM with:

        get_iplayer_web_pvr

4. The WPM server will launch in a console window and your default browser will be opened to this URL: 

     <http://127.0.0.1:1935>
 
    If not, click the link above or enter the URL in your web browser.

5. After the WPM has opened in your browser, select the programme types (e.g., BBC TV, BBC Radio) you wish to index, then click the `Refresh Cache` button. A new tab or window will open that shows the cache being refreshed.
 
6. Stop the WPM by typing Ctrl-C.

#### Upgrades

Upgrade to future releases via Homebrew with:

    brew update
    brew upgrade get_iplayer

<a name="manual"></a>
### Manual Installation

**NOTE: get_iplayer is only supported for macOS 10.10 or higher. You can attempt a manual installation on earlier releases, but it is unsupported and get_iplayer may fail.**

#### Xcode command line tools

**NOTE**: If you install the Homebrew package manager on macOS 10.10 or higher, the Xcode command line tools will be installed as well.  

The Xcode command line tools must be installed before installing any Perl Modules. From a command prompt, run:

    xcode-select --install

and follow the instructions.

If that doesn't work, or if you are running an obsolete and unsupported version of macOS, you can download an installer for the Xcode command line tools from the Apple Developer site (account required):

<https://developer.apple.com/downloads>

Download the latest release for your version of macOS and run the installer.

<a name="perl"></a>
#### Perl

Perl is part of the macOS base system, so no installation is necessary. Note also that the CGI, LWP, LWP::Protocol::https, and XML::LibXML modules are already installed with the system Perl. If you do not use the system Perl (e.g., you use Homebrew Perl or Perlbrew), you will need to install those modules, plus the Mojolicious module, from CPAN. On obsolete and unsupported versions of macOS, the JSON::PP module must be installed, but that should normally be pulled in by installing Mojolicious. These instructions assume you are using the system Perl on macOS 10.10+.

You will first need to create a local libary for Perl modules. You can create a local module library with [cpanminus](http://search.cpan.org/~miyagawa/App-cpanminus/) and the Perl [local::lib](http://search.cpan.org/~ether/local-lib) module.  Your local library will contain just the additional Perl modules you need. The instructions below are taken from:

<http://stackoverflow.com/questions/2980297/how-can-i-use-cpan-as-a-non-root-user>

To install cpanminus and local::lib and set up your local library in ~/perl5, run these commands:

	curl -L "http://cpanmin.us" | perl - -l ~/perl5 App::cpanminus local::lib
	eval `perl -I ~/perl5/lib/perl5 -Mlocal::lib`
	echo 'eval `perl -I ~/perl5/lib/perl5 -Mlocal::lib`' >> ~/.bash_profile

This example is for the bash shell. You may also prefer to initialise your environment in ~/.bashrc (for non-login shells) and source that file from ~/.bash_profile. The "eval" statement initialises environment variables necessary for local::lib to function. If you are not using bash, use the appropriate initialisation mechanism for your shell.

After your local library is set up, it is strongly recommended that you install up-to-date local versions of the Perl modules used by get_iplayer, and their dependencies:

    cpanm LWP LWP::Protocol::https Mojolicious XML::LibXML CGI IO::Socket::SSL

The above will override the version of IO::Socket::SSL in macOS system Perl.

**NOTE**: Later versions of XML::LibXML won't build with the version of libxml2 in macOS. If you find that XML::LibXML fails to install, it should be OK to continue with the version provided in macOS system Perl. 

If it is necessary for you to use only the modules provided by the macOS system Perl, you will still need to install some updated or missing modules in the local library you set up:

    cpanm Mojolicious IO::Socket::SSL Mozilla::CA

The above will override the version of IO::Socket::SSL in macOS system Perl.

If you are attempting to install get_iplayer on a obsolete and unsupported version of macOS, you may find it necessary to install other modules if the versions in system Perl are too old to support get_iplayer. Install them the same way, using cpanm to install in your local module library. For example, on 10.9 and lower you will need to install the latest version of the HTML::Parser module:

    cpanm HTML::Parser

It must be version 3.71 or higher or else it will break cache refresh. On 10.8 and lower you will need to install the latest version of the XML::LibXML module:

    cpanm XML::LibXML

It must be version 1.91 or higher or else it will break DASH media stream processing.

<a name="external-programs"></a>

#### External programs

1. Download AtomicParsley at: 
    
    <https://bitbucket.org/dinkypumpkin/atomicparsley/downloads/AtomicParsley-0.9.6-macos-bin.zip>

2. Download the latest release of ffmpeg from <https://ffmpeg.zeranoe.com> or <https://evermeet.cx/pub/ffmpeg> or <http://www.osxexperts.net/ffmpeg/ffmpegexperts.html>.

3. Extract the `AtomicParsley` and `ffmpeg` binaries from their respective archives into your working directory.

4. Install the programs

        sudo install -m 755 AtomicParsley ffmpeg /usr/local/bin

<a name="cli"></a>
#### Command-line interface (CLI)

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

#### WPM launcher script

You can use a shell script to launch the WPM server and your web browser together, as described above for Homebrew installation.

#### Upgrades

Upgrade to future releases by downloading new CLI/WPM scripts and installing them as described above, over the old versions. You may also need to install updated Perl Modules or external programs. Consult the release notes for details.

<a name="upgrading"></a>

### Upgrading

Special care must be taken if you are upgrading from a previous manual installation of get_iplayer to a Homebrew installation, or vice versa.

- If you are upgrading to Homebrew installation from a previous manual installation, delete your previous installation completely before installing from Homebrew. This would typically entail removal of the following from /usr/local/bin:

        get_iplayer
        get_iplayer.cgi
        AtomicParsley
        ffmpeg
        rtmpdump (if upgrading from 2.99 or lower)

    However: only you will know how you performed a previous manual installation. Adjust accordingly.

- If you are upgrading from a Homebrew installation to a manual installation, run:

        brew uninstall --force get_iplayer

    to remove get_iplayer before proceeding. If you elect to keep Homebrew on your system, retain the AtomicParsley and ffmpeg from your prior get_iplayer installation with Homebrew - don't try to download and install fresh copies as directed in the manual installation instructions below. 
    
    However, if you previously installed Homebrew and only used it to install get_iplayer, you are strongly recommended to completely remove it along with all applications installed with it, including AtomicParsley and ffmpeg. See <http://docs.brew.sh/FAQ.html> for information on completely uninstalling Homebrew.

- If you have been using a Homebrew installation on macOS 10.7-10.9, you cannot upgrade to get_iplayer 3.00 or higher because macOS 10.10 is now required. Uninstall get_iplayer as described above. You can attempt a manual installation (see instructions above for migrating from Homebrew to a manual installation), but it is unsupported and get_iplayer may fail.

If upgrading like-for-like, see the upgrade notes above for Homebrew and manual installation.
