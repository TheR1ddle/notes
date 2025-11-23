#!/bin/sh

mkdir /mnt/gentoo

mount -Uf0c4f788-49fd-6346-a71c-410d406b1d78 /mnt/gentoo -o defaults,auto,journal_checksum,i_version,atime,diratime,discard,suid,exec,rw,dev,errors=remount-ro -t ext4 -v

mount -U7984ca41-1715-4cc1-bf03-2eb3d08cbe3e /mnt/gentoo/home -o defaults,auto,journal_checksum,i_version,atime,diratime,nodev,nosuid,noexec,errors=remount-ro -t ext4 -v

swapon  --verbose /mnt/gentoo/swapfile

mount --bind --verbose /mnt/gentoo/var/cache/distfiles /mnt/gentoo/home/.portage/distfiles
mount --bind --verbose /mnt/gentoo/var/cache/binpkgs /mnt/gentoo/home/.portage/binpkgs

cp  --verbose --dereference /etc/resolv.conf /mnt/gentoo/etc/

mount --verbose --types proc /proc /mnt/gentoo/proc
mount --verbose --rbind /sys /mnt/gentoo/sys
mount --verbose --make-rslave /mnt/gentoo/sys
mount --verbose --rbind /dev /mnt/gentoo/dev
mount --verbose --make-rslave /mnt/gentoo/dev
mount --verbose --bind /run /mnt/gentoo/run
mount --verbose --make-slave /mnt/gentoo/run

test -L /dev/shm && rm /dev/shm && mkdir /dev/shm
mount --verbose --types tmpfs --options nosuid,nodev,noexec shm /dev/shm
chmod 1777 /dev/shm /run/shm

chroot /mnt/gentoo /bin/bash

# Работаем

swapoff --verbose /mnt/gentoo/swapfile

umount /mnt/gentoo/var/cache/distfiles
umount /mnt/gentoo/var/cache/binpkgs

umount --force --verbose /mnt/gentoo/home
umount --force --lazy --recursive --verbose /mnt/gentoo

