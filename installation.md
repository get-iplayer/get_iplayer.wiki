## get_iplayer Installation

## Table of Contents

- [Source Code](#source-code)
- Requirements
	- [Perl](#perl)
	- [External Programs](#external-programs)
- Linux/BSD
    - [Manual Installation](unix)
    - [Package Installation](unixpkg)
- [macOS](osx)
- [Windows](windows)
- [Development Version](gipdev)


<a name="source-code"></a>
## Source Code

The source code for the latest get_iplayer release can be downloaded as a tarball or zip archive from:

<https://github.com/get-iplayer/get_iplayer/releases/latest>

<a name="requirements"></a>
## Requirements

get_iplayer runs on Linux/BSD (numerous distros supported), macOS (10.7+) and Windows (7/8/10 supported).

<a name="perl"></a>
### Perl

* Perl 5.8.8+ is required

Perl modules (with dependencies) required for get_iplayer:

* LWP - HTTP access to BBC servers
* LWP::Protocol::https - HTTPS support for LWP
* XML::Simple - Extraction of XML programme metadata
* XML::LibXML - HTML parsing for page scraping

Users of Perl 5.22 and higher must install the CGI module separately to use the Web PVR Manager.

<a name="external-programs"></a>
### External Programs

get_iplayer employs external programs to download some streams and manipulate media files:

- [AtomicParsley](http://atomicparsley.sourceforge.net) - Metadata tagging for MP4 and M4A files.
- [ffmpeg](http://ffmpeg.org) - Converts DASH audio/video, MPEG-TS, FLV files to MP4 and M4A.
- [rtmpdump](http://rtmpdump.mplayerhq.hu/) **[DEPRECATED]** - Saves Flash audio/video streams to FLV files.

Details of how external programs are used can be found [here](modesref#external-programs).
