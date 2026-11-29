# ASTRAL Linux

**A classic-computing Linux distribution by AtDev, based on Ubuntu.**

ASTRAL targets beige tower PCs from the late 1990s/early 2000s and modern computers. Its goal is a classic, lightweight interface with practical Linux software on hardware supported by the selected Ubuntu base.

## Eleven original desktop personalities

- **DOSERA** — compact, group-based application desktop.
- **PIXEL** — classic taskbar and desktop workflow; first implemented session.
- **MOSAIC** — panel-oriented workspace and visual file navigation.
- **FORGE** — restrained, productivity-focused desktop.
- **NOVA** — colorful multimedia-era desktop.
- **HORIZON** — friendly blue/green desktop.
- **AEROLITH** — layered surfaces and translucent visual language.
- **PRISM** — luminous, glass-inspired surfaces.
- **LUMEN** — polished taskbar and refined workflow.
- **TILESHIFT** — touch-first, full-screen tile workspace.
- **METROVA** — hybrid tile launcher and conventional desktop.

All names, sound cues, themes, and artwork are original ASTRAL designs.

## Editions and installers

- **Classic** — intended for lower-resource compatible Ubuntu amd64 PCs.
- **Modern** — intended for newer Ubuntu amd64 PCs.
- **Legacy** — experimental research for 486, early Pentium, non-PAE and other unsupported hardware; not currently installable.

The repository includes command-line installers for an existing Ubuntu amd64 installation and an experimental Live ISO pipeline using Penguins' Eggs on a dedicated disposable Ubuntu 24.04 amd64 VM. The ISO workflow is configured, but the image still requires a successful build and boot/install testing before it can be considered usable.

```sh
sudo sh installers/astral-installer.sh
sudo sh installers/install-classic.sh
sudo sh installers/install-modern.sh
```

All eleven personalities now install as selectable Openbox sessions with distinct panel palettes, generated wallpapers, and startup/shutdown sound profiles. Their deeper workflow-specific launchers and layouts are still being expanded.

## Hardware goals

Classic PC targets include legacy BIOS/MBR, VGA-compatible graphics, IDE/PATA storage, optical drives, PS/2 input, and common PCI hardware. Modern targets include UEFI and contemporary x86-64 hardware. Compatibility is not guaranteed until tested.

## Project status

Early development. The Classic/Modern system installers are available for existing Ubuntu amd64 installations and provide all eleven selectable desktop personalities. The ISO build now includes Calamares 3.3.5, PolicyKit, ASTRAL branding, and a live installer launcher backed by Penguins' Eggs runtime configuration; end-to-end disk installation still needs VM validation. The ISO pipeline is defined in `.github/workflows/iso-build.yml` and requires a dedicated self-hosted runner labelled `astral-eggs-vm`; no ISO should be advertised until a build artifact passes boot and installation tests. Legacy 32-bit support is separate research.

See [installers](installers/README.md), [desktop personalities](desktop/README.md), [hardware compatibility](docs/hardware-compatibility.md), and [building](docs/building.md).


## Official download portal

ASTRAL's public download center lists all three planned editions and all eleven desktop personalities, and checks the public GitHub Releases catalog for published ISO assets:

- Portal: https://astral-linux.cristopheriguaran-7.workers.dev/
- Source page: [site/index.html](site/index.html)
- Releases: https://github.com/Reaccionador2Jeje/astral-linux/releases

The portal deliberately marks unreleased images as in preparation. A style appearing in the catalog does not mean its desktop session or ISO is already built and tested. The first experimental ISO target is Classic/PIXEL for amd64.
