#!/bin/sh
service sshd stop
service sshd onestop
pkg update -f
pkg install -y xorg-minimal twm xterm xclock virtio-gpu-qemu-kmod xf86-video-scfb git llvm gmake cmake pkgconf glew libGLU mesa-libs libogg libvorbis vorbis-tools libmodplug libX11 libXrandr libXinerama glm libinotify libffi sdl2 sdl2_mixer
git clone https://github.com/samuelvenable/k2s /root/k2s && cd /root/k2s && gmake && cd /root
sysrc -f /boot/loader.conf virtio_gpu_qemu_load="YES"
echo 'hw.virtio_gpu_qemu.width="640"' >> /boot/loader.conf
echo 'hw.virtio_gpu_qemu.height="480"' >> /boot/loader.conf
echo 'hw.virtio_gpu_qemu.refresh_rate="60"' >> /boot/loader.conf
echo 'efi_max_resolution="640x480"' >> /boot/loader.conf
echo 'vbe_max_resolution="640x480"' >> /boot/loader.conf
echo 'kern.vt.fb.default_mode="640x480"' >> /boot/loader.conf
echo 'autoboot_delay="-1"' >> /boot/loader.conf
echo 'beastie_disable="YES"' >> /boot/loader.conf
echo 'loader_logo="none"' >> /boot/loader.conf
echo 'boot_mute="YES"' >> /boot/loader.conf
echo 'kern.vt.color.0.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.1.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.2.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.3.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.4.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.5.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.6.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.7.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.8.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.9.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.10.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.11.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.12.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.13.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.14.rgb="#000000"' >> /boot/loader.conf
echo 'kern.vt.color.15.rgb="#000000"' >> /boot/loader.conf
echo 'kern.suspend_blocked=1' >> /etc/sysctl.conf
echo 'kern.corefile=/dev/null' >> /etc/sysctl.conf
echo 'kern.coredump=0' >> /etc/sysctl.conf
sysrc rc_startmsgs="NO"
sysrc hostname="freebsd"
sysrc dbus_enable="YES"
sysrc sshd_enable="NO"
sysrc dumpdev="NO"
pw usermod root -w none
echo 'Section "Device"' > /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '    Identifier "Card0"' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '    Driver     "scfb"' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo 'EndSection' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo 'Section "Screen"' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '    Identifier   "Screen0"' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '    Device       "Card0"' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '    DefaultDepth 24' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '    SubSection "Display"' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '        Depth    24' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '        Modes    "640x480"' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo '    EndSubSection' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo 'EndSection' >> /usr/local/etc/X11/xorg.conf.d/driver-scfb.conf
echo 'autologin:\' >> /etc/gettytab
echo '    :ht:np:sp#115200:al=root' >> /etc/gettytab
sed -i '' '/^ttyv1/s/Pc/autologin/' /etc/ttys
echo 'BorderWidth 0' > /root/.twmrc
echo 'FramePadding 0' >> /root/.twmrc
echo 'TitleButtonBorderWidth 0' >> /root/.twmrc
echo 'NoTitleHighlight' >> /root/.twmrc
echo '#!/bin/sh' > /root/.shrc
echo 'startx -- -nocursor' >> /root/.shrc
echo '/root/k2s/out/k2s' >> /root/.shrc
echo 'shutdown -p now' >> /root/.shrc
chmod u+x /root/.shrc
rm -f `realpath "${0%/*}/${0##*/}"`
reboot
