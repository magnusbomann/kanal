#!/bin/bash
# Run with -destination id=... on clean simulators for the onboarding test.
cd "$(dirname "$0")/.." || exit 1
set -e
d=$(mktemp -d)
unzip -q AppStore/review-demo.zip -d "$d"
sed 's@https://kanalplayer.com@http://127.0.0.1:8733@g' "$d/demo.m3u" >"$d/films3.m3u"
printf '#EXTM3U\n#EXTINF:-1,Missing\nhttp://127.0.0.1:8733/missing.m3u8\n' >"$d/failure.m3u"
ruby -run -e httpd "$d" -b 127.0.0.1 -p 8733 >"$d/server.log" 2>&1 &
server=$!
trap 'kill "$server" 2>/dev/null || true; rm -rf "$d"' EXIT
xcodebuild -project Kanal.xcodeproj -scheme Kanal -parallel-testing-enabled NO test "$@"
