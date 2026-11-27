# GTA V Legacy / LSPDFR — Baseline Compatibility Testing

Protocol version: 1.0
Established: November 27, 2026

## Participation Philosophy

Linux Mod Lab is a spare-time passion project.

There are no deadlines, minimum testing durations,
required hours or participation commitments.

These procedures are suggested experiments, not assignments.
Participate whenever you have the time and interest.

Family, work and personal commitments come first.

## Research Objective

Evaluate GTA V Legacy, RAGE Plugin Hook and LSPDFR
compatibility across Linux distributions and hardware
configurations.

Document runtime stability, audio behavior, graphical
issues and other compatibility limitations.

## Reference Environment

The initial Linux Mod Lab reference configuration uses:

- Gentoo Linux
- Steam
- GTA V Legacy
- Proton Experimental
- Proton build: 1794497090 experimental-11.0-20261112-x86_64
- LSPDFR 0.4.9 Build 9695
- RAGENativeUI 1.9.3
- Prowler Radar 1.3.1
- XScanner 4.0.2461.3
- Forge 1.0.2461.3
- PipeWire 1.6.9
- WirePlumber 0.5.18
- StopThePed disabled

This is a documented reference configuration, not a
requirement for participation.

Record any differences in your testing environment.

## Before Testing

- Use GTA V Legacy rather than GTA V Enhanced.
- Conduct mod testing in Story Mode only.
- Record your current software configuration.
- Preserve existing working installations and configurations.
- Back up important configuration files before making changes.
- Obtain modifications from their legitimate distribution sources.

Do not downgrade system software or replace a working
installation solely to match the reference environment.

If you need installation assistance, contact Linux Mod Lab.

## Experiment 1 — Basic Game Compatibility

Launch GTA V Legacy through Steam.

Observe:

- Whether the game launches successfully.
- Whether Story Mode loads.
- General graphical and audio behavior.
- Controller or keyboard functionality.
- Any crashes, freezes or unexpected behavior.

If the game fails to launch, that is a useful result.

## Experiment 2 — Mod Initialization

Using your existing documented mod configuration,
observe whether RAGE Plugin Hook and LSPDFR initialize
successfully.

Record any errors or unexpected behavior.

## Experiment 3 — General Gameplay

Play normally and observe:

- Callout functionality.
- Scanner and dispatch audio.
- General game audio.
- Menu rendering.
- Controller functionality.
- Runtime stability.

There is no required gameplay duration.

## Experiment 4 — Audio Behavior

If scanner audio becomes unavailable, observe:

- Whether other game audio continues working.
- Whether subsequent scanner messages are audible.
- Whether audio recovers without intervention.
- Whether the problem appears intermittent or persistent.

Record approximate timestamps when practical.

There is no obligation to continue playing after
encountering a problem.

## Experiment 5 — Repeatability

If you feel like testing again, repeat the experiment
using the same configuration.

Observe whether previous results can be reproduced.

When experimenting with configuration changes,
change one variable at a time whenever practical.

## Advanced Diagnostics

Advanced resource monitoring, Wine tracing and source
code investigation are optional.

Separate diagnostic procedures may be developed for
contributors interested in these areas.

## Reporting Results

Use the volunteer test results template:

../templates/volunteer-test-results.md

Partial results, unsuccessful experiments and informal
observations are welcome.

Remove sensitive information from diagnostic logs
before submitting them.

Do not submit copyrighted game files.

## Final Note

You are not expected to solve the problems you encounter.

Discovering, documenting and sharing a compatibility
problem is itself a valuable contribution.

Experiment, learn, collaborate and have fun!
