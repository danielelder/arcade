# Performance

## Optimise systemd services

Run: **systemd-analyze time**

```
Startup finished in 2.308s (kernal) + 15.448s (userspace) = 17.756s
```

Run: **systemd-analyze blame**

```
5.984s NetworkManager-wait-online.service
2.521s NetworkManager.service
1.715s cloud-init-main.service
 601ms rpi-eeprom-update.service
...
```
Disable these with: **sudo systemctl disable --now <name.service>**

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
initial_turbo=30
```
