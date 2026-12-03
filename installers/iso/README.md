# ASTRAL Linux Classic — Ubuntu Live-Build ISO

ASTRAL Classic targets **Ubuntu 24.04 LTS (Noble), amd64**. The ISO is assembled with Ubuntu's packaged **live-build** framework and **casper** live initramfs. It does not remaster the builder host and does not use Penguins' Eggs.

## Build architecture

- **live-build** configures the root filesystem, package installation, SquashFS and bootable ISO.
- **debootstrap** creates the clean Ubuntu Noble chroot used by live-build.
- **casper** provides Ubuntu's live boot environment.
- **xorriso** inspects and validates the generated ISO boot catalog.
- **Calamares 3.3.5** is included as the graphical installer framework.

This is a reproducible package-based build. It does not copy the runner's installed operating system into the ISO.

## Build locally

Use a clean Ubuntu 24.04 amd64 build machine with root access and at least 15 GB free disk space. Four GB RAM is the intended lower-memory test target; build time and peak memory depend on package mirrors and compression.

From the repository root:

```sh
sudo ASTRAL_OUT_DIR="$PWD/dist" bash installers/iso/build-iso.sh
```

The resulting files are:

- `dist/astral-classic-amd64.iso`
- `dist/astral-classic-amd64.iso.sha256`

## GitHub Actions

Open **Actions → ASTRAL ISO build → Run workflow**. The workflow uses the GitHub-hosted `ubuntu-24.04` runner; no self-hosted VM label or special 8 GB machine is required. It installs the Live-Build toolchain, builds the image, inspects the El Torito catalog, verifies SHA-256 and uploads the ISO as the `astral-classic-amd64-iso` artifact.

The workflow also runs when ISO, desktop, installer or build scripts change.

## Desktop and installer

The build installs the ASTRAL desktop assets and all eleven selectable Openbox sessions: PIXEL, DOSERA, MOSAIC, FORGE, NOVA, HORIZON, AEROLITH, PRISM, LUMEN, TILESHIFT and METROVA. Calamares is included with ASTRAL branding and a desktop launcher.

**Important:** successful ISO creation and boot-catalog inspection do not prove that every machine boots or that Calamares can complete an installation. BIOS and UEFI boot, Wi-Fi, graphics, audio, all desktop sessions and a full install/reboot cycle must be tested before a stable release is published.

## ThinkPad Edge E430 target

The reference machine is an Intel Core i5-2520M with 4 GB RAM and a 500 GB disk. Start with the PIXEL session. Test the ISO in a disposable virtual machine first, then boot from USB and use the live environment before installing. Back up important files before any disk installation.
