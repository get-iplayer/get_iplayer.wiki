## Git HEAD - Windows

"Git HEAD" is the latest development version of get_iplayer from the Git repository. There may be occasions when you wish to use the Git HEAD version of get_iplayer in order to test bug fixes or new features.

**IMPORTANT: The Git HEAD version of get_iplayer may contain new bugs and breaking changes - use with caution. Before installing Git HEAD, be sure you know how to restore your previous version.**

Windows lacks a built-in command line downloader, but you may install either [curl](http://www.paehl.com/open_source/?download=curl_730_0_ssl.zip) or [wget](http://downloads.sourceforge.net/gnuwin32/wget-1.11.4-1-setup.exe) yourself and use the [download instructions for Linux/Unix/OS X](githeadunix).  The only difference is that you should rename the CLI script from "get_iplayer" to "get_iplayer.pl" after downloading.  The instructions below describe an alternative method to download the files with your web browser.

Updating an existing Windows installation is different from updating a Linux/Unix/OS X installation.  Regardless of how you download the Git HEAD scripts, use the update instructions below.

### Read this first

The update process requires you run several commands at the Windows command prompt.  If you don't know how to use the command prompt, some basic information can be found [here](http://www.7tutorials.com/7-ways-launch-command-prompt-windows-7-windows-8) and [here](http://www.7tutorials.com/command-prompt-how-use-basic-commands).

In order to copy the updated get_iplayer scripts into the install directory, you must use a Windows command prompt opened with adminstrator privileges.  Instructions for doing this can be found via these links: [Windows 7/Vista](http://www.howtogeek.com/howto/windows-vista/run-a-command-as-administrator-from-the-windows-vista-run-box/) or [Windows 8](http://www.howtogeek.com/194041/how-to-open-the-command-prompt-as-administrator-in-windows-8.1/)

If, after reading the linked information linked, you do not understand the instructions below, stop here and do not attempt to update get_iplayer.  Wait for the next formal release.

#### Command-line Interface (CLI)

1. Download the updated CLI script

    **Do not attempt to download the script to `C:\Program Files\get_iplayer` or `C:\Program Files (x86)\get_iplayer`. Download the script  to your browser download directory.**

	Click link below to open file in your browser, then type Ctrl-S to save after file loads:

	<https://raw.github.com/get-iplayer/get_iplayer/master/get_iplayer>

	**NOTE:** Make sure the file is saved as a plain text file (Text Document).  Save the file as `get_iplayer.pl.txt`.

2. Back up and replace existing CLI script (requires administrator privileges)

    **Do not perform the commands below in the get_iplayer console window.  Open a command prompt with administrator privileges as described above and then navigate to your working directory with the CD system command.  Replace `\path\to\working\directory` with the path to your browser download directory.  Do not use `\path\to\download\directory` verbatim.**

        cd \path\to\download\directory
        rename get_iplayer.pl.txt get_iplayer.pl
        copy "C:\Program Files\get_iplayer\get_iplayer.pl" get_iplayer.pl.bak
        copy get_iplayer.pl "C:\Program Files\get_iplayer\get_iplayer.pl"

    You should be prompted to overwrite the target file - answer Yes.        

    NOTE: Replace `C:\Program Files` with `C:\Program Files (x86)` for 64-bit Windows.

#### Web PVR Manager (WPM)

1. Download the updated WPM script to a working directory

    **Do not attempt to download the script to `C:\Program Files\get_iplayer` or `C:\Program Files (x86)\get_iplayer`. Download the script to your browser download directory.**


	Click link below to open file in your browser, then type Ctrl-S to save after file loads:

	<https://raw.github.com/get-iplayer/get_iplayer/master/get_iplayer.cgi>

	**NOTE:** Make sure the file is saved as a plain text file (Text Document).  Save the file as `get_iplayer.cgi.txt`. 

2. Back up and replace existing WPM script (requires administrator privileges)

    **Do not perform the commands below in the get_iplayer console window.  Open a command prompt with administrator privileges as described above and then navigate to your working directory with the CD system command.  Replace `\path\to\download\directory` with the path to your browser download directory.  Do not use `\path\to\download\directory` verbatim.**

        cd \path\to\download\directory
        rename get_iplayer.cgi.txt get_iplayer.cgi
        copy "C:\Program Files\get_iplayer\get_iplayer.cgi" get_iplayer.cgi.bak
        copy get_iplayer.cgi "C:\Program Files\get_iplayer\get_iplayer.cgi"

    You should be prompted to overwrite the target file - answer Yes.        

    NOTE: Replace `C:\Program Files` with `C:\Program Files (x86)` for 64-bit Windows.