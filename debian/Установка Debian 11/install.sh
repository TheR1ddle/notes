#!/bin/sh

#echo "Устанавливаю debootstrap"
#cp --no-dereference --verbose "/media/user/Windows10/Установка Debian 11/apt/sources.list" /etc/apt/
#cp --no-dereference --verbose "/media/user/Windows10/Установка Debian 11/apt/99MyPreferences" /etc/apt/preferences.d/
#cp --no-dereference --verbose "/media/user/Windows10/Установка Debian 11/apt/99MySettings" /etc/apt/apt.conf.d/
#apt update
#apt install debootstrap


#echo "Создаю каталог /mnt/debian"

#mkdir /mnt/debian

echo "Форматирую ROOTFS"


mkfs.ext4 /dev/sda2 -v -b1024  -eremount-ro -Elazy_itable_init=1,lazy_journal_init=1,discard -LROOTFS -m5 -text4 -O 64bit,dir_index,dir_nlink,ext_attr,extent,extra_isize,filetype,flex_bg,has_journal,huge_file,large_file,resize_inode,uninit_bg,metadata_csum,sparse_super -Uf0c4f788-49fd-6346-a71c-410d406b1d78

# ,inline_data

#tune2fs /dev/sda2 -c1 -eremount-ro -i1w -ouser_xattr,acl,journal_data,discard

#mkfs.ext4 /dev/sda2 -v -b1024  -eremount-ro -Ediscard -LROOTFS -m5 -text4  -Uf0c4f788-49fd-6346-a71c-410d406b1d78
tune2fs /dev/sda2 -c1 -eremount-ro -i1w -ojournal_data,discard


echo "Форматирую HOME"

mkfs.ext4 /dev/sdb1 -v -b1024 -eremount-ro -Elazy_itable_init=1,lazy_journal_init=1 -LHOME -m0 -text4 -O64bit,dir_index,dir_nlink,ext_attr,extent,extra_isize,filetype,flex_bg,has_journal,inline_data,huge_file,large_dir,large_file,quota,resize_inode,uninit_bg,metadata_csum,sparse_super -U7984ca41-1715-4cc1-bf03-2eb3d08cbe3e

tune2fs /dev/sdb1 -c3 -eremount-ro -i1w -ouser_xattr,acl,journal_data

echo "Форматирую BIG_DATA"

sudo mkfs.ext4 /dev/sdc1 -v -b4096 -eremount-ro -Elazy_itable_init=1,lazy_journal_init=1 -LBIG_DATA -m0 -O64bit,dir_index,dir_nlink,ext_attr,extent,extra_isize,filetype,flex_bg,has_journal,inline_data,huge_file,large_dir,large_file,metadata_csum,quota,resize_inode,metadata_csum_seed,sparse_super -text4 -Ud085cc1b-a37d-477b-b6ea-0b70cd40664d

sudo tune2fs /dev/sdc1 -c5 -eremount-ro -i1w -ouser_xattr,acl,journal_data

#echo "Монтирую каталоги /mnt/debian, /mnt/debian/home и /mnt/debian/mnt/BD"

#mount -Uf0c4f788-49fd-6346-a71c-410d406b1d78 /mnt/debian -o defaults,auto,journal_checksum,i_version,atime,diratime,discard,suid,exec,rw,dev,errors=remount-ro -t ext4 -v

#mkdir -pv /mnt/debian/home

#mount -U7984ca41-1715-4cc1-bf03-2eb3d08cbe3e /mnt/debian/home -o defaults,auto,journal_checksum,i_version,atime,diratime,nodev,nosuid,noexec,errors=remount-ro -t ext4 -v

#mkdir -pv /mnt/debian/mnt/BigData

#mount -Ud085cc1b-a37d-477b-b6ea-0b70cd40664d /mnt/debian/mnt/BigData -o defaults,auto,journal_checksum,i_version,atime,diratime,nodev,nosuid,noexec,errors=remount-ro -t ext4 -v

#echo "Создаю и активирую SWAP"

#fallocate -l 9G /mnt/debian/swapfile
#chmod 600 /mnt/debian/swapfile
#mkswap /mnt/debian/swapfile
#swapon /mnt/debian/swapfile

#echo
#echo "Устанавливаем систему через DEBOOTSRTAP"
#debootstrap --arch=amd64 --verbose --include=aptitude,console-cyrillic,locales,linux-image-amd64,grub-pc,linux-headers-amd64,sudo,nano,dkms,git,grub2  bullseye /mnt/debian http://mirror.yandex.ru/debian

# nvidia-legacy-390xx-driver,firmware-misc-nonfree

#echo
#echo "Монтируем служебные разделы /proc, /sys, /dev :"

#mount -t proc /proc /mnt/debian/proc -v
#mount --rbind /sys /mnt/debian/sys -v
#mount --make-rslave /mnt/debian/sys -v
#mount --rbind /dev /mnt/debian/dev -v
#mount --make-rslave /mnt/debian/dev -v

#echo "Копирую файлы настроек"
#cp --no-dereference --verbose "/media/user/Windows10/Установка Debian 11/bash.bashrc" /mnt/debian/etc/
#cp --no-dereference --verbose "/media/user/Windows10/Установка Debian 11/fstab" /mnt/debian/etc/
#cp --no-dereference --verbose "/media/user/Windows10/Установка Debian 11/apt/sources.list" /mnt/debian/etc/apt/
#cp --no-dereference --verbose "/media/user/Windows10/Установка Debian 11/apt/99MyPreferences" /mnt/debian/etc/apt/preferences.d/
#cp --no-dereference --verbose "/media/user/Windows10/Установка Debian 11/apt/99MySettings" /mnt/debian/etc/apt/apt.conf.d/
#cp --no-dereference --verbose "/etc/{resolv.conf,hosts,rc.local}" /mnt/debian/etc/
#cp --no-dereference --verbose /etc/network/interfaces /mnt/debian/etc/network/



#echo "ВНИМАНИЕ!!!"
#echo "Переходим в новое окружение!!!"
#echo "CHROOT в  окружение Debian"
#echo "chroot /mnt/debian /bin/bash"
#env LC_ALL=RU_ru.UTF-8 chroot /mnt/debian /bin/bash
#env LANG=C.UTF-8 chroot /mnt/debian /bin/bash
      
#echo
#echo
#echo
#echo "Выходим из Chroot окружения Debian !!!"
#echo
#echo "Отмонтируем все разделы!!!"
#echo

#umount --all-targets --recursive --force --lazy --verbose /mnt/debian/dev

#umount --all-targets --recursive --force --lazy --verbose /mnt/debian/sys
      
#umount --all-targets --recursive --force --lazy --verbose /mnt/debian/proc

#umount --verbose /mnt/debian/mnt/BigData
#umount --verbose /mnt/debian/home
#umount --verbose /mnt/debian



echo
echo "Всё хорошо!!!"
echo "Скрипт завершил работу!"
echo
echo " К О Н Е Ц ! ! !        Ъ ! ! ! "
