## Subtitles

**[Click here for all recording options](manpage#recording-options)** ([Return to ToC](documentation))

* [Examples](#examples)
* [Raw subtitles](#raw)
* [Subtitle colours](#colours)

get_iplayer automatically converts subtitles to [SRT (SubRip text)](https://en.wikipedia.org/wiki/SubRip) format. Subtitles will be saved in a file with a `.srt` extension.

<a name="examples"></a>

### Examples

Record programme number 123 with subtitles (if available):

    get_iplayer --subtitles --get 123

A subtitle delay can be inserted (specified in milliseconds, here 5 secs):

    get_iplayer --subtitles --suboffset 5000 --get 123

(Re)download subtitles only (if available):

    get_iplayer --subtitles-only 123

There is a small chance that subtitles downloaded with `--subtitles-only` will have a slightly different filename to the associated video file downloaded previously. You may need to change it manually.

Require that subtitles are available in order to download a programme:

    get_iplayer --subtitles --subtitles-required --get 123

If multiple programme versions are available, those without subtitles will be skipped.

<a name="raw"></a>

### Raw subtitles

You can retain the raw [TTML (Timed Text Markup Language)](https://en.wikipedia.org/wiki/Timed_Text_Markup_Language) file with `--subsraw`:

    get_iplayer --subtitles --subsraw --get 123

The TTML file will have a `.ttxt` extension.

<a name="colours"></a>

### Subtitle colours

get_iplayer places `<font>` tags in SRT output to retain the subtitle colours in the TTML original. If your media player cannot use `<font>` tags in SRT files, or you don't like colour subtitles, use `--subs-mono` to produce monochrome subtitles. You can configure get_iplayer to always produce monochrome subtitles with:

    get_iplayer --prefs-add --subs-mono

