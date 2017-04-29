## Known Issues

### 2017-04-26: get_iplayer is mostly dead for a few days since the BBC removed XML data feeds

See: <https://squarepenguin.co.uk/forums/announcement-23.html>

#### Windows: `<dir>` breaks custom command if output directory is UNC path

Leading backslashes are escaped, but shouldn't be. Workaround is to map share point to drive letter and use drive letter in output directory setting.

#### Streams corresponding to `hls` modes not available for local news bulletins

A change in BBC data has made streams corresponding to `hls` recording modes for local news bulletins unavailable to get_iplayer. There is no workaround. All other streams are still available.
