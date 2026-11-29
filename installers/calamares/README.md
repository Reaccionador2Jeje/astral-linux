# ASTRAL graphical installer

ASTRAL uses **Calamares 3.3.5 from Ubuntu 24.04 Universe** for graphical disk installation. The live desktop provides an **Install ASTRAL Linux** launcher.

## Runtime integration

The launcher starts the native Penguins' Eggs installer flow:

```sh
eggs sysinstall calamares
```

Eggs prepares a fresh installer configuration from the running live medium, detects the actual SquashFS location and firmware mode, and then launches Calamares with that generated configuration. This avoids hard-coding a live-media mount path that can vary between ISO layouts.

ASTRAL supplies a branding overlay at:

```
/etc/penguins-eggs.d/branding/calamares/branding/
```

The overlay keeps `componentName: eggs`, as required by the Eggs-generated settings, while replacing the product strings, colors, and installation slideshow with ASTRAL identity. The build installs Calamares, PolicyKit, the overlay, and the desktop launcher after Eggs is installed.

## Safety and release status

Disk partitioning can erase data on the selected disk. Test only in a disposable virtual machine with a blank virtual disk, and inspect the partition summary before confirming.

The repository now checks the launcher scripts and branding overlay during the ISO workflow. However, the complete installation has **not yet been validated end-to-end**. It still needs an ISO build, BIOS and UEFI boot tests, and a complete install/reboot test in a disposable VM before release.
