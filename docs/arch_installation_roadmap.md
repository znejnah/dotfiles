# Roadmap: Arch Linux Installation (Hyprland / Wayland)

This guide outlines the base installation of a pure 64-bit Arch Linux system with **Hyprland**, built around minimal dependencies and automated via `~/dotfiles`.

> **Single Source of Truth:** Individual applications, CLI tools, and Hyprland modules are not hardcoded here. They are tracked automatically in `~/dotfiles/packages/` and deployed via GNU Stow.

## 0. System Summary

- **Base OS:** Arch Linux (Pure 64-bit, UEFI Dual-boot with Windows)
- **GPU:** NVIDIA RTX 5070 (`nvidia-open` drivers + 64-bit Vulkan)
- **Audio:** PipeWire (`pipewire-pulse`, `pipewire-jack`, `wireplumber`)
- **Compositor:** Hyprland (Wayland), configured via `~/dotfiles`
- **Management:** GNU Stow (dotfiles) + `pacman` hook (automatic package list export)

> **Laptop-Specific Adjustments:**
>
> - Replace `amd-ucode` with `intel-ucode` on Intel CPUs.
> - Replace `nvidia-open` with `mesa vulkan-intel` (or `vulkan-radeon`) if no discrete NVIDIA GPU is present.
> - Add `power-profiles-daemon` for battery profile management.

## Phase 1: Preparation and Partitioning

1. **Create the bootable USB drive:**

   ```bash
   sudo dd if=archlinux-x86_64.iso of=/dev/sdX bs=4M status=progress oflag=sync
   ```

2. **BIOS & Windows Prerequisites:**

   - Disable **Secure Boot** in the UEFI/BIOS settings.
   - Disable **Fast Startup** in Windows Power Options.

3. **Boot from USB (UEFI mode):**

   - Connect to Wi-Fi (if needed): `iwctl station wlan0 connect "SSID_Name"`
   - Verify internet connectivity: `ping archlinux.org`

4. **Disk Partitioning (`lsblk -f` to identify drives):**

   - `fdisk /dev/nvme0n1`
   - Keep the existing Windows EFI System Partition (`FAT32`).
   - Create a new Linux Root partition (`ext4`).
   - Format the Root partition: `mkfs.ext4 /dev/nvme0n1pX`

5. **Mount Partitions:**

   ```bash
   mount /dev/nvme0n1pX /mnt
   mount --mkdir /dev/nvme0n1pY /mnt/boot/efi  # pY = Windows EFI partition
   ```

## Phase 2: Base System and Configuration

1. **Install the minimal base system:**

   ```bash
   pacstrap -K /mnt base linux linux-firmware amd-ucode nano sudo
   ```

2. **Generate `fstab`:**

   ```bash
   genfstab -U /mnt >> /mnt/etc/fstab
   ```

3. **Enter the new system (Chroot):**

   ```bash
   arch-chroot /mnt
   ```

4. **Localization and Timezone:**

   ```bash
   ln -sf /usr/share/zoneinfo/Europe/Paris /etc/localtime
   hwclock --systohc
   systemctl enable systemd-timesyncd
   nano /etc/locale.gen              # Uncomment en_US.UTF-8 (and fr_FR.UTF-8 if needed)
   locale-gen
   echo "LANG=en_US.UTF-8" > /etc/locale.conf
   ```

5. **Network Setup:**

   ```bash
   echo "archlinux" > /etc/hostname
   pacman -S networkmanager
   systemctl enable NetworkManager
   ```

6. **User Account and Sudo Privileges:**

   ```bash
   passwd                           # Set root password
   useradd -m -G wheel -s /bin/bash username
   passwd username                  # Set user password
   EDITOR=nano visudo               # Uncomment: %wheel ALL=(ALL:ALL) ALL
   ```

## Phase 3: Graphics Drivers and Bootloader (GRUB)

1. **Install NVIDIA Open Kernel Modules & 64-bit Vulkan Loader:**

   ```bash
   pacman -S nvidia-open nvidia-utils vulkan-icd-loader
   ```

2. **Install GRUB and OS-Prober (Windows Dual-boot detection):**

   ```bash
   pacman -S grub efibootmgr os-prober
   ```

3. **Configure GRUB (`nano /etc/default/grub`):**

   - Append `nvidia_drm.modeset=1` to `GRUB_CMDLINE_LINUX_DEFAULT`.
   - Uncomment `GRUB_DISABLE_OS_PROBER=false`.

4. **Install and Generate GRUB Config:**

   ```bash
   grub-install --target=x86_64-efi --efi-directory=/boot/efi --bootloader-id=GRUB --recheck
   grub-mkconfig -o /boot/grub/grub.cfg
   ```

5. **Exit and Reboot:**

   ```bash
   exit
   umount -R /mnt
   reboot
   # Remove the USB drive once the system powers off.
   ```

## Phase 4: Bootstrap & Package Restore (From TTY)

Log in as your user in the TTY and restore the entire environment directly from `~/dotfiles`.

1. **Install Bootstrap Essentials & Optimize Mirrors:**

   ```bash
   sudo pacman -S --needed base-devel git reflector stow
   sudo reflector --country France,Germany --latest 15 --protocol https --sort rate --save /etc/pacman.d/mirrorlist
   ```

2. **Install Precompiled AUR Helper (`yay-bin`):**

   ```bash
   git clone https://aur.archlinux.org/yay-bin.git
   cd yay-bin && makepkg -si && cd .. && rm -rf yay-bin
   ```

   - _Tip:_ Set `!debug` in `OPTIONS=(...)` inside `/etc/makepkg.conf` to prevent `makepkg` from generating `*-debug` packages.

3. **Clone Dotfiles & Restore All Packages:**

   ```bash
   git clone https://github.com/znejnah/dotfiles.git ~/dotfiles

   # Official repositories
   sudo pacman -S --needed - < ~/dotfiles/packages/arch-native.txt

   # AUR packages
   yay -S --needed - < ~/dotfiles/packages/arch-aur.txt
   ```

4. **Enable Core System Services & Defaults:**

   ```bash
   sudo systemctl enable --now bluetooth
   fc-cache -fv
   chsh -s /usr/bin/zsh
   ```

## Phase 5: Dotfiles Deployment & Automation

1. **Create Local User Directories:**

   ```bash
   mkdir -p ~/Pictures/Screenshots ~/.local/share/applications ~/.config/hypr/wallpapers
   ```

2. **Symlink Configurations with GNU Stow:**

   Deploy your Linux modules from `~/dotfiles` (adjust the list to match the folders present in your repository):

   ```bash
   cd ~/dotfiles
   stow -Rt ~ <modules...>
   ```

3. **Enable Automatic Package List Export (`pacman` hook):**

   Create `/etc/pacman.d/hooks/99-export-pkglist.hook` (replace `<username>` with your Arch username) so every `pacman`/`yay` transaction keeps `~/dotfiles/packages/` in sync:

   ```ini
   [Trigger]
   Operation = Install
   Operation = Upgrade
   Operation = Remove
   Type = Package
   Target = *

   [Action]
   Description = Exporting native and AUR package lists to ~/dotfiles/packages...
   When = PostTransaction
   Exec = /usr/bin/runuser -u <username> -- /bin/sh -c '/usr/bin/pacman -Qqen > /home/<username>/dotfiles/packages/arch-native.txt && /usr/bin/pacman -Qqem > /home/<username>/dotfiles/packages/arch-aur.txt'
   ```

4. **Start the Graphical Session:**

   ```bash
   start-hyprland
   ```

5. **Post-Start Local Setup:**

   - Set your local wallpaper (gitignored) via `setbg ~/Pictures/your-wallpaper.jpg`.
