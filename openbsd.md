**Before you begin**: Check the version number of get_iplayer packaged for your system against the version number of the latest get_iplayer release [here](https://github.com/dinkypumpkin/get_iplayer/releases).  If the version packaged for your system is older than the latest release, **please do not install it**.  It is likely to be at least partially broken. Use the [manual installation instructions](../wiki/manual) to install the get_iplayer CLI and Web PVR Manager.  You may still be able to use the instructions below to install get_iplayer dependencies for your system, but please be aware that these pages are updated infrequently and may contain obsolete information.

## OpenBSD

These instructions are for OpenBSD 5.4-release.  The instructions assume that you are logged in as root, but you may perform the installation commands with `sudo`.

### Command-line Interface (CLI)

1. Install get_iplayer package and dependencies from release repository (assumes PKG_PATH configured)

        pkg_add get_iplayer

2. Install components not installed with get_iplayer package

        pkg_add ffmpeg mplayer p5-Net-SMTP-SSL p5-Authen-SASL p5-Net-SMTP-TLS-ButMaintained

3. Run CLI with:

    	get_iplayer [...]

### Web PVR Manager (WPM)

The WPM is not installed with the get_iplayer package.  Use the [manual installation procedure](manual).