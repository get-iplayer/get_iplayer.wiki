### Known Issues

#### 2017-03-22: Windows: `<dir>` breaks custom command if output directory is UNC path

Leading backslashes are escaped, but shouldn't be. Workaround is to map share point to drive letter and use drive letter in output directory setting.