# Arcade

## Requirements

Raspberry Pi 4.
32gb microSD card.
Zero delay USB encoder.

## Raspberry Pi OS

### Install Pi OS Lite

Use the raspberry Pi imager to install Raspberry Pi OS Lite onto the microSD card. 

### Update OS

Update installed packages to ensure everything is up to date before starting.

```
sudo apt update && sudo apt upgrade -y
```

### Enable auto login

Run the raspberry Pi configuration tool

```
sudo raspi-config
```

Enable `Auto Login` under `System Options`

## X11

Install X11

```
sudo apt install --no-install-recommends xserver-xorg xserver-xorg-legacy xinit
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

Look for a name like `sda1`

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

### Set mame to auto boot

1. Create mame-arcade.service

```
sudo nano /etc/systemd/system/mame-arcade.service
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

Change `console=tty1' to `console=tty3`

Add the following options to the end of the existing command line options

```
quiet loglevel=0 logo.nologo systemd.show_status=false udev.log_level=0 vt.global_cursor_default=0
```

Save and exit.


2. Edit config.txt

```
sudo nano /boot/firmware/config.txt
```

Add the following options:

```
[all]
dtoverlay=disable-wifi
dtoverlay=disable-bt
disable_splash=1
disable_poe_fan=1
force_eeprom_read=0
boot_delay=0
initial_turbo=30
```

