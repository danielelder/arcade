# Arcade

## Requirements

32gb microSD card.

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


Run
```
sudo loginctl enable-linger user
```

### Set mame to auto boot

Create mame-arcade.service

```
sudo nano /etc/systemd/system/mame-arcade.service
```

Setup permissions

```
sudo usermod -aG video,render,input,audio $USER
```

Mask tty1 service
```
sudo systemctl mask getty@tty1.service
```

Enable it

```
sudo systemctl enable mame-arcade.service
```

### Configure silent boot

Once everything is setup and running turn off all message text on srtartup

Edit cmdline.txt

```
sudo nano /boot/firmware/cmdline.txt
```

1. Change `console=tty1' to `console=tty3`

2. Add the following options to the end of the existing command line options

```
quiet loglevel=0 logo.nologo systemd.show_status=false udev.log_level=0
```
Save and exit.


```
sudo nano /boot/firmware/config.txt
```

```
[all]
disable_splash=1
boot_delay=0
initial_turbo=30
disable_poe_fan=1
```

