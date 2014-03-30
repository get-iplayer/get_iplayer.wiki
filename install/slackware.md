## Slackware

These instructions are for Slackware 14.1.  The instructions assume you have a done a full install of Slackware.  If not, you may need to install additional packages.

### Command-line Interface (CLI)

1. Before You Begin

	These instructions show how to install get_iplayer using **sbopkg** to download, build and install the required [SlackBuilds](http://slackbuilds.org/).  If you prefer to use a different installation method, use the instructions below to guide you.  Information on installing and configuring sbopkg can be found at:

	<http://www.sbopkg.org>

	<http://docs.slackware.com/howtos:slackware_admin:building_packages_with_sbopkg>

	Below are instructions for creating a custom sbopkg queuefile to install get_iplayer and dependencies in a single operation.  If you have used sbopkg before, do not be tempted to use any of the queuefiles from:

	<https://gitorious.org/sbopkg-slackware-queues>

	Some of the required queuefiles are broken and will cause the installation to fail.  Also, there are a few additional components not included in those queuefiles that are useful for full support of get_iplayer functionality.

	NOTE: MPlayer is available as part of the XAP package set.  Install it from your Slackware distribution if necessary.

	The instructions below assume you are logged in as root.
	
2. Create sbopkg queuefile

    These instructions assume you have configured sbopkg to read queuefiles from the default location `/var/lib/sbopkg/queues`.

	Create a sbopkg queuefile at this location:

	`/var/lib/sbopkg/queues/get_iplayer-full.sqf`

	The file contents should be **exactly** as shown below (the order is important):

		rtmpdump
		libmp4v2
		faac 
		xvidcore
		lame
		x264
		ffmpeg | RTMP=yes FAAC=yes XVID=yes
		id3lib
		id3v2
		perl-http-date
		perl-file-listing
		perl-IO-HTML
		perl-encode-locale
		perl-html-tagset
		perl-html-parser
		perl-lwp-mediatypes
		perl-http-message
		perl-http-cookies
		perl-http-daemon
		perl-http-negotiate
		perl-net-http
		perl-www-robotrules
		libwww-perl
		perl-digest-sha1
		perl-digest-hmac
		perl-Authen-SASL
		Net-SSLeay
		perl-Net-LibIDN
		perl-IO-Socket-SSL
		perl-Net-SMTP-SSL
		perl-MP3-Info
		get_iplayer

	If you require additional options for ffmpeg, adjust the queuefile accordingly.  See:

	<http://slackbuilds.org/repository/14.1/multimedia/ffmpeg/>

3. Install get_iplayer and dependencies with queuefile

	Run this command:

        sbopkg -i get_iplayer-full

	When prompted to confirm the queuefile options for ffmpeg (RTMP=yes FAAC=yes XVID=yes), enter **q** to accept.  All packages will then be downloaded, built and installed.

4. Install AtomicParsley

    Use the following procedure to download and build the latest version:

        curl -kLO https://bitbucket.org/wez/atomicparsley/get/tip.zip
        unzip tip.zip
        cd wez*
        ./autogen.sh
        ./configure
        make
        su -c 'make install'
      
5. Install additional Perl modules

    If you wish to use the MP3::Tag module for better MP3 tagging, or you require support for TLS email, additional Perl modules may be installed using the [local::lib method](manual#manual-perl-locallib).	
6. Run CLI with:

    	get_iplayer [...]

### Web PVR Manager (WPM)

1. The WPM is installed with the CLI, but no launcher script is provided.  Launch the WPM in a terminal window with this command:

        perl /usr/share/get_iplayer/webcgi/get_iplayer.cgi -l 127.0.0.1 -p 1935

2. Once the WPM is running, connect to it by opening this URL in your browser:

    <http://127.0.0.1:1935>

3. After the WPM has opened in your browser, click the `Refresh Cache` button.  A new tab or window will open that shows the cache being refreshed.  Leave that tab or window open to have the cache refreshed automatically every hour.  You can also manually refresh the cache at any time.

4. Stop the WPM by typing Ctrl-C.
