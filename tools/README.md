# Linux Mod Lab System Information Utility

**Version:** 0.2.1 — Early Preview

## Purpose

A lightweight utility designed to help Linux gamers collect
hardware and software information for compatibility research.

No programming experience is required.

## Information Collected

- Linux distribution and kernel version
- CPU, motherboard, BIOS and memory
- Graphics hardware and kernel drivers
- OpenGL, Vulkan and graphics driver versions
- Desktop environment and session type
- Display resolution, refresh rate and X11 DPI
- Audio subsystem and software versions
- Steam installations and libraries
- Installed Proton and custom compatibility tools

## Usage

Download lml-system-info.sh from this directory.

Open a terminal in the directory containing the downloaded
script and run:

    bash lml-system-info.sh

To save the report to a new file without overwriting an
existing report:

    (set -o noclobber; bash lml-system-info.sh > system-info.txt)

## Privacy and Safety

- No root privileges required.
- No packages are installed.
- No system configuration is modified.
- Reports are not automatically uploaded.
- Review all collected information before sharing.

## Compatibility

Version 0.2.1 has been tested on Gentoo Linux.

Missing optional diagnostic utilities are handled gracefully.
Timeout protection is provided for selected diagnostic queries.

Other distributions, Flatpak Steam and multiple Steam library
configurations await further validation.

Native Wayland display detection is not currently implemented.

Installed Proton versions do not establish which version
a particular game is configured to use.

## Volunteer Participation

Using this utility is entirely optional. Volunteers may
provide their system information manually.

There are no deadlines, required hours or minimum
participation commitments.

Have fun, experiment, learn and share your findings.

https://linuxmodlab.com
