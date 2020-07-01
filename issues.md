## get_iplayer Known Issues

**v3.26 (macOS only):** The initial 3.26.0 version of the macOS installer package, released on 2020-06-28, was broken and was withdrawn on 2020-06-29. The installed get_iplayer script couldn't locate the bundled version of ffmpeg, so downloaded files were not converted to MP4 and metadata tags were not applied. You will see the message "WARNING: Required ffmpeg utility not found - not converting .ts file(s)" for each download. To correct this problem, all users should install the updated 3.26.1 version:

<https://github.com/get-iplayer/get_iplayer_macos/releases/tag


## 3.26 Windows x64

I am getting the following errors on the new version. If I install 3.25, the error goes away.

`INFO: Indexing tv programmes (concurrent)
Mojo::Reactor::Poll: Timer failed: Bad arg length for Socket::pack_sockaddr_in, length is 16, should be 4 at C:/Program Files/get_iplayer/perl/lib/Socket.pm line 1057.
Mojo::Reactor::Poll: Timer failed: Bad arg length for Socket::pack_sockaddr_in, length is 16, should be 4 at C:/Program Files/get_iplayer/perl/lib/Socket.pm line 1057.
Mojo::Reactor::Poll: Timer failed: Bad arg length for Socket::pack_sockaddr_in, length is 16, should be 4 at C:/Program Files/get_iplayer/perl/lib/Socket.pm line 1057.
Mojo::Reactor::Poll: Timer failed: Bad arg length for Socket::pack_sockaddr_in, length is 16, should be 4 at C:/Program Files/get_iplayer/perl/lib/Socket.pm line 1057.
Mojo::Reactor::Poll: Timer failed: Bad arg length for Socket::pack_sockaddr_in, length is 16, should be 4 at C:/Program Files/get_iplayer/perl/lib/Socket.pm line 1057.
Mojo::Reactor::Poll: Timer failed: Bad arg length for Socket::pack_sockaddr_in, length is 16, should be 4 at C:/Program Files/get_iplayer/perl/lib/Socket.pm line 1057.
Mojo::Reactor::Poll: Timer failed: Bad arg length for Socket::pack_sockaddr_in, length is 16, should be 4 at C:/Program Files/get_iplayer/perl/lib/Socket.pm line 1057.

ERROR: Failed to download BBC One Cambridgeshire schedule page (3/3): https://www.bbc.co.uk/schedules/p00fzl6h/2020/w27
ERROR: Connection error: Connect timeout

ERROR: Failed to download BBC News schedule page (3/3): https://www.bbc.co.uk/schedules/p00fzl6g/2020/w27
ERROR: Connection error: Connect timeout

ERROR: Failed to download BBC Four schedule page (3/3): https://www.bbc.co.uk/schedules/p00fzl6b/2020/w27
ERROR: Connection error: Connect timeout

ERROR: Failed to download BBC Alba schedule page (3/3): https://www.bbc.co.uk/schedules/p00fzl67/2020/w27
ERROR: Connection error: Connect timeout

ERROR: Failed to download BBC One Channel Islands schedule page (3/3): https://www.bbc.co.uk/schedules/p00fzl6j/2020/w27
ERROR: Connection error: Connect timeout
Mojo::Reactor::Poll: Timer failed: Bad arg length for Socket::pack_sockaddr_in, length is 16, should be 4 at C:/Program Files/get_iplayer/perl/lib/Socket.pm line 1057.
Mojo::Reactor::Poll: Timer failed: Bad arg length for Socket::pack_sockaddr_in, length is 16, should be 4 at C:/Program Files/get_iplayer/perl/lib/Socket.pm line 1057.
Mojo::Reactor::Poll: Timer failed: Bad arg length for Socket::pack_sockaddr_in, length is 16, should be 4 at C:/Program Files/get_iplayer/perl/lib/Socket.pm line 1057.

ERROR: Failed to download BBC One East Midlands schedule page (3/3): https://www.bbc.co.uk/schedules/p00fzl6l/2020/w27
ERROR: Connection error: Connect timeout

ERROR: Failed to download BBC One East schedule page (3/3): https://www.bbc.co.uk/schedules/p00fzl6k/2020/w27
ERROR: Connection error: Connect timeout

ERROR: Failed to download BBC One schedule page (3/3): https://www.bbc.co.uk/schedules/p00fzl6n/2020/w27
ERROR: Connection error: Connect timeout

ERROR: Failed to download BBC One London schedule page (3/3): https://www.bbc.co.uk/schedules/p00fzl6p/2020/w27
ERROR: Connection error: Connect timeout
`

etc.

Anyone know the problem?

Thanks.
aj4m2a
