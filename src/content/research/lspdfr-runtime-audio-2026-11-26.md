---
title: "LSPDFR Compatibility Research: Extended Runtime and Audio Stability Assessment"
description: "Preliminary improvements in runtime stability, DirectSound resource behavior, and scanner audio recovery under Proton Experimental."
date: 2026-11-27
status: investigating
project: gta-v-lspdfr
tags:
  - Gentoo
  - LSPDFR
  - Proton
  - Wine
  - DirectSound
  - PipeWire
  - Audio
---

Date: 2026-11-26

## Status
Playable with limitations.
Preliminary compatibility improvement observed.
Repeatability testing pending.

## Environment
- Gentoo Linux 2.18
- Kernel 6.18.39-gentoo-consolefix-xbox
- AMD Radeon RX 9070 XT
- Mesa 26.2.7
- PipeWire 1.6.9
- WirePlumber 0.5.18
- Proton Experimental 11.0-20261112
- Proton build timestamp: 1794497090

## Plugin configuration
- LSPDFR 0.4.9695.26411
- Prowler Radar 1.3.1.0
- RAGENativeUI 1.9.3.0
- XScanner 4.0.2461.3
- Forge 1.0.2461.3
- StopThePed not active

## Monitoring results
- Total resource samples: 1375
- GTA V process samples: 1327
- Game process observation: 1h 51m 39s
- No crashes reported during the session
- Maximum DirectSound mixer threads: 1
- Maximum GTA V file descriptors: 1871
- Maximum GTA V threads: 404
- Maximum PipeWire file descriptors: 132
- Maximum PipeWire-Pulse file descriptors: 150
- WirePlumber file descriptors: constant at 55

## Audio observations
Intermittent scanner audio failures occurred.
Unlike historical persistent failures, scanner
audio recovered without restarting the game,
plugins, or audio subsystem.

Other game audio remained functional.

Historical DirectSound mixer thread accumulation
was not observed during this session.

Forge successfully initialized its XAudio2
engine with stereo output at 48000 Hz.

XScanner passed dependency checks and continued
processing phrase requests during gameplay.

Sixteen phrase resolution warnings reported
empty buffers. Their relationship to observed
scanner silence remains unconfirmed.

## Resource behavior
Audio subsystem resources exhibited distinct
plateaus rather than continuous accumulation.

GTA V file descriptors and thread counts
remained within bounded observed ranges
following initialization.

Audio subsystem resources declined substantially
following game termination.

## Relevant software updates
2026-10-27: PipeWire 1.6.9
2026-10-27: WirePlumber 0.5.18
2026-11-15: Proton Experimental update
2026-11-20: Mesa 26.2.7

## Limitations
Multiple software components changed between
documented test sessions.

No individual update has been established
as the cause of the improvement.

Sampling intervals may miss transient events.
Stable resource counts do not exclude all leaks.

Successful XScanner audio playback has not
been independently established.

Results represent a single extended session.

## Next objectives
1. Preserve current reference configuration.
2. Repeat extended gameplay testing.
3. Correlate scanner failures with log timestamps.
4. Evaluate XScanner independently.
5. Reintroduce StopThePed in a controlled test.
6. Recruit cross-distribution volunteer testers.
7. Investigate pursuit menu rendering separately.

## Conclusion
Substantial improvement in observed runtime
behavior compared with historical testing.

The persistent scanner audio failure was not
observed in its historical form.

The underlying cause remains undetermined.
Full compatibility has not yet been established.
