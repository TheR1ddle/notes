#!/bin/sh

echo "Создание резервной копии"

cd /target

tar -cvpf /media/ubuntu/BIG_DATA/ubuntu_25.10/stage4-ubuntu_25.10-20251002.tar.zstd  --zstd  --acls --selinux --xattrs --exclude=/media/ubuntu/BIG_DATA/gentoo/stage4.excl  --one-file-system .

echo "Архив успешно создан"

# Извлечение
#tar -xvpf /media/ubuntu/BIG_DATA/ubuntu_25.10/stage4-ubuntu_25.10-20251002.tar.zstd -C /mnt/btrfs --numeric-owner

