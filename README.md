# Dunes Linux — ISO

A desktop Linux built on **Ubuntu 26.04 LTS** and **GNOME 50**, with its own look, Dock, menu bar,
Finder and System Preferences.

## Download

Get the three files from the latest **[Release](https://github.com/sincerelymoist/dunes-iso/releases/latest)**:

| File | Size |
| --- | --- |
| `dunes-linux-26.04-build13-amd64.iso.part0` | 1.9 GB |
| `dunes-linux-26.04-build13-amd64.iso.part1` | 1.9 GB |
| `dunes-linux-26.04-build13-amd64.iso.part2` | 207 MB |

GitHub only takes files up to 2 GB, so the 4.2 GB ISO comes in three parts. Put them in one folder
and join them:

- **Linux / macOS:** `sh join.sh` (from this repo), or just
  `cat dunes-linux-26.04-build13-amd64.iso.part* > dunes-linux-26.04-build13-amd64.iso`
- **Windows:** put `join.bat` and `join.ps1` (from this repo) next to the parts and double-click `join.bat`

Both scripts check the finished ISO. Its SHA-256 is:

```
cb3eebe488d75fe6afa7c368272ec4046269a058acdbae61dba6499441ddaa0a
```

Then write it to a USB stick (8 GB or larger) with [balenaEtcher](https://etcher.balena.io/),
[Rufus](https://rufus.ie/) or [Ventoy](https://www.ventoy.net/), and boot from it. You can try
Dunes from the stick before installing.

## This ISO may be out of date — that's fine

ISOs are only rebuilt now and then, so the one here may be a few updates behind the latest Dunes.
**You don't need a newer ISO to get the newest Dunes.** Dunes has a built-in updater:

1. Install Dunes from this ISO.
2. Open **System Preferences › Software Update**. It shows what's new in each waiting update, then
   **Update Now** brings you fully up to date. Dunes updates, Ubuntu's updates and your Flatpak
   apps all come through there.
3. Log out and back in when it's done.

After that, updates arrive the same way: Software Update checks every day and can install them for you.

| | |
| --- | --- |
| This ISO | Build 13, includes updates up to **update 35** |
| Requirements | 64-bit PC (x86-64), 4 GB RAM (8 GB recommended), 30 GB disk, UEFI or legacy BIOS |
| NVIDIA | Driver 620 included |

About This Computer shows the build you installed from and the update you're on.
