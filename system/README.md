# System-level assets (need root)

Active: SDDM `pixel-dusk-city`, GRUB `Retroboot`, Plymouth `spiderlogos` (also `mikuboot`, `spiderglitch`).

```bash
sudo cp -r sddm/themes/* /usr/share/sddm/themes/
sudo cp -r sddm/conf.d/* /etc/sddm.conf.d/
sudo cp -r grub/themes/* /usr/share/grub/themes/
sudo cp -r plymouth/themes/* /usr/share/plymouth/themes/
sudo plymouth-set-default-theme -R spiderlogos      # needs 'plymouth' hook in mkinitcpio HOOKS
# GRUB: review etc-default/grub (theme, cmdline) before copying - it contains machine-specific options
sudo grub-mkconfig -o /boot/grub/grub.cfg
```
