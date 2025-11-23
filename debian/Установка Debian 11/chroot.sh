#!/bin/sh


echo "Создаю каталог /mnt/debian"

mkdir /mnt/debian

echo "Монтирую каталоги /mnt/debian, /mnt/debian/home и /mnt/debian/mnt/BD"

mount -Uf0c4f788-49fd-6346-a71c-410d406b1d78 /mnt/debian -o defaults,auto,journal_checksum,i_version,atime,diratime,discard,suid,exec,rw,dev,errors=remount-ro -t ext4 -v

mkdir -pv /mnt/debian/home

mount -U7984ca41-1715-4cc1-bf03-2eb3d08cbe3e /mnt/debian/home -o defaults,auto,journal_checksum,i_version,atime,diratime,nodev,nosuid,noexec,errors=remount-ro -t ext4 -v

mkdir -pv /mnt/debian/mnt/BigData

mount -Ud085cc1b-a37d-477b-b6ea-0b70cd40664d /mnt/debian/mnt/BigData -o defaults,auto,journal_checksum,i_version,atime,diratime,nodev,nosuid,noexec,errors=remount-ro -t ext4 -v

echo "Активирую SWAP"

swapon /mnt/debian/swapfile



echo
echo "Монтируем служебные разделы /proc, /sys, /dev :"

mount -t proc /proc /mnt/debian/proc -v
mount --rbind /sys /mnt/debian/sys -v
mount --make-rslave /mnt/debian/sys -v
mount --rbind /dev /mnt/debian/dev -v
mount --make-rslave /mnt/debian/dev -v

cp --no-dereference --verbose "/etc/{resolv.conf,hosts,rc.local}" /mnt/debian/etc/
cp --no-dereference --verbose /etc/network/interfaces /mnt/debian/etc/network/



echo "ВНИМАНИЕ!!!"
echo "Переходим в новое окружение!!!"
echo "CHROOT в  окружение Debian"
echo "chroot /mnt/debian /bin/bash"
#env LC_ALL=RU_ru.UTF-8 chroot /mnt/debian /bin/bash
env LANG=C.UTF-8 chroot /mnt/debian /bin/bash
      
echo
echo
echo
echo "Выходим из Chroot окружения Debian !!!"
echo
echo "Отмонтируем все разделы!!!"
echo

umount --all-targets --recursive --force --lazy --verbose /mnt/debian/dev

umount --all-targets --recursive --force --lazy --verbose /mnt/debian/sys
      
umount --all-targets --recursive --force --lazy --verbose /mnt/debian/proc

umount --verbose /mnt/debian/mnt/BigData
umount --verbose /mnt/debian/home
umount --verbose /mnt/debian



echo
echo "Всё хорошо!!!"
echo "Скрипт завершил работу!"
echo
echo " К О Н Е Ц ! ! !        Ъ ! ! ! "
