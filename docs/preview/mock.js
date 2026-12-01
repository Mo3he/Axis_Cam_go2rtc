"use strict";

const previewConfigKey = "go2rtc-preview-config-v1";
const sampleConfig = `# go2rtc.yaml (sample)
api:
  listen: ":1984"

rtsp:
  listen: ":8554"

webrtc:
  listen: ":8555"

streams:
  sample-entry: rtsp://entry.example/axis-media/media.amp
  sample-overview: rtsp://overview.example/axis-media/media.amp
`;
