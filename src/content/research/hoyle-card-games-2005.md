---
title: "Hoyle Card Games 2005: Wine Compatibility Investigation"
description: "Investigating a Cinepak-related startup failure, developing a guided compatibility workaround, and validating legacy game functionality on Gentoo and Linux Mint."
date: 2026-12-25
status: investigating
project: hoyle
tags:
  - Wine
  - Gentoo
  - Linux Mint
  - Cinepak
  - Legacy Gaming
  - Software Preservation
---

## Research Overview

Hoyle Card Games 2005 is part of Linux Mod Lab's legacy gaming
compatibility research initiative.

This investigation originated from a practical challenge:
helping users transition from Windows to Linux without losing
access to their favorite classic games.

Our objective is not simply to launch the application, but to
identify compatibility barriers, develop reproducible solutions,
and make the installation and gameplay experience accessible
to ordinary Linux users.

## Initial Testing Environment

The original investigation was conducted on December 13, 2026.

| Component | Configuration |
| --- | --- |
| Distribution | Gentoo Linux |
| Kernel | 7.3.7-gentoo-workstation-hwmon |
| Wine | 11.0 |
| Processor | AMD Ryzen 9 9950X |
| Host architecture | x86_64 |
| Application architecture | 32-bit Windows (PE32, i386) |
| Installation media | Original optical media (ISO9660) |

The tested executable was identified as
`HoyleCardGames2005.exe`, with a recorded size of
5,402,624 bytes.

Its SHA-256 checksum was:

`3f86db731f558cb69391bbc1f446adcb0501cb1789cc9de20a12491d793440cd`

## Initial Compatibility Barrier

The application encountered a repeatable startup failure
associated with introductory video playback.

Wine diagnostic logs repeatedly reported:

    err:iccvid:decode_cinepak CVID: unknown chunk_id 00000000

The baseline repeat subsequently produced an unhandled
read-access page fault in the same thread.

These observations strongly implicate the Cinepak decoding
path, although the precise underlying defect has not yet
been established.

## Experimental Results

Eleven timestamped investigation sessions were preserved,
including diagnostic logs, exit statuses, launch commands,
and configuration snapshots where available.

| Experiment | Wine exit code |
| --- | --- |
| Initial launch | 5 |
| Baseline repeat | 5 |
| Dash-prefixed SkipMovie argument | 5 |
| Slash-prefixed SkipMovie argument | 5 |
| Bare SkipMovie argument | 5 |
| Escape during introduction | 5 |
| Cinepak decoder disabled | 0 |
| Preferences investigation | 0 |
| Introduction disabled | 0 |
| FaceCreator trace | 0 |
| FaceCreator symbolic link | 0 |

The first six experiments returned exit code 5.
The remaining five returned exit code 0.

An exit code of zero indicates normal process termination,
but does not independently establish complete gameplay
or feature compatibility.

## Cinepak Compatibility Workaround

The first successful launch was recorded after disabling
Wine's Cinepak decoder for the application process:

    WINEDLLOVERRIDES="iccvid=" wine ./HoyleCardGames2005.exe

This allowed the investigation to proceed beyond the
original startup barrier.

Subsequent preferences testing recorded the following
configuration changes:

| Setting | Original value | Modified value |
| --- | --- | --- |
| MaximizeWindow | 0 | 0 |
| FullScreen | 1 | 0 |
| SkipMovie | Not present | 1 |

Rather than permanently disabling the decoder, our installer
implements a guided first-launch procedure.

The user launches the game with the decoder disabled,
opens the game's environment preferences, disables the
introductory movie, and exits normally.

After the user confirms that the preference was saved,
subsequent normal launches proceed without the Cinepak
decoder override.

A recovery launch option remains available.

## FaceCreator Compatibility

A separate investigation examined FaceCreator functionality
and differences between expected and actual installation
paths within the Wine prefix.

The compatibility solution uses a symbolic link connecting
the expected FaceCreator directory under Program Files
to the installed directory under Program Files (x86).

The installer checks existing paths before creating the
link and refuses to overwrite conflicting files.

FaceCreator functionality has subsequently been confirmed
on the Linux Mint validation system.

## Installer Development

Linux Mod Lab developed a private Debian-format installer
and launcher for Linux Mint.

The current archived version is 0.2.0.

The Python-based package builder was developed on Gentoo
Linux and implements:

- SHA-256 verification of original installation media.
- Debian package generation.
- Wine dependency declarations.
- A dedicated application-specific Wine prefix.
- Graphical installation guidance using Zenity.
- Per-session diagnostic logging.
- Concurrent launch protection.
- FaceCreator path compatibility.
- Desktop shortcut integration.
- Guided first-launch configuration.
- Normal and recovery launch modes.
- Protection against overwriting existing shortcuts.
- SHA-256 verification of generated packages.

The current installer and its corresponding Python builder
passed archive checksum verification on December 25, 2026.

## Cross-Distribution Validation

The original compatibility investigation was conducted
on Gentoo Linux.

The resulting private installer was subsequently deployed
to a separate Linux Mint computer.

Functional validation on that system confirmed:

- Successful installation.
- Successful application launch.
- Working gameplay.
- Working FaceCreator functionality.
- Successful subsequent normal launches.

These findings establish a working compatibility solution
on the tested systems, but do not guarantee compatibility
across every Linux distribution, Wine version, or hardware
configuration.

## Current Compatibility Status

| Area | Status |
| --- | --- |
| Original startup failure | Workaround identified |
| Application launch | Confirmed working |
| Gameplay | Confirmed working on validation system |
| FaceCreator | Confirmed working on validation system |
| Linux Mint installer | Functionally validated |
| Underlying Cinepak defect | Investigation remains open |
| Broader distribution compatibility | Additional testing needed |
| Public installer | Future development |

## Software Preservation and Distribution

The current installer was developed for private use with
legitimately owned original game media.

Linux Mod Lab does not distribute proprietary game assets.

Future public installer development will focus on portable,
open-source installation tools that accept original game
media supplied by the user.

## Research Conclusions

This investigation demonstrates that legacy Windows games
can remain accessible on modern Linux systems through
targeted compatibility research and carefully designed
installation procedures.

The Cinepak-related startup barrier has an effective
workaround, and the resulting installation has been
functionally validated on Linux Mint.

Further investigation is encouraged to establish the
underlying decoder defect, evaluate additional Wine
versions, and expand cross-distribution compatibility.

Successful and unsuccessful experiments remain equally
valuable to our ongoing research.
