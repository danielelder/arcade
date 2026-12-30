# Performance

## Optimise systemd services

**systemd-analyze time**

```
Startup finished in 2.308s (kernal) + 15.448s (userspace) = 17.756s
```
**systemd-analyze blame**

```
5.984s NetworkManager-wait-online.service
2.521s NetworkManager.service
1.715s cloud-init-main.service
 601ms rpi-eeprom-update.service
...
```
Disable these with:

**sudo systemctl disable --now <name.service>**

```
 598ms e2scrub_reap.service
```
Mask this with:

**sudo systemctl mask e2scrub_reap.service**
**sudo systemctl disable --now e2scrub_all.timer**

```
1.375s rpi-resize-swap-file.service
```

Disable it by creating a noswap.conf file:

sudo mkdir -p /etc/rpi/swap.conf.d
sudo nano /etc/rpi/swap.conf.d/noswap.conf

```
[Main]
Mechanism=none
```

## Optimise config.txt

```
sudo nano /boot/firmware/config.txt
```

Add the following options:

```
[all]
dtoverlay=disable-wifi
dtoverlay=disable-bt
disable_poe_fan=1
force_eeprom_read=0
boot_delay=0
initial_turbo=30
```
