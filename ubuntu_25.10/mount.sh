#!/bin/sh

echo "Монтирую новую файловую систему"

TARGET=/mnt/btrfs
ROOT=256
VAR=257
LOG=258
APT_ARCHIVES=265
TMP=259
HOME=258


# ROOT
mount --types btrfs --verbose --options defaults,dev,diratime,exec,iversion,mand,relatime,lazytime,suid,rw,acl,barrier,compress=zstd:3,datacow,datasum,discard=async,fatal_errors=bug,ssd,treelog,space_cache=v2,subvolid=$ROOT --uuid ddec6815-6e18-46da-b6a0-6fb3406ce0d8 $TARGET

# EFI
#mkdir --parents --verbose $TARGET/boot/efi

mount --types vfat --verbose --options defaults,noauto,discard,fat=32,nodev,rw,relatime,fmask=0077,dmask=0077,codepage=437,iocharset=ascii,shortname=mixed,utf8,errors=remount-ro --uuid 2144-FE0E $TARGET/boot/efi

# VAR LOG
#mkdir --verbose $TARGET/var
#mkdir --verbose $TARGET/tmp

# VAR
mount --types btrfs --verbose --options defaults,nodev,diratime,exec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,compress=zstd:3,datacow,datasum,discard=async,fatal_errors=bug,ssd,treelog,space_cache=v2,subvolid=$VAR --uuid ddec6815-6e18-46da-b6a0-6fb3406ce0d8 $TARGET/var

# LOG
#mkdir --verbose $TARGET/var/log

mount --types btrfs --verbose --options defaults,nodev,diratime,noexec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,compress=zstd:3,datacow,datasum,discard=async,fatal_errors=bug,ssd,treelog,space_cache=v2,subvolid=$LOG --uuid ddec6815-6e18-46da-b6a0-6fb3406ce0d8 $TARGET/var/log

# APT-ARCHIVES
#mkdir --parents --verbose $TARGET/var/cache/apt/archives

mount --types btrfs --verbose --options defaults,nodev,diratime,noexec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,autodefrag,compress=zstd:3,datacow,datasum,nodiscard,fatal_errors=bug,nossd,treelog,space_cache=v2,subvolid=$APT_ARCHIVES --uuid 271f984a-7199-4af1-b956-61fc82c4c368 $TARGET/var/cache/apt/archives

# TMP
mount --types btrfs --verbose --options defaults,nodev,diratime,exec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,compress=zstd:3,datacow,datasum,discard=async,fatal_errors=bug,ssd,treelog,space_cache=v2,subvolid=$TMP --uuid ddec6815-6e18-46da-b6a0-6fb3406ce0d8 $TARGET/tmp

# HOME
#mkdir --verbose $TARGET/home

mount --types btrfs --verbose --options defaults,nodev,diratime,exec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,autodefrag,compress=zstd:3,datacow,datasum,nodiscard,fatal_errors=bug,nossd,treelog,space_cache=v2,subvolid=$HOME --uuid 271f984a-7199-4af1-b956-61fc82c4c368 $TARGET/home

echo "Всё успешно смонтировано"

