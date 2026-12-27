# Per-frame CAN timestamps in PlotJuggler

## Problem

`can` events in rlogs stamp every frame in a batch with the same `Event.logMonoTime` (~100 Hz pandad loop). Sub-10 ms timing (e.g. Honda PT steer bypass 5 ms after radar `0xE4`) collapses to the same millisecond on the PlotJuggler x-axis.

## openpilot (this repo)

`cereal/log.capnp` `CanData.monoTime` (ns, monotonic). Pandad sets it per frame on RX. Legacy routes leave it at 0; tools fall back to `Event.logMonoTime`.

**JotPluggler** uses `monoTime` when present (`generate_event_extractors.py`).

**Cabana** (live panda + route replay) resolves each frame with `can_data_mono_time()` in `abstractstream.h`.

## PlotJuggler (companion PR)

PlotJuggler is **not** vendored here; `juggle.py` downloads [commaai/PlotJuggler](https://github.com/commaai/PlotJuggler) release binaries. To see ms detail in PlotJuggler, merge a plugin change in **`plotjuggler_plugins/DataLoadRlog/rlog_parser.cpp`**:

In `parseCanMessage()`, for each list element:

```cpp
uint64_t frame_nanos = last_nanos;
auto msg = elem.as<capnp::DynamicStruct>();
if (msg.has("monoTime")) {
  uint64_t frame_mono = msg.get("monoTime").as<uint64_t>();
  if (frame_mono != 0) {
    frame_nanos = frame_mono;
  }
}
const double frame_time = static_cast<double>(frame_nanos) / 1e9;
// use frame_time instead of time_stamp for _data_series.pushBack and can_data.nanos
```

Rebuild/release PlotJuggler (or use a fork) after openpilot with `monoTime` is on-device.

## Validation

After both land, on an Odyssey PT-bypass drive compare `can` src 1 vs src 129 `0xE4`: expect ~5 ms separation when `monoTime` is set, not 0 ms from batching alone.