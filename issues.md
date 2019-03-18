## get_iplayer Known Issues

**v3.20:** If you find that BBC Scotland programmes of interest are missing from search results, force all available BBC Scotland programmes to be indexed and cached with (ignore any 404 errors): 

        get_iplayer --refresh --refresh-include="BBC Scotland" --refresh-limit=30

**v3.20:** When downloading with `--pid`, programme channel name is always set to default value of "BBC iPlayer". This is stored in the "©ART" MP4 atom during tagging, which typically shows up as the Artist name in iTunes and other media managers. This does not affect downloads using a brand/series PID with `--pid-recursive`. As a workaround for supported programmes, you can use a search term in the form `pid:m0003958` with `--get` instead of the option `--pid=m0003958` to force get_iplayer to search its programme index cache and pick up the correct channel name. That will not work for BBC Three programmes, which are not indexed. get_iplayer requires an update to deal with changes in BBC programme metadata. This will be implemented in the next release. 