## Programme information

**[Click here for all display options](manpage#display-options)** ([return to ToC](documentation))

* [Programme metadata](#info-metashow)
* [Metadata files](#info-metafile)
* [Thumbnail images](#info-thumb)
* [Update multiple files](#info-multiple)
* [Media stream info](#info-stream)

<a name="info-metashow"></a>

### Programme metadata

Display the programme metadata for index 123:

    get_iplayer --info 123

Display the programme metadata for PID b012hbg5:

    get_iplayer --info --pid=b012hbg5

<a name="info-metafile"></a>

### Metadata files

The programme metadata can be additionally downloaded using the `--metadata` option..

Save the metadata after a successful download into an XML file in the output directory:

    get_iplayer --metadata --get 123

Save **only** the metadata for a programme into an XML file (but don't record the programme). This is useful if you forgot to download the metadata when recording.

    get_iplayer --metadata-only --metadata 123

<a name="info-thumb"></a>

### Thumbnail images

 A programme thumbnail can be automatically downloaded using the `--thumbnail` option.

    get_iplayer --thumbnail --get 123

Save **only** the thumbnail(s) for a programme (but don't record the programme). This is useful if you forgot to get the thumbnail when recording.

    get_iplayer --thumbnail-only 123

<a name="info-multiple"></a>

### Update multiple files

As long as your programmes remain in the directory they were originally recorded into you can retrospectively download the thumbnail, metadata or subtitles of the shows in your recordings history, provided that the resources are still available from the iPlayer site.

Get all thumbnails for files that still exist (in this case for programmes matching 'Doctor Who'):

    get_iplayer --thumbnail-only --history --skipdeleted "Doctor Who"

Get all the metadata files (in generic format) for files that still exist:

    get_iplayer --metadata-only --metadata=generic --history --skipdeleted

Get all subtitles for files that still exist (Note that you can only get subs if the programme is still available on iPlayer):

    get_iplayer --subtitles-only --history --skipdeleted

<a name="info-stream"></a>

### Media stream information

Display the various media stream URLs and related info for programme index 123:

    get_iplayer --streaminfo 123

