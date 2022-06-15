# Windows Setup Notes

Cleaning up a new Windows install, from December 2022.

## Update Everything

This includes:

- Security updates
- Feature updates
- Driver updates

## Delete extra partition

In `diskpart`, with the disk and partition numbers added. This deletes the data on the partition.

```
list disk
select disk
list part
select part
delete part
```

## Debloat tools

These commands download a script and run it at once. Read the script first.

### Chris Titus

```
iwr -useb https://christitus.com/win | iex
```

### Sycnex

```
iwr -useb https://git.io/debloat|iex
```

## Default app Replacements

**Media Player:**

- [VLC](https://www.videolan.org/vlc/)
- [MPV](https://mpv.io/installation/)

**Image viewer:**

- [Image Glass](https://imageglass.org/release/imageglass-8-7-11-6-38)

**Office Suites:**

- [Onlyoffice](https://www.onlyoffice.com/download-docs.aspx?from=default#docs-community)
- [WPS Office](https://www.wps.com/)
- [Libreoffice](https://www.libreoffice.org/download/download-libreoffice/)

**Browsers:**

*Gecko based*

- [Firefox](https://www.mozilla.org/en-US/firefox/new/)
- [Waterfox](https://www.waterfox.net/)
- [Tor](https://www.torproject.org/download/)

*Chrome based*

- [Chrome](https://www.google.com/chrome/)
- [Chromium](https://www.chromium.org/getting-involved/download-chromium/)
- [Brave](https://brave.com/)
- [Vivaldi](https://vivaldi.com/download/)
- [Opera](https://www.opera.com/)
- [Opera GX](https://www.opera.com/gx)

**Mail**

- [mailspring](https://getmailspring.com/)
- [thunderbird](https://www.thunderbird.net/en-US/)
- [eM Client](https://www.emclient.com/)
- [Mailbird](https://www.getmailbird.com/)

## Group Policy Editor on Windows Home

Run [`enable-group-policy-editor.bat`](enable-group-policy-editor.bat). It asks for administrator rights and installs the packages that Windows already has.

## God Mode

A folder with this name opens a list of all Windows settings:

```
GodMode.{ED7Ba470-8E54-465E-825C-99712043E01C}
```
