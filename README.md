# Anime GRUB Theme 🎌🔥

A clean, anime-styled GRUB2 theme for Linux users who want their bootloader to look as cool as their desktop.

---
## 📌 Prerequisites

Before installing this theme, make sure your system meets the following requirements:

- GRUB2 is installed
- GRUB is your **active bootloader**
- UEFI or Legacy BIOS supported
- A working GRUB menu (system must boot normally)

Check GRUB installation:
```bash
grub-install --version
```
if not installed then , install grub 

``` bash 
sudo grub-install --target=x86_64-efi \
  --efi-directory=/boot/efi \
  --bootloader-id=GRUB
```

---
## 🧭 Set GRUB as the Default Bootloader

Find bootloader 
```bash 
sudo efibootmgr | grep Grub
 # Grub is my bootloader name that we set during installation : --bootloader-id=GRUB 
```

Output : 
```
# your  grub bootloader 
Boot0004* GRUB	HD(1,GPT,d31bd14f-9ada-421b-9358-b4cacd99c777,0x800,0x219800)/File(\EFI\Grub\shimx64.efi)
```
Make GRUB first in boot order 

```bash 
sudo efibootmgr -o 0004 # Set grub bootloder as default 
# note :- 0004  is bootloader-id for my bootloder your could be different
```

---
## ⚙️ Configure GRUB to Allow Themes

Edit GRUB defaults:
```bash 
sudo nano /etc/default/grub

```
Ensure these values are set:
```bash 
GRUB_TIMEOUT_STYLE=menu
GRUB_TIMEOUT=5
GRUB_GFXMODE=auto
GRUB_GFXPAYLOAD_LINUX=keep
```
 Save and update GRUB:
```bash 
sudo update-grub
```

---
## 🚀 Installation

 Clone the repository

```bash 
https://github.com/Govindakandel/Grub-theme.git
cd Grub-theme
```

Install the theme

```bash 
chmod +x install.sh
sudo ./install.sh
```

---
## 🔁 Reboot

```bash 
reboot
```
You should now see Anime GRUB Theme at startup ✨

---
## 🛠 Customization
Theme location:
```bash 
/usr/share/grub/themes/anime/
```
Editable files:

- theme.txt – layout, fonts, colors

- icons/ – OS & menu icons

- background.png – background image


After edits:
```bash 
sudo update-grub
```
---
## 🔄 Uninstall / Restore Default GRUB
Restore GRUB config:
```bash 
sudo cp /etc/default/grub.bak /etc/default/grub
sudo update-grub
```
Remove theme files:
```bash 
sudo rm -rf /usr/share/grub/themes/anime
```
---
## ⭐ Support
If you like this project:

- ⭐ Star the repo

- 🐞 Report bugs

- 🎨 Contribute improvements

Enjoy your new bootloader style 😎

---