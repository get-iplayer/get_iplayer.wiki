## Indexing and caching

**[Click here for all config options](manpage#config-options)** ([Return to ToC](documentation))

* [Cache basics](#basics)
* [Programme types](#progtype)
* [Refreshing the cache](#refresh)
* [Filtering channels for indexing](#filter)
* [Rebuilding the cache](#rebuild)

<a name="basics"></a>

### Cache basics

get_iplayer maintains a local cache of programme data indexed from BBC schedules. This is used for searching and support of PVR functionality. Key points to remember:

- Indexing only covers programmes scheduled for broadcast on BBC linear services. BBC Three, iPlayer exclusives and red button programmes are not indexed.
- **get_iplayer does NOT index 30 days of programme listings every time the cache is updated** - it indexes no further back than the beginning of the previous calendar week. This means that you must update your cache each calendar week for a month after installation in order to build up a full 30 days of programme data. From then on, the 30-day buffer should be maintained as long as you update the cache at least once per calendar week.
- Once the cache has been updated in the current week, the previous week is no longer indexed. If you should need to re-index programmes from a previous week, see [Rebuilding the cache](#rebuild).
- All programmes will be retained in the cache for 30 days even if they should expire sooner (availability information is not available from schedule pages). This means that unavailable programmes will appear in search results. Many of these are ephemeral programmes such as newscasts and weather forecasts, but some unavailable entertainment programmes and films will also be returned in search results.
- No programme is retained in the cache for longer than 30 days, regardless of how long it is available from the iPlayer site.
- Whenever a cache file is updated, the previous version is now saved in your profile directory with `.old` appended to the file name. If you encounter any problems, you can restore the previous cache file by copying the `.old` backup over the current version.

<a name="progtype"></a>

### Programme types

By default, get_iplayer only indexes and searches for TV programmes. You can configure it to index and search both TV and radio programmes with:

    get_iplayer --prefs-add --type=tv,radio

Or just radio programmes:

    get_iplayer --prefs-add --type=radio

<a name="refresh"></a>

### Refreshing the cache

The programme index cache is automatically updated whenever its files haven't been updated for the period of time defined by `--expiry` (default 4 hours). You can use `--refresh` to force a cache update at any time.

Normal cache updates will only incorporate programme schedules for the current calendar week unless you didn't update during the previous calendar week, in which case it will be included as well. There is typically never any value in re-indexing programme schedules from the previous week. However, you can use an appropriate value for the `--refresh-limit` option with `--refresh` to force programme indexing to include a previous week.

Refresh the TV programme cache (or whatever you have defined for `--type` in preferences:

    get_iplayer --refresh

Refresh the TV and radio programme caches:

    get_iplayer --refresh --type=tv,radio

Alternative syntax to refresh the TV and radio caches:

    get_iplayer --refresh --type=all

Don't automatically update cache until it is at least a day old:

    get_iplayer --get 123 --expiry=86400

Effectively suppress automatic cache update by setting `--expiry` to a huge number:

    get_iplayer --get 123 --expiry=99999999

<a name="filter"></a>

### Filtering channels for indexing

You can greatly speed up indexing by configuring get_iplayer to ignore channels that are not of interest. Examples:

Exclude kiddie channels, but index all others:

    get_iplayer --prefs-add --refresh-exclude="CBBC,CBeebies"

Index only kiddie channels:

    get_iplayer --prefs-add --refresh-include="CBBC,CBeebies"

Index only Radio 4 and Radio 4 Extra (assumes `--type` in preferences includes "radio"). The string "Radio 4" will match both channels:

    get_iplayer --prefs-add --refresh-include="Radio 4"

Index only Radio 4 (assumes `--type` in preferences includes "radio"). The regular expression "Radio 4$" will match only Radio 4:

    get_iplayer --prefs-add --refresh-include="Radio 4$"

You can also exclude/include channels by group. There are three groups for both TV and radio: "national", "regional" and "local". The contents of the groups can be found **[here](channels)**. Examples:

Except for short-lived local news bulletins, there are very few unique programmes on local BBC One variants. They can be ignored with:

    get_iplayer --prefs-add --refresh-exclude-groups-tv="local"

If you are not interested in programmes on any local radio stations, they can be excluded with:

    get_iplayer --prefs-add --refresh-exclude-groups-radio="local"

There is also a combined syntax to exclude the same group(s) for both TV and radio:

    get_iplayer --prefs-add --refresh-exclude-groups="local"

Exclusion/inclusion of individual channels can layered onto group exclusions/inclusions. Examples:

To exclude all regional and local TV channels as well kiddie channels:

    get_iplayer --prefs-add --refresh-exclude-groups-tv="regional,local" --refresh-exclude="CBBC,CBeebies"

To exclude all regional and local radio stations as well as news/talk radio:

    get_iplayer --prefs-add --refresh-exclude-groups-radio="regional,local" --refresh-exclude="Radio 5 live,World Service"

To exclude all regional and local TV channels except BBC Two England and BBC One London:

    get_iplayer --prefs-add --refresh-exclude-groups-tv="regional,local" --refresh-include="BBC Two England,BBC One London"

To exclude all regional and local radio stations except Radio Scotland and Radio Kent:

    get_iplayer --prefs-add --refresh-exclude-groups-radio="regional,local" --refresh-include="Radio Scotland,Radio Kent"

<a name="rebuild"></a>

### Rebuilding the cache

If your cache should ever become corrupted, or you find that it is missing some programmes broadcast on the BBC within the past 30 days, you can rebuild it with:

    get_iplayer --cache-rebuild --type=tv,radio

Omit the `--type` option to cache only TV programmes. You can also apply `--refresh-exclude[-groups]` and `--refresh-include[-groups]` options as you can with `--refresh`.  Rebuilding your cache can be a slow process since it restores a full 30 days of programme listings.

You can rebuild only a portion of the cache by refreshing with `--refresh-limit` to specify the number of previous days to re-index:

    get_iplayer --refresh --refresh-limit=15 --type=tv,radio

