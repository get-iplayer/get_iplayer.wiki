get_iplayer Web PVR Manager
---------------------------

**(document from original developer - some or all content may be obsolete)**

The world's most insecure web-based PVR manager and streaming proxy for get_iplayer

**WARNING:** Never run this in an untrusted environment or facing the internet

Copyright (C) 2009-2010 Phil Lewis
This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.
This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.
You should have received a copy of the GNU General Public License
along with this program.  If not, see <http://www.gnu.org/licenses/>.

Author: Phil Lewis
Email: iplayer2 (at sign) linuxcentre.net
License: GPLv3 (see LICENSE.txt)

Features
--------

* Search for programmes

* List/Add/Remove PVR entries

* Acts as a proxy to stream any programme over HTTP

* Automatically generates playlists for any programme type

* See web site: https://github.com/get-iplayer/get_iplayer/wiki

Run with embedded web server
----------------------------

* By default this will run as the user you start the script with

* Start with:

        ./get_iplayer.cgi -p 1935 [-g /path/to/get_iplayer] [-l 127.0.0.1] [--ffmpeg /path/to/ffmpeg]

* On Win32 start with:

        perl.exe .\get_iplayer.cgi -p 1935 [-g \path\to\get_iplayer] [-l 127.0.0.1] [--ffmpeg \path\to\ffmpeg]

* Access using: `http://localhost:1935/`

Installation as Apache CGI script
---------------------------------

* Run the commands below as root

* Assume virtual host configured with `/var/www/get_iplayer/` as document root

* Assume Apache user/group is www-data/www-data

* Create dirs in `/var/www/get_iplayer/`:

        mkdir -p /var/www/get_iplayer/output /var/www/get_iplayer/.get_iplayer

* Allow Apache user to write to these dirs:

       chown www-data.www-data /var/www/get_iplayer/output /var/www/get_iplayer/.get_iplayer

* Copy get_iplayer.cgi and get_iplayer into /var/www/get_iplayer/

       install -m 755 get_iplayer.cgi get_iplayer /var/www/get_iplayer/

* Perform one-off output directory setup:

        /var/www/get_iplayer/get_iplayer --profile-dir=/var/www/get_iplayer/.get_iplayer --prefs-add --output=/var/www/get_iplayer/output

* Ensure that AtomicParsley ffmpeg, id3v2 and rtmpdump are in the default system PATH that Apache exports (i.e., `/usr/bin/`). If not, specify their locations in `/var/www/get_iplayer/.get_iplayer/options`, e.g.:

        output /var/www/get_iplayer/output
        ffmpeg /usr/local/bin/ffmpeg
        rtmpdump /usr/local/bin/rtmpdump
        atomicparsley /usr/local/bin/atomicparsley
        id3v2 /usr/local/bin/id3v2

* Access using `http://<virtualhost>/iplayer`

* Recordings will be in `/var/www/get_iplayer/output`

Usage
------

* Assumes web server is running with CGI script at 'http://localhost/iplayer'

* Embedded web server can be accessed (assuming port 1935 used) at `http://localhost:1935/`

* Valid OUTTYPE values are: wav,mp3,rm,flv,mov

* You can open most of these URLs as 'vlc <URL>' or 'mplayer -cache=<kb> <URL>'

* Note: Ensure you open the playlist window in VLC

Streaming URLs
--------------

* Stream flash AAC liveradio as 320k mp3 stream:

        mplayer -cache 1024 "http://localhost/iplayer?ACTION=stream&PROGTYPES=liveradio&PID=<PID>&BITRATE=320&MODES=flashaac&OUTTYPE=nnn.mp3"

* Stream flash livetv as flv stream:

        mplayer -cache 1024 "http://localhost/iplayer?ACTION=stream&PROGTYPES=livetv&PID=<PID>&MODES=flashnormal&OUTTYPE=nnn.flv"

* Stream flash AAC liveradio as an uncompressed wav stream:

        mplayer -cache 1024 "http://localhost/iplayer?ACTION=stream&PROGTYPES=liveradio&PID=<PID>&MODES=flashaac&OUTTYPE=nnn.wav"

* Stream flash mp3 radio as http mp3 stream:

        mplayer -cache 1024 "http://localhost/iplayer?ACTION=stream&PROGTYPES=radio&PID=<PID>&MODES=flashaudio&OUTTYPE=nnn.mp3"

* Stream flash mp3 radio as http flac stream:

        mplayer -cache 1024 "http://localhost/iplayer?ACTION=stream&PROGTYPES=radio&PID=<PID>&MODES=flashaudio&OUTTYPE=nnn.flac"

Direct Streaming of Recorded Content
------------------------------------

* Stream pre-recorded <TYPE> programme with <PID> and <MODE>

        http://localhost/?ACTION=direct&PROGTYPES=<TYPE>&PID=<PID>&MODES=<MODE>

Playlists of Recorded Content
-----------------------------

* Create an M3U playlist with pre-recorded <TYPE> programmes with <SEARCH> in the PID (open this in vlc)

        http://localhost/?ACTION=playlistfiles&SEARCHFIELDS=pid&SEARCH=<SEARCH>&PROGTYPES=<TYPE>

* Create an M3U playlist with pre-recorded 'tv' programmes with 'news' in the 'name' field (open this in vlc)

        http://localhost/?ACTION=playlistfiles&SEARCHFIELDS=name&SEARCH=news&PROGTYPES=tv

Automatic Playlists
-------------------

* All radio programmes - all modes:

        http://127.0.0.1/iplayer?ACTION=playlist&PROGTYPES=radio

* All TV programmes - all modes:

        http://127.0.0.1/iplayer?ACTION=playlist&PROGTYPES=tv

* All livetv channels:

        http://127.0.0.1/iplayer?ACTION=playlist&PROGTYPES=livetv

* All liveradio channels:

        http://127.0.0.1/iplayer?ACTION=playlist&PROGTYPES=liveradio

More specific examples:

* All live radio channels (e.g. flashaac as flv):

        http://127.0.0.1/iplayer?ACTION=playlist&PROGTYPES=liveradio&MODES=flashaac&OUTTYPE=flv

* All live radio channels (e.g. flashaac as wav):

        http://127.0.0.1/iplayer?ACTION=playlist&PROGTYPES=liveradio&MODES=flashaac&OUTTYPE=wav

* All radio programmes (e.g. flash):

        http://127.0.0.1/iplayer?ACTION=playlist&PROGTYPES=radio&MODES=flash&OUTTYPE=flv

* All live radio channels with a single digit in their name

        http://127.0.0.1/iplayer?ACTION=playlist&PROGTYPES=liveradio&SEARCH=\d

* All TV programmes with the word 'news' in their name:

        http://127.0.0.1/iplayer?ACTION=playlist&PROGTYPES=tv&SEARCH=news

Automatic OPML Playlists (works with Squeezebox)
------------------------------------------------

See: http://wiki.slimdevices.com/index.php/OPMLSupport for details on syntax

In Squeezecenter, Add this URL to 'Favourites' and you will be able to navigate the programmes:

* BBC iPlayer Listen Again:

        http://<SERVER IP>/iplayer?ACTION=opml&PROGTYPES=radio&LIST=channel

* BBC iPlayer Live Flash AAC:

        http://<SERVER IP>/iplayer?ACTION=opml&PROGTYPES=liveradio&OUTTYPE=wav

* BBC iPlayer Live Flash AAC (Numbered Channels only)

        http://<SERVER IP>/iplayer?ACTION=opml&PROGTYPES=liveradio&MODES=flash&SEARCH=%20\d&OUTTYPE=wav

Set up crontab for PVR to run
-----------------------------

* Add a line in /etc/crontab to run the pvr:

        0 * * * * www-data /var/www/get_iplayer/get_iplayer --profile-dir=/var/www/get_iplayer/.get_iplayer --pvr 2>/dev/null

Caveats
--------

* Sometimes takes a while to load page while refreshing caches

* If a boolean param is in the cookies then it overrides the unchecked status on the form regardless

* When using the stream, playlist or play links directly, cookies are not sent and the settings are not applied

Todo
-----

* Manual flush of indices (maybe normally set --expiry to 99999999 and warn that indices are out of date)

* in general, take presentation data out of the html and into css, take scripting out of the html and into the js

* Add a button to save the playlist in M3U or OPML (playlist of selected progs?)