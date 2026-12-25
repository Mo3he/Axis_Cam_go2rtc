# Changelog

All notable changes to this project are documented here. Each version
links to its full release notes on GitHub.

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## 1.11.0-2 - 2026-12-25

- Changes to the app; still upstream 1.11.0.
- HKSV variant: when a camera or ffmpeg source reconnects, picture and sound stay in step
  for programs that are still connected. Before, a recorder such as MediaMTX could lose the
  picture or the sound of every recording from then on, until it was restarted. The fix is
  also proposed to go2rtc ([#2932](https://github.com/AlexxIT/go2rtc/pull/2932)); the
  standard variant gets it when go2rtc releases it.
- HKSV variant: ONVIF event messages in the log follow `log.level`. Before, every poll was
  written to the log.

## 1.11.0-1 - 2026-12-23

- Changes to the app; still upstream 1.11.0.
- New look for the app's page, like Event Engine and the camera's own pages: light
  and dark, and a layout for phones. It is the same page in both variants of the app.
- The page tells when there is a newer version, with a link to it, and has a
  *Check for updates* button. The browser asks GitHub at most once a day.
- After an update, the browser fetches the page's new style and script files by itself.
  Before, it could go on using the old ones, and the page looked wrong until a forced refresh.

## 1.11.0 - 2026-12-17

- Update to upstream 1.11.0.
- Declared minimum AXIS OS (`compatibleOsVersions`) lowered from 12.10.68 to 11.11, the oldest AXIS OS the app is device-tested on. AXIS OS before 12.10 ignores the field; on 10.x the settings page cannot reach the app (reverse proxies need 11.8 or later).

## 1.10.0 - 2026-11-30

- Update to upstream 1.10.0.

## 1.9.15 - 2026-10-26

- Update to upstream 1.9.15.
- HKSV variant: merged upstream 1.9.15 into the HKSV fork, labelled 1.9.15,
  and rebuilt with Go 1.27.3 (the first 1.9.15 HKSV build carried 17 Go
  standard library vulnerabilities).

## [1.9.14-Signed] - 2026-07-21 - go2rtc 1.9.14 (Signed)

- Packages are now signed with the Axis ACAP signing service and install
  normally on AXIS OS 12.10 and later.
- Vendor updated to `moshe@mohome.net` with the registered vendor ID.
- Upgrading from an earlier unsigned version can fail with "Couldn't
  install: app" (device log: "Vendor ID in manifest does not match the
  vendor ID of the previous version"). Back up your config, uninstall the
  old version, then install this one.

## [1.9.14-1] - 2026-07-07 - go2rtc 1.9.14-1 (AXIS OS 13 ready)

## [1.9.14] - 2026-06-26 - go2rtc ACAP 1.9.14

[1.9.14-1]: https://github.com/Mo3he/Axis_Cam_go2rtc/releases/tag/v1.9.14-1
[1.9.14]: https://github.com/Mo3he/Axis_Cam_go2rtc/releases/tag/v1.9.14
