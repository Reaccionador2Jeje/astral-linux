# ASTRAL installers

These scripts install all eleven selectable ASTRAL desktop personalities on an existing Ubuntu amd64 installation. The separate experimental Live ISO pipeline is under `installers/iso/` and uses Penguins' Eggs on a dedicated disposable Ubuntu 24.04 amd64 VM.

## Quick start

From a clone of this repository:

```sh
sudo sh installers/astral-installer.sh
```

Choose Classic or Modern interactively. Or select a profile directly:

```sh
sudo sh installers/install-classic.sh
sudo sh installers/install-modern.sh
```

All eleven personalities are selectable from the display manager. They currently share the lightweight Openbox foundation and application set, while using individual panel palettes, wallpapers, and startup sound cues. Advanced personality-specific workflows are still in development.

## Requirements and behavior

- Ubuntu amd64 with working APT repositories.
- Administrator privileges.
- Internet connection to install Ubuntu packages.
- Classic is intended for lower-resource compatible PCs; Modern is intended for newer PCs.
- RAM recommendations are advisory only; the installer warns rather than blocking.
- The installer delegates base desktop setup to `scripts/install-pixel.sh`, which then runs `scripts/install-astral-desktops.sh` to register all sessions.
- It does not format disks, edit partitions, install a bootloader, or overwrite the existing operating system.

The experimental Legacy target for 32-bit 486/Pentium hardware is not supported by this installer.

## Experimental Live ISO pipeline

The repository now includes `installers/iso/build-iso.sh` and `.github/workflows/iso-build.yml`. The workflow runs only on a dedicated self-hosted runner labelled `astral-eggs-vm`; it must be a disposable Ubuntu 24.04 amd64 VM with a normal non-OverlayFS root filesystem. See [the ISO build guide](iso/README.md) for provisioning, safety requirements, build steps, and validation gates.

The live image includes Calamares and an ASTRAL-branded launcher that invokes `eggs sysinstall calamares`; Eggs generates live-media-specific settings at runtime. The pipeline is configured, not yet certified. A successful build and checksum do not prove BIOS/UEFI boot or a working disk-install flow. Do not publish an ISO as stable until the documented Limbo/QEMU and installation tests pass.
