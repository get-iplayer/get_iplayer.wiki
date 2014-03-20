## Fedora

These instructions are for Fedora 20.

### Command-line Interface (CLI)

1. Configure the RPM Fusion repositories as described here:

    <http://rpmfusion.org/Configuration>

2. Install get_iplayer and dependencies

        sudo yum install get_iplayer

3. Install components not installed with get_iplayer package

        sudo yum install perl-MP3-Info perl-Net-SMTP-SSL perl-Authen-SASL

    If you wish to use the MP3::Tag module for better MP3 tagging, or you require support for TLS email, additional Perl modules may be installed using the [local::lib method](manual#manual-perl-locallib) described for Linux/Unix.	
4. Post-install

    You may notice that the get_iplayer package pulls in the vlc-core package.  If you wish to use the full VLC media player, you must install it separately:

        sudo yum install vlc

    If you need help adding support for the media formats produced by get_iplayer, start here:

    <https://ask.fedoraproject.org/en/question/9111/sticky-what-plugins-do-i-need-to-install-to-watch-movies-and-listen-to-music/>

5. Run CLI with:

    	get_iplayer [...]

### Web PVR Manager (WPM)

The WPM is not installed with the get_iplayer package.  Use the [manual installation procedure](manual).