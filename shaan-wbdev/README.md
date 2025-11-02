## shaan-wbdev (ShaanOS Web Developer Edition bootstrap)

This package installs the ShaanOS first-boot service and the Web Developer Edition installer with helpers and configs.

What it does
- Installs OpenRC service `shaanos-firstboot`
- Installs `/usr/sbin/shaanos-webdev-installer`
- Drops helper scripts: `dev-info`, `dev-start`, `dev-stop`, `shaanos-skip-setup`
- Sets a DevEdition MOTD and Docker daemon defaults
- On install: enables `shaanos-firstboot` on default runlevel

Build (on Alpine build host)
```sh
sudo apk add alpine-sdk abuild
git clone <this-repo-or-copy> && cd shaan-wbdev
abuild-keygen -a -i  # one-time
abuild -r            # builds and places .apk in /home/<user>/packages/<arch>
```

Install
```sh
sudo apk add --allow-untrusted /path/to/shaan-wbdev-*.apk
```

First boot flow
1. System boots, `shaanos-firstboot` starts
2. Installer prompts on TTY1, installs tools and configs
3. Marks `/etc/shaanos/setup-completed`, disables first-boot, reboots

Uninstall
```sh
sudo apk del shaan-wbdev
```


