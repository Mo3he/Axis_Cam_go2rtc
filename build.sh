#!/bin/sh
# Build the go2rtc ACAP and its HKSV variant (app_hksv/, Dockerfile.hksv) and
# copy the .eap files into the repository root.
#
# Usage:
#   ./build.sh                 # builds aarch64 and armv7hf
#   ./build.sh aarch64         # build a single architecture
#   GO2RTC_VERSION=v1.10.0 ./build.sh   # else the Dockerfile default is used
#
# The HKSV variant must report the same go2rtc version: Dockerfile.hksv stops
# the build if the Mo3he/go2rtc fork has not caught up with it yet.
#
# Override the container runtime with RUNTIME=docker|podman.
set -eu

# Prefer docker only when its daemon is reachable, else podman.
if [ -z "${RUNTIME:-}" ]; then
	if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
		RUNTIME=docker
	elif command -v podman >/dev/null 2>&1; then
		RUNTIME=podman
	elif command -v docker >/dev/null 2>&1; then
		RUNTIME=docker
	else
		echo 'Error: neither docker nor podman found in PATH' >&2
		exit 1
	fi
fi
echo "==> Using container runtime: $RUNTIME"

# Without GO2RTC_VERSION, use the Dockerfile default, so both variants are
# built against the same version.
if [ -z "${GO2RTC_VERSION:-}" ]; then
	GO2RTC_VERSION=$(sed -n 's/^ARG GO2RTC_VERSION=//p' Dockerfile)
fi

# Architectures: positional args win, else ARCHS env, else both.
if [ "$#" -gt 0 ]; then
	ARCHS="$*"
else
	ARCHS="${ARCHS:-aarch64 armv7hf}"
fi

for arch in $ARCHS; do
	echo "==> Building go2rtc ACAP for $arch (go2rtc $GO2RTC_VERSION)"
	"$RUNTIME" build \
		--build-arg ARCH="$arch" \
		--build-arg GO2RTC_VERSION="$GO2RTC_VERSION" \
		-t "go2rtc-acap:$arch" .

	cid="$("$RUNTIME" create "go2rtc-acap:$arch")"
	rm -rf "build_$arch"
	"$RUNTIME" cp "$cid:/opt/app" "build_$arch"
	"$RUNTIME" rm "$cid" >/dev/null
	cp build_"$arch"/*.eap . 2>/dev/null || true
	echo "==> Done: $(ls build_"$arch"/*.eap 2>/dev/null || echo '(no .eap found)')"

	echo "==> Building go2rtc HKSV ACAP for $arch"
	"$RUNTIME" build \
		--build-arg ARCH="$arch" \
		--build-arg GO2RTC_VERSION="$GO2RTC_VERSION" \
		-f Dockerfile.hksv \
		-t "go2rtc-hksv-acap:$arch" .

	cid="$("$RUNTIME" create "go2rtc-hksv-acap:$arch")"
	rm -rf "build_hksv_$arch"
	"$RUNTIME" cp "$cid:/opt/app" "build_hksv_$arch"
	"$RUNTIME" rm "$cid" >/dev/null
	cp build_hksv_"$arch"/*.eap . 2>/dev/null || true
	echo "==> Done: $(ls build_hksv_"$arch"/*.eap 2>/dev/null || echo '(no .eap found)')"
done
