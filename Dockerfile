# Axis ACAP package bundling go2rtc; the release binary is downloaded at build
# time, so no binaries are committed.
#
#   docker build --build-arg ARCH=aarch64 -t go2rtc-acap:aarch64 .
#   docker build --build-arg ARCH=armv7hf -t go2rtc-acap:armv7hf .

ARG ARCH=aarch64
ARG VERSION=12.10.0
ARG UBUNTU_VERSION=24.04
ARG REPO=axisecp
ARG SDK=acap-native-sdk

FROM $REPO/$SDK:$VERSION-$ARCH-ubuntu$UBUNTU_VERSION

# Re-declare after FROM so the args are available in the build stage.
ARG ARCH
ARG GO2RTC_VERSION=v1.11.0

COPY ./app /opt/app/
WORKDIR /opt/app

RUN case "$ARCH" in \
        aarch64) GO2RTC_ARCH=arm64 ;; \
        armv7hf) GO2RTC_ARCH=arm ;; \
        *) echo "Unsupported ARCH: $ARCH" && exit 1 ;; \
    esac && \
    curl -fsSL -o lib/go2rtc \
        "https://github.com/AlexxIT/go2rtc/releases/download/$GO2RTC_VERSION/go2rtc_linux_$GO2RTC_ARCH" && \
    chmod +x lib/go2rtc && \
    curl -fsSL -o lib/go2rtc.LICENSE \
        "https://raw.githubusercontent.com/AlexxIT/go2rtc/$GO2RTC_VERSION/LICENSE"

RUN sed -i "s/@ARCH@/$ARCH/" manifest.json

# AXIS OS sends no caching rules with the .js and .css files, so after an update a
# browser could go on using those of the version before. The pages therefore ask
# for them with a fingerprint of the page files behind the name.
RUN v=$(find /opt/app/html -type f | LC_ALL=C sort | xargs cat | md5sum | cut -c1-8) && \
    find /opt/app/html -name '*.html' -exec sed -i -E "s/((href|src)=\"[^\":?#]+\.(js|css))\"/\1?v=$v\"/g" {} + && \
    grep -rqF "?v=$v" /opt/app/html

# Build the supervisor and package the .eap.
RUN . /opt/axis/acapsdk/environment-setup* && acap-build -a go2rtc_run -a go2rtc.yaml ./
