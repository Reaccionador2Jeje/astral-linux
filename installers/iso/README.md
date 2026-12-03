# ASTRAL Linux Classic — Ubuntu livecd-rootfs ISO

ASTRAL Classic targets **Ubuntu 24.04 LTS (Noble), amd64**. The ISO build uses Canonical's **livecd-rootfs** build configuration, which wraps Ubuntu's Live-Build customization and ISO assembly. It does not remaster the build host and does not use Penguins' Eggs.

## Build architecture

- **livecd-rootfs** provides Ubuntu's supported live-image build entrypoints: `auto/clean`, `auto/config` and `auto/build`.
- **live-build** and **debootstrap** construct the Ubuntu Noble live filesystem.
- **casper** supplies Ubuntu's live boot environment through the Ubuntu image configuration.
- **xorriso** inspects the generated ISO boot catalog.
- **Calamares** is included as the graphical installer framework with ASTRAL branding.

## Build locally

Use a clean Ubuntu 24.04 amd64 build machine with root access and at least 25 GB free disk space.

From the repository root:

```sh
sudo ASTRAL_OUT_DIR="$PWD/dist" bash installers/iso/build-iso.sh
```

The resulting files are:

- `dist/astral-classic-amd64.iso`
- `dist/astral-classic-amd64.iso.sha256`

## GitHub Actions

Open **Actions → ASTRAL ISO build → Run workflow**. The workflow uses the GitHub-hosted `ubuntu-24.04` runner, installs `livecd-rootfs`, builds the image, inspects the El Torito boot catalog, verifies SHA-256 and uploads the ISO as the `astral-classic-amd64-iso` artifact.

The workflow also runs when ISO, desktop, installer or build scripts change.

## Desktop and installer

The build adds ASTRAL's PIXEL desktop assets and Calamares branding/launcher to the Ubuntu live filesystem. The project contains eleven selectable desktop personalities: PIXEL, DOSERA, MOSAIC, FORGE, NOVA, HORIZON, AEROLITH, PRISM, LUMEN, TILESHIFT and METROVA. Their presence in the repository does not by itself prove that each session has been tested in a built ISO.

**Important:** successful ISO creation and boot-catalog inspection do not prove that every machine boots or that Calamares can complete an installation. BIOS and UEFI boot, Wi-Fi, graphics, audio, desktop sessions and a full install/reboot cycle must be tested before a stable release is published.

## ThinkPad Edge E430 target

The reference machine is an Intel Core i5-2520M with 4 GB RAM and a 500 GB disk. Start with the PIXEL session. Test the ISO in a disposable virtual machine first, then boot from USB and use the live environment before installing. Back up important files before any disk installation.
