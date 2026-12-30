# Arcade

## Requirements

* Raspberry Pi 4.
* 16gb microSD card.
* Zero delay USB encoder.
* Arcade Joysticks and buttons.

## Raspberry Pi OS

### Install Pi OS Lite

Use the raspberry Pi imager to install Raspberry Pi OS Lite onto the microSD card. 

### Update OS

Update installed packages to ensure everything is up to date before starting.

```
sudo apt update && sudo apt upgrade -y
```

## X11

Install X11

```
sudo apt install --no-install-recommends xserver-xorg xserver-xorg-legacy xinit -y
```

## MAME

### Install Mame

Install Mame
```
sudo apt install mame -y
```

### Generate configuration files

```
mkdir .mame
cd .mame
mame -cc
```

### Add roms

#### Create folder

```
mkdir ~/mame/roms
```

#### Create mount point

```
sudo  mkdir /media/usb
```

#### Mount the USB drive

Get the name of the USB drive

```
lsblk
```

Mount USB drive (e.g. sda1)

```
sudo mount /dev/sda1 /media/usb
```

#### Add roms

```
cp /media/usb/<roms> ~/mame/roms/
```

### Configure controls

```
mame [rom name]
```

Press `Tab` to access the menu.

Configure the controls to match the original arcade machine

Press 'Escape' to exit the game and save the settings.

### Set mame to auto boot

1. Copy [mame-arcade.service](https://github.com/danielelder/arcade/blob/main/mame-arcade.service) to systemd directory

```
sudo cp /media/usb/mame-arcade.service /etc/systemd/system/mame-arcade.service
```

2. Keep systemd background session alive

```
sudo loginctl enable-linger user
```

3. Setup permissions

```
sudo usermod -aG video,render,input,audio $USER
```

4. Mask tty1 service
```
sudo systemctl mask getty@tty1.service
```

5. Enable it

```
sudo systemctl enable mame-arcade.service
```

### Configure silent boot

Turn off all message text and cursor on startup

1. Edit cmdline.txt

```
sudo nano /boot/firmware/cmdline.txt
```

Change `console=tty1` to `console=tty3`

Add the following options to the end of the existing command line options

```
quiet loglevel=0 vt.global_cursor_default=0
```

Save and exit.


2. Edit config.txt

```
sudo nano /boot/firmware/config.txt
```

Add the following options:

```
[all]
disable_splash=1
```

Reboot
