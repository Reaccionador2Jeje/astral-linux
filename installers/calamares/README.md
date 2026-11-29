# ASTRAL graphical installer

ASTRAL uses **Calamares 3.3.5 from Ubuntu 24.04 Universe** for its graphical disk installer. The live desktop exposes an **Install ASTRAL Linux** launcher.

## How the live installer starts

The launcher calls:

```sh
eggs sysinstall calamares
```

This is intentional: Penguins' Eggs prepares its installer environment from the actual live medium before starting Calamares. It discovers the live SquashFS location and generates the matching module configuration, instead of relying on a hard-coded ISO mount path. ASTRAL installs its own branding into `/usr/share/calamares/branding/astral`.

The ISO build installs Calamares, PolicyKit, the branding, and the launcher after Penguins' Eggs is installed. The runtime setup is delegated to Eggs so the installer uses the correct live-media paths and boot mode.

## Safety and release status

Partitioning can erase data on the selected disk. Test only in a disposable virtual machine with a blank virtual disk. Read the partition summary carefully before confirming installation.

The repository checks the launch scripts and branding assets, but the full installation has **not yet been validated end-to-end**. It still requires an ISO build, BIOS and UEFI boot tests, and a complete install/reboot test in a disposable VM before release.
