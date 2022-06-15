# Manjaro Setup Notes

Things to do after installing Manjaro GNOME, from December 2022. Installing it is covered in the [virtual machine guide](manjaro-virtual-machine-guide.pdf), and the settings files are in [`desktop-configs`](desktop-configs/readme.md).

## After install

### 1. Enable trim

```bash
sudo systemctl start fstrim.timer
sudo systemctl enable fstrim.timer
sudo systemctl status fstrim.timer
```

### 2. Set the fastest mirror

```bash
sudo pacman-mirrors --fasttrack
```

### 3. Enable id card service

```bash
sudo systemctl enable pcscd
sudo systemctl start pcscd
```

### 4. Reduce swappiness

```bash
echo "vm.swappiness=10" | sudo tee /etc/sysctl.d/100-manjaro.conf
cat /proc/sys/vm/swappiness
```

### 5. Install Microsoft ttf

Install the `ttf-ms-fonts` package.

### 6. Extend spell checking

```bash
sudo pacman-db-upgrade && sync
sudo pacman -S aspell-en libmythes mythes-en languagetool
```

### 7. Install Firewall

```bash
sudo pacman -S ufw gufw
sudo systemctl enable ufw
```

### 8. Install adwaita steam skin

```bash
sudo pacman -Syu
sudo pacman -S steam
git clone https://github.com/tkashkin/Adwaita-for-Steam
cd Adwaita-for-Steam
./install.py
```

### 9. Install and configure a better shell

```bash
sudo pacman -S fish
git clone https://github.com/oh-my-fish/oh-my-fish
cd oh-my-fish
bin/install --offline
omf install bobthefish
omf install batman
omf install agnoster
```

### 10. Get obs working on wayland

```bash
sudo pacman -S obs-studio xdg-desktop-portal-wlr wlroots
```

### 11. Get EAC working with steam

```bash
wget https://github.com/Frogging-Family/glibc-eac/releases/download/release_1/glibc-2.36-4-x86_64.pkg.tar.zst https://github.com/Frogging-Family/glibc-eac/releases/download/release_1/lib32-glibc-2.36-4-x86_64
sudo pacman -U glibc-2.36-4-x86_64.pkg.tar.zst lib32-glibc-2.36-4-x86_64.pkg.tar.zst
```

### 12. Clean system

```bash
sudo pacman -S bleachbit
```

### 13. Setup Virt Manager

```bash
sudo pacman -S bridge-utils dnsmasq ebtables uml_utilities net-tools

sudo virsh net-autostart default
sudo virsh net-info default
sudo virsh net-start default
sudo virsh net-dhcp-leases default
sudo systemctl restart libvirtd.service
sudo systemctl enable --now libvirtd
sudo systemctl enable virtlogd.socket
sudo dnsmasq

sudo virsh net-list --all
lsmod | grep kvm
zgrep CONFIG_KVM /proc/config.gz
```

### 14. Connect to Cisco Switch

```bash
sudo screen /dev/ttyUSB0
```

Step 11 replaces the system C library with an old version from 2022. Do not run it on a current system.

## Remove packages that are not needed

```bash
sudo pacman -R gnome-font-viewer gtkhash gtkhash-nautilus yelp gnome-user-docs caffeine
```

## Set the default file manager

```bash
xdg-mime default org.gnome.Nautilus.desktop inode/directory
```

## Sync OneDrive

```bash
onedrive
onedrive --synchronize --verbose --dry-run
onedrive --synchronize
```

Guide: [How to keep OneDrive in sync with Linux](https://www.linuxuprising.com/2020/02/how-to-keep-onedrive-in-sync-with.html)

## Links

- [awesome-bash](https://github.com/awesome-lists/awesome-bash): list of Bash tools and guides
