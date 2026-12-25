---
title: "Hoyle Word Games 3: Wine Compatibility Investigation"
description: "Investigating legacy game installation, reusable Wine compatibility techniques, virtual CD-ROM integration, and desktop compatibility on Linux."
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

Hoyle Word Games 3 is part of Linux Mod Lab's legacy gaming
compatibility research initiative.

This investigation builds upon techniques developed during
our earlier Hoyle Board Games 5 research, with an emphasis
on reusable installation and runtime compatibility solutions.

Our objective is to preserve access to classic Windows
games while making their installation and operation
accessible to ordinary Linux users.

## Initial Investigation

The original investigation was conducted on December 19, 2026,
on Gentoo Linux.

Three timestamped experimental sessions were preserved.

| Experiment | Recorded exit code |
| --- | --- |
| Initial setup | Not recorded |
| Original Sierra installation | 72 |
| Initial application launch | 0 |

As observed during our Board Games 5 investigation, the
original Sierra installer returned exit code 72.

A subsequent application launch returned exit code zero.

These results reinforce the importance of evaluating
installation completeness and actual application behavior
rather than relying exclusively on process exit codes.

The available session records do not establish the exact
kernel and Wine versions used during this investigation.

## Installation Media Verification

The package builder checks the expected installation media
structure, required resource files, and game edition.

It also verifies the SHA-256 checksum of the original
Setup.exe executable against the following expected value:

`a6d2f8b9173fd43f03aabff0b8cc3fadbd0b15224bcbe5f562a32158a297b502`

This provides an additional source validation check before
the private installation package is generated.

The executable checksum does not independently verify
every file on the original installation media.

## Virtual CD-ROM Integration

Word Games 3 incorporates the virtual CD-ROM approach
developed during our Board Games 5 investigation.

The original disc directory structure is preserved and
made available to the application through its dedicated
Wine environment.

The launcher implements:

- Preference for Wine drive R when available.
- Alternative drive-letter selection.
- Protection against overwriting existing drive mappings.
- Persistent storage of the selected drive letter.
- Registration of the virtual drive as a CD-ROM.
- Continued access to original disc resources.

Unlike our Board Games 5 launcher, the Word Games 3
launcher invokes the original Sierra installer through
its mapped Windows drive path.

This preserves the expected Windows installation-media
context during setup.

## Installation Completeness

The launcher verifies the presence of required game
executables, profile files, and FaceMaker configuration
files following installation.

This approach avoids treating a nonzero installer exit
code as conclusive evidence of installation failure.

Incomplete installations can be retried without
automatically removing existing user data.

## FaceMaker Compatibility

Word Games 3 incorporates the FaceMaker directory
compatibility technique developed during our Board
Games 5 investigation.

The launcher connects the expected directory:

    C:\Program Files\WON\FaceMaker

To the installed component under:

    C:\Program Files (x86)\WON\FaceMaker

A symbolic link provides access through the expected
directory without duplicating the installed component.

Existing conflicting paths are preserved rather than
overwritten.

Additional functional testing remains encouraged.

## Display and Desktop Integration

Preliminary Linux Mint testing identified desktop
integration issues associated with application exit.

Observed behavior included:

- Displacement of desktop icons.
- Incorrect cursor appearance following gameplay.
- Potential display mode restoration problems.

The precise cause of these observations has not yet
been established.

Unlike the Board Games 5 installer, the current Word
Games 3 launcher does not automatically force an initial
fullscreen configuration.

Users are informed that Alt+Enter can toggle fullscreen
operation within the game.

Additional testing is needed to evaluate fullscreen
transitions, display restoration, cursor behavior,
and desktop integration.

## Installer Development

Linux Mod Lab developed a private Debian-format installer
and launcher for Linux Mint.

The current archived version is 0.1.0.

The Python-based package builder implements:

- Installation media structure and edition checks.
- SHA-256 verification of the original setup executable.
- Debian package generation.
- Wine dependency declarations.
- A dedicated application-specific Wine prefix.
- Graphical installation guidance using Zenity.
- Per-session diagnostic logging.
- Concurrent launch protection.
- Virtual CD-ROM integration.
- Installation completeness verification.
- FaceMaker directory compatibility.
- Optional desktop shortcut creation.
- Protection against overwriting existing shortcuts.
- Wine volume diagnostic logging.
- SHA-256 verification of generated packages.

The current installer and its corresponding Python builder
passed archive checksum verification on December 25, 2026.

## Cross-Distribution Validation

The original investigation was conducted on Gentoo Linux.

The resulting private installer was subsequently deployed
to a separate Linux Mint computer.

Preliminary functional testing has demonstrated successful
installation, application launch, and gameplay.

Additional end-user testing remains ongoing.

Complete feature compatibility, long-term runtime
stability, and consistent desktop restoration have not
yet been established.

## Reusable Compatibility Techniques

Our Board Games 5 and Word Games 3 investigations
demonstrate several common compatibility requirements.

| Technique | Board Games 5 | Word Games 3 |
| --- | --- | --- |
| Dedicated Wine prefix | Implemented | Implemented |
| Virtual CD-ROM | Implemented | Implemented |
| Installation completeness checks | Implemented | Implemented |
| FaceMaker path compatibility | Implemented | Implemented |
| Concurrent launch protection | Implemented | Implemented |
| Diagnostic logging | Implemented | Implemented |
| Desktop shortcut integration | Implemented | Implemented |

These shared techniques may provide a foundation for
future reusable legacy game installation tools.

Further development will focus on portability,
maintainability, and reproducible installation procedures.

## Current Compatibility Status

| Area | Status |
| --- | --- |
| Installation | Confirmed working |
| Application launch | Confirmed working |
| Gameplay | Preliminary validation successful |
| FaceMaker | Compatibility mechanism implemented |
| Virtual CD-ROM | Implemented |
| Fullscreen transitions | Additional testing needed |
| Desktop restoration | Investigation remains open |
| Cursor behavior | Investigation remains open |
| Linux Mint installer | Preliminary functional validation |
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

Hoyle Word Games 3 demonstrates the potential for reusing
compatibility techniques across related legacy applications.

The current installation solution has demonstrated
preliminary functional success on Linux Mint.

Further testing will evaluate desktop integration,
feature compatibility, runtime stability, and operation
across additional Linux distributions.

Successful and unsuccessful experiments remain equally
valuable to our ongoing research.
