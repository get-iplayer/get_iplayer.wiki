## Metadata Tagging

**[Click here for all metadata tagging options](manpage#tagging-options)** ([Return to ToC](documentation))

* [Tag scheme](#scheme)
* [Re-tagging files](#retag)
* [Tagging notes](#notes)

<a name="scheme"></a>

### Tag Scheme

get_iplayer uses the AtomicParsley utility to add metadata tags to downloaded files in MP4 and M4A format. The table below describes the scheme used to convert get_iplayer metadata into tags for downloaded programmes. The tag names were selected to match AtomicParsley parameter names.  Each tag is mapped, where possible, to the corresponding get_iplayer substitution parameter, AtomicParsley arg, MP4 atom.  The list of iTunes fields indicate where each tag will appear in the iTunes *Get Info* dialog.  Conversion rules specific to particular fields are indicated in the footnotes.

The TV* and hdvideo tags are written to video files only. The iTunes podcast-related tags are written when a `--tag-podcast[-{tv,radio}]` option is specified. All other tags are written to all files.

|Tag&#160;Name|Substitution&#160;Param<sup>1</sup>|AtomicParsley&#160;arg|MP4 atom|iTunes Field
|-----|-----|-----|-----|-----
|stik<sup>2</sup>|`<ext>`|`--stik`|stik|Options:Media&#160;Kind
|advisory<sup>3</sup>|`<guidance>`|`--advisory`|rtng|Summary:Advisory
|copyright<sup>4</sup>|`<dldate>`|`--copyright`|cprt|Summary:Copyright
|title|`<episode>`<sup>5</sup>|`--title`|©nam|Info:Song/Title
|artist|`<channel>`|`--artist`|©ART|Info:Artist
|albumArtist|BBC `<type>`<sup>6</sup>|`--albumArtist`|aART|Info:Album&#160;Artist
|album|`<name>`|`--album`|©alb|Info:Album/Programme
|grouping|`<categories>`|`--grouping`|©grp|Info:Grouping
|composer|BBC iPlayer (tv)<br/>BBC Sounds (radio)|`--composer`|©wrt|Info:Composer
|comment|`<descshort>`|`--comment`|©cmt|Info:Comments
|genre<sup>7</sup>|`<categories>`|`--genre`|©gen|Info:Genre
|year|`<firstbcast>`<sup>8</sup>|`--year`|©day|Info:Year
|tracknum|`<episodenum>`|`--tracknum`|trkn|Info:Track&#160;Number
|disk|`<seriesnum>`|`--disk`|disk|Info:Disc&#160;Number
|lyrics|`<desc>`<sup>9</sup>|`--lyrics`&#160;*OR*<br/>`--lyricsFile`<sup>10</sup>|©lyr|Lyrics
|description|`<descshort>`|`--description`|desc|Video:Description
|longDescription|`<desc>`|`--longDescription`<sup>10</sup>&#160;*OR*<br/>`--longdesc`<sup>10</sup>&#160;*OR*<br/>`--longdescFile`<sup>10</sup>|ldes|(Hidden):Long&#160;Description
|hdvideo<sup>11</sup>|`<quality>`|`--hdvideo`<sup>10</sup>|hdvd|(Browser):HD&#160;Icon
|TVShowName|`<name>`|`--TVShowName`|tvsh|Video:Show
|TVEpisode|`<pid>`|`--TVEpisode`|tven|Video:Episode&#160;ID
|TVSeasonNum|`<seriesnum>`|`--TVSeasonNum`|tvsn|Video:Season&#160;Number
|TVEpisodeNum|`<episodenum>`|`--TVEpisodeNum`|tves|Video:Episode&#160;Number
|TVNetwork|`<channel>`|`--TVNetwork`|tvnn|(Hidden):TV&#160;Network
|artwork|`<thumbfile>`|`--artwork`|covr|Artwork
|podcastFlag<sup>12</sup>|true|`--podcastFlag`|pcst|Options:Media&#160;Kind
|category<sup>12</sup>|`<categories>`<sup>13</sup>|`--category`|catg|(Hidden):Podcast&#160;Category
|keyword<sup>12</sup>|`<categories>`|`--keyword`|keyw|(Hidden):Podcast&#160;Keywords
|podcastGUID<sup>12</sup>|`<player>`|`--podcastGUID`|egid|(Hidden):Podcast&#160;GUID

1. Full list of substitution parameters may be found [here](subparams).

2. *TV Show* if MP4/M4V, *Movie* if MP4/M4V and `<categories>` contains "Film", *Normal* otherwise

3. *explicit* if `<guidance>` non-empty, *remove* otherwise

4. Year taken from `<dldate>`, e.g.: (C) 2023 BBC (programme data only)

5. Use `--tag-format-title="<title>"` for full title

6. *BBC TV*, *BBC Radio*

7. First item in `<categories>` used unless it is one of: ("Films", "Sign Zone", "Audio Described", "Northern Ireland", "Scotland", "Wales", "England"), in which case second item is used.  If `<categories>` is empty, set to *get_iplayer*

8. If `<firstbcast>` is not valid date, current date is used

9. `<player>` and `<web>` appended if present

10. Not available with all AtomicParsley versions

11. *2* if `<quality>` is fhd/1080p, *1* if `<quality>` is hd/720p, *0* otherwise

12. `--tag-podcast[-{tv,radio}]` required (incompatible with Music/Podcasts/TV apps on macOS 10.15 and higher)

13. Uses same rules as genre<sup>7</sup>

<a name="retag"></a>

### Re-tagging files

Metadata tags can be added (or re-added) to existing files with the `--tag-only` option. Use `--pid` to identify the programme whose metadata is to be used and `--tag-only-filename` to identify the file to modify:

    get_iplayer --pid=b08h31x5 --tag-only --tag-only-filename="Weather_for_the_Week_Ahead_-_2017-03-13_b08h31x5_original.mp4"

One or more files can be re-tagged if they are in the same locations recorded in your download history. For example, to re-tag all episodes of EastEnders in your download history:

    get_iplayer --history "EastEnders" --skipdeleted --tag-only

 You can use a regular expression to pick out specific PIDs from your download history for re-tagging:

    get_iplayer --history --fields=pid "m000q6ch|m000q70d|m000qd6m" --skipdeleted --tag-only

<a name="notes"></a>

### Notes

#### Obsolete AtomicParsley

Some Linux/BSD distros ship obsolete versions of AtomicParsley. Tagging will likely fail on large files (>4GB) if you are using AtomicParsley < 0.9.4, and there may be other problems. You may be able to install an alternate version of AtomicParsley - see [manual installation](unix#external-programs). See the [AtomicParsley repository](https://github.com/get-iplayer/atomicparsley) for instructions on building your own up-to-date version. If you use Windows or macOS and follow the [installation instructions](installation), you will have an up-to-date build of AtomicParsley.

#### Character Encoding

**Windows only**: The get_iplayer metadata is assumed to be encoded as UTF-8, but conversion to a single-byte character encoding can be forced with `--tag-no-unicode`. The default encoding for the system locale will be used, but it can be overridden with `--tag-encoding`. Characters that cannot be converted will be replaced by XML character references, e.g., &quot;знали&quot; becomes `&#x437;&#x43d;&#x430;&#x43b;&#x438;`.
