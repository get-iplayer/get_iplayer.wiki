## get_iplayer Known Issues

**2018-07-07 (v3.16)**: `--history --before=720` doesn't list purgeable files (requires search term)

https://forums.squarepenguin.co.uk/thread-1833.html

**2018-08-06 (v3.16)**: From 2018-08-01, there is no longer a broadcast schedule published for BBC Radio Scotland Highland and Islands. This leads to error messages during cache updates:

    ERROR: Failed to download BBC Radio Scotland schedule page (3/3): https://www.bbc.co.uk/schedules/p00fzl8f/2018/w32
    ERROR: Response: 404 Not Found

Ubuntu 14.04 has an obsolete version of Mojolicious, so the error message will be:

    Mojo::Reactor::EV: Read failed: Mojo::UserAgent: Event "read" failed: Can't use string ("Not Found") as a HASH ref while "strict refs" in use at /usr/bin/get-iplayer line 6583.

The error messages can be ignored. The affected schedule page URLs will be removed in the next release of get_iplayer.