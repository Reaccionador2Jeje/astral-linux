# Building and installing ASTRAL Linux

ASTRAL has two deliverables: installers that configure an existing Ubuntu installation, and an experimental bootable Live ISO pipeline. The ISO pipeline uses Penguins' Eggs on a dedicated disposable Ubuntu 24.04 amd64 VM; it is configured but still needs a successful build and boot/install validation.

## Development requirements

- Ubuntu or Debian development host.
- Git, make, Python 3, and a POSIX shell.
- Ubuntu amd64 target with working APT repositories and internet access.

## Validate the repository

```sh
make check
```

This validates project files, PIXEL XML, shell scripts, installer entry points, and generated sound WAV files.

## Install ASTRAL Classic or Modern

Clone the repository, enter its directory, and run:

```sh
sudo sh installers/astral-installer.sh
```

Choose Classic or Modern when prompted. Or select a profile directly:

```sh
sudo sh installers/install-classic.sh
sudo sh installers/install-modern.sh
```

The installer currently supports Ubuntu amd64 and the PIXEL desktop session. It installs desktop dependencies and all eleven original ASTRAL sound themes. Classic and Modern are installation profiles with different hardware targets; RAM thresholds are advisory, not hard blocks.

The installer does not format disks, change partitions, replace Ubuntu, or install a bootloader. Review the scripts before running them on an important computer. See [installer details](../installers/README.md).

## Direct PIXEL installation

```sh
sudo sh ./scripts/install-pixel.sh
```

## Sound preview

```sh
scripts/play-style-sound.sh PIXEL startup
scripts/play-style-sound.sh PIXEL shutdown
scripts/play-style-sound.sh NOVA message-new-instant
```

All eleven sound profiles are generated locally. See [sound themes](../desktop/sounds/README.md).

## Experimental bootable ISO pipeline

The first target is Ubuntu 24.04 Noble amd64. The repository provides:

- `installers/iso/build-iso.sh` — prepares the ASTRAL Classic/PIXEL system and runs `eggs remaster`.
- `installers/iso/config/package-lists/astral.list.chroot` — live-system package set.
- `.github/workflows/iso-build.yml` — manual workflow restricted to a dedicated self-hosted runner labelled `astral-eggs-vm`.

The builder must be a disposable Ubuntu 24.04 amd64 VM with a non-OverlayFS root, the `/etc/astral-ephemeral-builder` marker, and sufficient resources. Never run this remaster process on a personal workstation or a container. Read [the ISO build guide](../installers/iso/README.md) before provisioning the runner.

The pipeline is not certified until the artifact passes ISO/El Torito and checksum validation, BIOS boot in Limbo/QEMU, separate UEFI boot testing, a live PIXEL login, and a complete install to a disposable virtual disk followed by a successful reboot. Do not describe an untested artifact as a stable installer.
