---
title: "Hoyle Board Games 5: Wine Compatibility Investigation"
description: "Investigating legacy game resource discovery, virtual CD-ROM integration, FaceMaker compatibility, and installation solutions for Linux."
date: 2026-12-25
status: investigating
project: hoyle
tags:
  - Wine
  - Gentoo
  - Linux Mint
  - Virtual CD-ROM
  - Legacy Gaming
  - Software Preservation
---

## Research Overview

Hoyle Board Games 5 is part of Linux Mod Lab's legacy gaming
compatibility research initiative.

This investigation focuses on preserving access to classic
Windows games while helping users transition to Linux.

Unlike our Hoyle Card Games 2005 investigation, which
identified a Cinepak-related startup failure, Board Games 5
presented challenges involving installation media, resource
discovery, and FaceMaker compatibility.

Our objective was to develop a maintainable installation
and runtime environment without modifying the original
game executables.

## Initial Testing Environment

The original investigation was conducted on December 14, 2026.

| Component | Configuration |
| --- | --- |
| Distribution | Gentoo Linux |
| Kernel | 7.3.7-gentoo-workstation-hwmon |
| Wine | 11.0 |
| Processor | AMD Ryzen 9 9950X |
| Host architecture | x86_64 |
| Installer architecture | 32-bit Windows (PE32, i386) |
| Publisher | Sierra On-Line, Inc. |
| Recorded software date | July 15, 2001 |

The original installation media was identified using
the following SHA-256 checksum:

`8bdce6ba97dc730687ea5a5d47271723f10a4f7d153748503eb97bb8818810d3`

## Experimental Results

Fourteen timestamped investigation sessions were preserved.

These sessions examined Wine initialization, installation,
application launches, FaceMaker compatibility, operation
without installation media, local resources, and resource
lookup behavior.

| Experiment | Sessions | Recorded exit code |
| --- | --- | --- |
| Wine initialization | 1 | Not recorded |
| Installation | 1 | 72 |
| Initial application launches | 2 | 0 |
| FaceMaker symbolic link | 4 | 0 |
| Without installation media | 1 | 0 |
| Local resource experiments | 2 | Not recorded |
| Local resource runtime | 1 | 0 |
| Resource tracing | 2 | 0 |

Ten application sessions returned exit code zero.

Normal process termination does not independently establish
complete gameplay, resource availability, or feature
compatibility.

The original Sierra installer returned exit code 72.
Subsequent application launches were possible, so the
installer exit code alone was not treated as proof of
installation failure.

## Installation Completeness

Our installer evaluates installation completeness by
checking for required executables, profile files, and
FaceMaker configuration files.

This approach avoids relying exclusively on the exit
status returned by the original Windows installer.

The launcher waits for Wine processes to finish before
evaluating whether the expected installation files
are present.

Incomplete installations can be retried without
automatically removing existing user data.

## Resource Discovery Investigation

Wine file tracing revealed repeated attempts to locate
texture resources within several directories.

Two recorded tracing sessions included lookup attempts
for the following files:

- 2500000.TEX
- 2500002.TEX

The observed resource search locations included:

| Search location | Recorded result |
| --- | --- |
| resource directory | Object name not found |
| resource/temporary directory | Object path not found |
| resource/optional directory | Object path not found |
| Game installation directory | Object name not found |

Wine reported the following NT status codes:

| Status code | Meaning |
| --- | --- |
| 0xc0000034 | STATUS_OBJECT_NAME_NOT_FOUND |
| 0xc000003a | STATUS_OBJECT_PATH_NOT_FOUND |

These findings demonstrate that the application searches
multiple locations for particular resources.

They do not independently establish whether the missing
files were essential to gameplay or whether alternative
resources were subsequently located.

## Virtual CD-ROM Compatibility Solution

Rather than relying on individual resource relocation,
our installer preserves the original installation media's
directory structure.

The launcher exposes this directory to the dedicated Wine
environment through a virtual drive registered as a CD-ROM.

The implementation includes:

- Preservation of the original disc directory structure.
- Automatic selection of an available Wine drive letter.
- Preference for drive H when available.
- Protection against overwriting existing drive mappings.
- Persistent storage of the selected drive letter.
- Registration of the virtual drive as a CD-ROM.
- Continued availability of installation media during gameplay.

This approach allows the original disc resources to remain
accessible without requiring the physical disc to remain
inserted during normal use.

Preserving the expected media environment may also be
applicable to other legacy Windows games that depend on
continued access to their original installation media.

## FaceMaker Compatibility

The investigation also examined differences between the
expected and actual FaceMaker installation paths.

The application expects FaceMaker under:

    C:\Program Files\WON\FaceMaker

The installed component is located under:

    C:\Program Files (x86)\WON\FaceMaker

Our launcher implements a symbolic link connecting the
expected directory to the installed component.

Existing conflicting paths are preserved rather than
overwritten.

FaceMaker functionality has subsequently been confirmed
on the Linux Mint validation system.

## Display Configuration

The installer implements an initial fullscreen configuration
within the game's existing board.INI file.

Before modifying the configuration, the launcher preserves
a backup of the original file.

The fullscreen setting is applied during initial
configuration rather than being forced during every
subsequent launch.

Fullscreen operation has been confirmed on the Linux Mint
validation system.

## Installer Development

Linux Mod Lab developed a private Debian-format installer
and launcher for Linux Mint.

The current archived version is 0.2.1.

The Python-based package builder was developed on Gentoo
Linux and implements:

- Installation media structure and edition checks.
- Debian package generation.
- Wine dependency declarations.
- A dedicated application-specific Wine prefix.
- Graphical installation guidance using Zenity.
- Per-session diagnostic logging.
- Concurrent launch protection.
- Virtual CD-ROM integration.
- Installation completeness verification.
- FaceMaker directory compatibility.
- Original configuration backup.
- Initial fullscreen configuration.
- Optional desktop shortcut creation.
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
- Working FaceMaker functionality.
- Working fullscreen operation.

These findings establish a working compatibility solution
on the tested systems, but do not guarantee compatibility
across every Linux distribution, Wine version, or hardware
configuration.

## Current Compatibility Status

| Area | Status |
| --- | --- |
| Installation | Confirmed working |
| Application launch | Confirmed working |
| Gameplay | Confirmed working on validation system |
| FaceMaker | Confirmed working on validation system |
| Fullscreen operation | Confirmed working on validation system |
| Virtual CD-ROM | Implemented in validated installer |
| Resource lookup behavior | Further investigation encouraged |
| Linux Mint installer | Functionally validated |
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

Hoyle Board Games 5 demonstrates the importance of
preserving the expected runtime environment of legacy
Windows applications.

Virtual installation media, targeted directory compatibility,
and careful configuration management provide a practical
approach to maintaining access to classic games under Linux.

The resulting private installer has been functionally
validated on Linux Mint.

Further investigation is encouraged to evaluate resource
lookup behavior, additional Wine versions, and broader
Linux distribution compatibility.

Successful and unsuccessful experiments remain equally
valuable to our ongoing research.
