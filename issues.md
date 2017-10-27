## get_iplayer Known Issues

**2017-10-27**: macOS only: The Homebrew version of get_iplayer 3.06 is partially broken. It does not correct for the problem with Mojolicious and IO::Socket::SSL described below. Unless and until it is updated, remove the get_iplayer Homebrew package and perform a manual installation as described in the get_iplayer install docs.

**2017-10-26**: BBC schedule pages are now being redirected to HTTPS URLs. Systems with obsolete Perl modules, like macOS and Debian Wheezy, could have problems with that. In particular, it looks like obsolete versions of IO::Socket::SSL cause problems for Mojolicious. New TV programmes are not added to the cache and you will see error messages similar to "Mojo::Reactor::Poll: I/O watcher failed: SSL_ca_file SCALAR(0x7fbcc8800178) does not exist" during cache updates. You can set up a local library for Perl modules (described in the get_iplayer install docs) and install the latest versions of both Mojolicious and IO::Socket:SSL to override obsolete system packages. This is not a problem with get_iplayer itself, so updating to get_iplayer 3.06+ alone will have no effect.

**2017-10-26**: A change in the formatting of BBC schedule pages broke TV cache updating, resulting in no new programmes being added to the get_iplayer cache. This was fixed in v3.06. All users should update to 3.06+ immediately.

**2017-10-12**: A bug introduced in v3.03 caused MP4 conversions to be skipped when using the PVR function. This was fixed in v3.04. All users should update to 3.06+ immediately.

**2017-10-12**: iPlayer episode pages are now redirected from "http" to "https" URLs. However, Quick URL recording in the Web PVR Manager v3.04 did not allow "https" URLs. This was remedied in v3.05. All users should update to 3.06+ immediately.