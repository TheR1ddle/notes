#!/bin/sh

mkdir /mnt/gentoo

mount --types btrfs --verbose --options defaults,dev,diratime,exec,iversion,mand,relatime,lazytime,suid,rw,acl,barrier,compress=lzo,datacow,datasum,discard=async,fatal_errors=bug,ssd_spread,treelog,space_cache,subvol=/root  --uuid ba03c801-a8ea-4cc8-bd4d-a29449d371c0 /mnt/gentoo

mount --types btrfs --verbose --options defaults,nodev,diratime,exec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,compress=lzo,datacow,datasum,discard=async,fatal_errors=bug,ssd_spread,treelog,space_cache,subvol=/tmp  --uuid ba03c801-a8ea-4cc8-bd4d-a29449d371c0 /mnt/gentoo/tmp

mount --types btrfs --verbose --options defaults,nodev,diratime,exec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,compress=lzo,datacow,datasum,discard=async,fatal_errors=bug,ssd_spread,treelog,space_cache,subvol=/var  --uuid ba03c801-a8ea-4cc8-bd4d-a29449d371c0 /mnt/gentoo/var

mount --types btrfs --verbose --options defaults,nodev,diratime,noexec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,nodatacow,nodatasum,discard=async,fatal_errors=bug,ssd_spread,treelog,space_cache,subvol=/swap  --uuid ba03c801-a8ea-4cc8-bd4d-a29449d371c0 /mnt/gentoo/swap

swapon --verbose /mnt/gentoo/swap/swapfile
sysctl vm.swappiness=100

mount --types btrfs --verbose --options defaults,nodev,diratime,exec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,compress=lzo,datacow,datasum,discard=async,fatal_errors=bug,treelog,space_cache,subvol=/home  --uuid cf60bbe5-300a-4b6c-a9d6-f569a3e5edf5 /mnt/gentoo/home

mount --types btrfs --verbose --options defaults,nodev,diratime,noexec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,compress=lzo,datacow,datasum,discard=async,fatal_errors=bug,treelog,space_cache,subvol=/distfiles  --uuid cf60bbe5-300a-4b6c-a9d6-f569a3e5edf5 /mnt/gentoo/var/cache/distfiles

mount --types btrfs --verbose --options defaults,nodev,diratime,noexec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,compress=lzo,datacow,datasum,discard=async,fatal_errors=bug,treelog,space_cache,subvol=/binpkgs  --uuid cf60bbe5-300a-4b6c-a9d6-f569a3e5edf5 /mnt/gentoo/var/cache/binpkgs

mount  --verbose --options defaults,discard,fat=32,nodev --uuid 7F8E-0467 /mnt/gentoo/boot/efi

cp --verbose --dereference /etc/resolv.conf /mnt/gentoo/etc/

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


swapoff --verbose /mnt/gentoo/swap/swapfile

umount --verbose /mnt/gentoo/boot/efi
umount --verbose /mnt/gentoo/var/cache/binpkgs
umount --verbose /mnt/gentoo/var/cache/distfiles
umount --verbose /mnt/gentoo/home
umount --verbose /mnt/gentoo/swap
umount --verbose --force --lazy --recursive /mnt/gentoo
