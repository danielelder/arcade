# Arcade

## Install Raspberry Pi OS Lite

Update installed packages

```
sudo apt update && sudo apt upgrade -y
```

## MAME

### Install Mame

Install Mame
```
sudo apt install -y mame
```

### Generate configuration files

```
mame -cc
```

You should have the following files installed in the root of your home folder:

* mame-ini
* ui.ini
* plugin-ini

### Add roms

Add roms to `~/mame/roms/`

### Configure controls

```
mame [rom name]
```

