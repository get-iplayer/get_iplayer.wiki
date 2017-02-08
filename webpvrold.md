## get_iplayer Web PVR Manager (Server)

The world's most insecure web-based PVR manager for get_iplayer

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

### Features

* Search for programmes
* List/Add/Remove PVR entries
* Stream any recorded programme over HTTP or from local disk
* Construct playlists of recorded programmes
* See web site: https://github.com/get-iplayer/get_iplayer/wiki

### Run with embedded web server

* By default this will run as the user you start the script with
* Start with:

        ./get_iplayer.cgi -p 1935 [-g /path/to/get_iplayer] [-l 127.0.0.1] [--ffmpeg /path/to/ffmpeg]

* On Win32 start with:

        perl.exe .\get_iplayer.cgi -p 1935 [-g \path\to\get_iplayer] [-l 127.0.0.1] [--ffmpeg \path\to\ffmpeg]

* Access using: `http://localhost:1935/`

### Installation as Apache CGI script

Using Ubuntu 16.04 as an example:

* Run the commands below as root
* Install get_iplayer from get_iplayer PPA

        sudo apt-add-repository ppa:jon-hedgerows/get-iplayer
        sudo apt-get update
        sudo apt-get install get-iplayer

* Assume Apache virtual host configured with `/var/www/webpvr` as document root
* Create dirs in `/var/www/webpvr`:

        mkdir -p /var/www/webpvr/output /var/www/webpvr/.get_iplayer

* Install get_iplayer.cgi and get_iplayer into `/var/www/webpvr`

        install -m 755 /usr/share/get_iplayer/get_iplayer.cgi /usr/bin/get_iplayer /var/www/webpvr

* Perform one-off output directory configuration:

        /var/www/webpvr/get_iplayer --profile-dir=/var/www/webpvr/.get_iplayer --prefs-add --output=/var/www/webpvr/output

* Ensure you have the following lines in the relevant `<VirtualHost>` directive in Apache's configuration:

        ScriptAlias /iplayer /var/www/webpvr/get_iplayer.cgi
        SetEnv HOME /var/www/webpvr

* Ensure Apache CGI module is installed

        sudo a2enmod cgi

* Restart Apache
* Access using `http://<virtualhost>/iplayer`
* Recordings will be in `/var/www/webpvr/output`

#### Set up crontab for PVR to run (optional)

* Example assumes Apache user/group is www-data/www-data
* Add a line in /etc/crontab to run the pvr daily:

        * 0 * * * www-data /var/www/webpvr/get_iplayer --profile-dir=/var/www/webpvr/.get_iplayer --pvr 2>/dev/null

### Usage

* Where examples below show Web PVR Manager running with CGI script at `http://localhost/iplayer`, you can also use embedded web server (assuming port 1935) at `http://localhost:1935/`
* You can open most of these URLs with `vlc <URL>` or `mplayer -cache=<kb> <URL>`
* Note: Ensure you open the playlist window in VLC

### Direct Streaming of Recorded Content

* Stream pre-recorded `<TYPE>` programme with `<PID>` and `<MODE>` (and optional `OUTTYPE` format)

        http://localhost/iplayer?ACTION=direct&PROGTYPES=<TYPE>&PID=<PID>&MODES=<MODE>

* Example: Radio programme with PID=b00ctl6w and MODE=dashhigh1 (default OUTTYPE=flv)

        http://localhost/iplayer?ACTION=direct&PROGTYPES=radio&PID=b00ctl6w&MODES=dashhigh1

* Example: TV programme with PID=b08cw16x and MODE=hlshd1 and OUTTYPE=none (native format - mp4)

        http:////localhost/iplayer?ACTION=direct&PROGTYPES=tv&PID=b08cw16x&MODES=hlshd1&OUTTYPE=none

### Playlists of Recorded Content

Playlists can be manually constructed in the **Recordings** tab.

#### Streaming from local disk:

* Open an M3U playlist with pre-recorded `<TYPE>` programmes with `<SEARCH>` in the name (open this with `vlc`)

        http://localhost/iplayer?ACTION=playlistfiles&SEARCHFIELDS=name&SEARCH=<SEARCH>&PROGTYPES=<TYPE>

* Example: Pre-recorded TV programmes with 'weather' in the `name` field:

        http://localhost/iplayer?ACTION=playlistfiles&SEARCHFIELDS=name&SEARCH=weather&PROGTYPES=tv

#### Remote streaming:

* Open an M3U playlist with pre-recorded `<TYPE>` programmes with `<SEARCH>` in the name (open this with `vlc`)

        http://remotehost/iplayer?ACTION=playlistdirect&SEARCHFIELDS=name&SEARCH=<SEARCH>&PROGTYPES=<TYPE>

* Example: Pre-recorded radio programmes with 'quiz' in the `name` field:

        http://remotehost/iplayer?ACTION=playlistdirect&SEARCHFIELDS=name&SEARCH=quiz&PROGTYPES=radio

### Caveats

* Sometimes takes a while to load page while refreshing caches
* If a boolean param is in the cookies then it overrides the unchecked status on the form regardless
* When using the playlist or play links directly, cookies are not sent and the settings are not applied

