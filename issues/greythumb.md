### Thumbnails appear as grey rectangles [FIXED in v2.86]

**2014-04-02**: The BBC recently changed the way that programme thumbnail images are generated.  For some programmes, this change means that get_iplayer produces a thumbnail that is a grey rectangle rather than the appropriate image.  The workaround for this problem is to set an explicit value for --thumbsize in your preferences:

	get_iplayer --prefs-add --thumbsize=2

2 is the normal default size, but you may use values 1-6. Thumbnail size  for each value is shown below.

	1 => 86x48
	2 => 150x84
	3 => 178x100
	4 => 512x288
	5 => 528x297
	6 => 640x360

get_iplayer has been patched to deal with this problem, so you may also manually update to the latest version rather than setting a preference as explained above.  See the "Git HEAD" section of the [installation page](installation).