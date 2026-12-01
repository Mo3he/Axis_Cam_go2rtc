# Third-party notices

This ACAP package redistributes the go2rtc streaming server binary.

## go2rtc

- Project: <https://github.com/AlexxIT/go2rtc>
- Author: Alexey Khit
- License: MIT

The go2rtc binary is downloaded at build time and bundled in `app/lib/`. A copy
of its license is included in the package as `lib/go2rtc.LICENSE`. The full text
follows.

The [offline dashboard preview](docs/preview/) adapts the dashboard, source
list, config editor, log and network pages, and YAML schema from go2rtc
`v1.10.0`. It carries a copy of the
[go2rtc MIT license](docs/preview/go2rtc.LICENSE) and serves the editor's
dependencies locally:

- Monaco Editor `0.55.1`: [MIT license](docs/preview/vendor/monaco/LICENSE)
  and [third-party notices](docs/preview/vendor/monaco/ThirdPartyNotices.txt).
- js-yaml `4.1.1`: [MIT license](docs/preview/vendor/js-yaml/LICENSE).

## go2rtc HKSV variant

The `go2rtc_hksv` package (`app_hksv/`) bundles a binary built from
[Mo3he/go2rtc](https://github.com/Mo3he/go2rtc) (`hksv` branch), a fork of the
same project adding Apple HomeKit Secure Video support. It is licensed under the
same MIT terms below.

```text
MIT License

Copyright (c) 2022 Alexey Khit

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
