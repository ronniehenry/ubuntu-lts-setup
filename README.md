# ubuntu-lts-setup

A modular post-install script for Ubuntu desktop (GNOME). It updates the system, turns on the firewall, installs codecs, fonts, Flatpak and a few apps, and sets up zsh.

## Requirements

- Ubuntu with the GNOME desktop
- A normal user account with `sudo` access (the script refuses to run as root)
- An internet connection

On a non-Ubuntu system the script prints a warning and **continues anyway**.

## Quick start

```bash
unzip ubuntu-lts-setup.zip
cd ubuntu-lts-setup
chmod +x setup.sh
./setup.sh
```

Read the scripts before running them. They change system settings and install software.

## Usage

| Command | Effect |
| --- | --- |
| `./setup.sh` | Asks before each step (Enter means yes) |
| `./setup.sh --yes` or `-y` | Runs every step without the script's own prompts |
| `./setup.sh --only 04` | Runs only the matching module |
| `./setup.sh --only 03 --only 05` | Runs several modules, in their normal order |
| `./setup.sh --help` | Shows usage |

`--only` takes the two-digit prefix (`04`, not `4`) or the full filename. It still asks for confirmation unless you add `--yes`.

`--yes` is not fully unattended: `sudo`, `ufw`, package configuration or Flatpak may still prompt you.

## Modules

| Module | What it does |
| --- | --- |
| `00-system-update.sh` | Enables `universe` and `multiverse`, then runs `apt-get update`, `upgrade` and `autoremove` |
| `01-system-extras.sh` | Enables UFW and both repositories, installs `ubuntu-restricted-extras` and `libdvd-pkg`, accepts the Microsoft fonts EULA for you |
| `02-fonts.sh` | Enables both repositories, installs Inter, sets it as the GNOME interface, document and title bar font, and configures font rendering |
| `03-flatpak.sh` | Installs Flatpak and the GNOME Software plugin, adds Flathub |
| `04-tools.sh` | Installs build tools, `git`, `curl`, `wget`, `gpg`, GNOME Tweaks, Extension Manager and Software Properties |
| `05-apps.sh` | Installs VLC, Transmission and Embellish (Flatpak) |
| `06-zsh.sh` | Installs zsh and oh-my-zsh, sets the `bira` theme, makes zsh your default shell |

`05` needs Flatpak and Flathub, so run `03` first.

## Before you run it

- **Firewall:** UFW is enabled. With the default policy, incoming connections are blocked. If you connect over SSH, run `sudo ufw allow OpenSSH` first.
- **Font config:** `02` overwrites `~/.config/fontconfig/fonts.conf` without a backup, unless the file already contains this script's marker.
- **Subpixel order:** font rendering assumes an RGB panel. Change `rgba` in `02-fonts.sh` if text shows color fringes.
- **Remote code:** `06` downloads the oh-my-zsh installer from its `master` branch and runs it.
- **Repositories:** `00`, `01` and `02` enable `universe` and `multiverse`, so `01` and `02` also work on their own with `--only`.

## Error handling

A failed command does not stop the run, and the final `Done` message does not mean every step succeeded. Check the output for errors.

Modules skip much of what is already in place, so re-running is generally safe. System upgrades and `libdvd-pkg` reconfiguration run every time.

## Layout

```
ubuntu-lts-setup/
├── setup.sh        # main runner
├── lib/
│   └── common.sh   # logging, install and settings helpers
└── modules/        # numbered steps, 00 to 06
```

After logging out and back in, the font and shell changes take full effect.

## License

MIT License

---

![ShellCheck](https://img.shields.io/badge/ShellCheck-Passing-brightgreen)
![Ubuntu](https://img.shields.io/badge/Ubuntu-26.04_LTS-orange)
![License](https://img.shields.io/badge/License-MIT-blue)
