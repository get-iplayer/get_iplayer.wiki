## get_iplayer Known Issues

**2017-10-26**: BBC schedule pages are now being redirected to HTTPS URLs. Systems with obsolete Perl modules, like macOS and Debian Wheezy, could have problems with that. In particular, it looks like obsolete versions of IO::Socket::SSL cause problems for Mojolicious. You can set up a local library for Perl modules (described in the get_iplayer install docs) and install the latest versions of both modules to override obsolete system packages. This is not a problem with get_iplayer itself, so updating to 3.06+ will have no effect.

**2017-10-26**: A change in the formatting of BBC schedule pages broke TV cache updating, resulting in no new programmes being added to the get_iplayer cache. This was fixed in v3.06. All users should update to 3.06+ immediately.

**2017-10-12**: A bug introduced in v3.03 caused MP4 conversions to be skipped when using the PVR function. This was fixed in v3.04. If you are using v3.03, update to v3.06+ immediately.

**2017-10-12**: iPlayer episode pages are now redirected from "http" to "https" URLs. However, Quick URL recording in the Web PVR Manager v3.04 did not allow "https" URLs. This was remedied in v3.05. If you use Quick URL, update to v3.06+ immediately.