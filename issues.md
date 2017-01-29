## Known Issues

### 2016-11-04: Podcast support broken

From: https://squarepenguin.co.uk/forums/thread-1085.html

The BBC has changed the content of podcast feeds and thus broken get_iplayer, with the result being invalid output file names and failed downloads. This manifests as error messages containing "ERROR: Cannot write or append"

There is no workaround. Setting your own file prefix with get_iplayer CLI won't help because the parsing of the file extension is also broken, leading to the same error. **Remove all podcasts from your PVR list to avoid problems downloading other programmes**.

A fix for this problem will not be released since podcast support has already been removed in the next release. Use a podcatcher application or download podcasts directly from the BBC.