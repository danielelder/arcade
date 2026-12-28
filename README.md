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

Get the name of the USB drive

```
lsblk
```

Look for a name like `sda - sda1`

#### Create mount point
```
sudo  mkdir /media/usb
```
#### Mount the USB drive

```
sudo mount /dev/sda1 /media/usb
```

#### Add roms

```
cp /media/usb/<roms> ~/mame/roms/
```

#### Remove the USB drive

```
sudo umount /media/usb 
```

### Configure controls

```
mame [rom name]
```

Press `Tab` to access the menu.

Configure the controls to match the original arcade machine

Press 'Escape' to exit the game and save the settings.
