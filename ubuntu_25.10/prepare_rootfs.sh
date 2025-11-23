#!/bin/sh

echo "Подготовка ROOTFS"

mkdir --verbose /mnt/btrfs

mkfs.btrfs --checksum blake2 --data single --metadata dup --verbose -LROOTFS -Uddec6815-6e18-46da-b6a0-6fb3406ce0d8 --force -Oextref,no-holes,skinny-metadata,free-space-tree /dev/sda1

mount --types btrfs --verbose --options defaults,dev,diratime,exec,iversion,mand,relatime,lazytime,suid,rw,acl,barrier,compress=zstd:3,datacow,datasum,discard=async,fatal_errors=bug,ssd,treelog,space_cache=v2  --uuid ddec6815-6e18-46da-b6a0-6fb3406ce0d8 /mnt/btrfs

btrfs property set /mnt/btrfs compression zstd

btrfs subvolume create /mnt/btrfs/@
btrfs subvolume create /mnt/btrfs/@var
btrfs subvolume create /mnt/btrfs/@log
btrfs subvolume create /mnt/btrfs/@tmp

btrfs property set /mnt/btrfs/@ compression zstd
btrfs property set /mnt/btrfs/@var compression zstd
btrfs property set /mnt/btrfs/@log compression zstd
btrfs property set /mnt/btrfs/@tmp compression zstd

btrfs subvolume list -tapcgu /mnt/btrfs
lsattr /mnt/btrfs
lsattr -lv /mnt/btrfs

umount --verbose /mnt/btrfs

echo "ROOTFS отформатирован и подготовлен!"

