#!/bin/sh
service sshd stop
service sshd onestop
pkg update -f
pkg install -y xorg-minimal twm xterm xclock virtio-gpu-qemu-kmod xf86-video-scfb git llvm gmake cmake pkgconf glew libGLU mesa-libs libogg libvorbis vorbis-tools libmodplug libX11 libXrandr libXinerama glm libffi sdl2 sdl2_mixer
git clone https://github.com/samuelvenable/k2s /root/k2s && cd /root/k2s && gmake && cd /root
sysrc -f /boot/loader.conf virtio_gpu_qemu_load="YES"
echo 'hw.virtio_gpu_qemu.width="640"' >> /boot/loader.conf
echo 'hw.virtio_gpu_qemu.height="480"' >> /boot/loader.conf
echo 'hw.virtio_gpu_qemu.refresh_rate="60"' >> /boot/loader.conf
echo 'efi_max_resolution="640x480"' >> /boot/loader.conf
echo 'vbe_max_resolution="640x480"' >> /boot/loader.conf
echo 'kern.vt.fb.default_mode="640x480"' >> /boot/loader.conf
echo 'kern.suspend_blocked=1' >> /etc/sysctl.conf
echo 'kern.corefile=/dev/null' >> /etc/sysctl.conf
echo 'kern.coredump=0' >> /etc/sysctl.conf
sysrc hostname="freebsd"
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
echo 'autologin:\' > /etc/gettytab
echo '    :al=root:\' >> /etc/gettytab
echo '    :tc=Pc:' >> /etc/gettytab
echo 'ttyv1 "/usr/libexec/getty autologin" xterm onifexists secure' > /etc/ttys
echo 'BorderWidth 0' > /root/.twmrc
echo 'FramePadding 0' >> /root/.twmrc
echo 'TitleButtonBorderWidth 0' >> /root/.twmrc
echo 'NoTitleHighlight' >> /root/.twmrc
echo '#!/bin/sh' > /root/.shrc
echo '/root/k2s/out/k2s' >> /root/.shrc
echo 'shutdown -p now' >> /root/.shrc
chmod u+x /root/.shrc
rm -f `realpath "${0%/*}/${0##*/}"`
reboot
