#!/bin/sh

if [ -n $2 ]
then
    echo "Комментарий к снапшоту: " $2
fi

ROOTDIR=/mnt/btrfsroot

if [[ $1 == "-h" ]] || [[ $1 == "--help" ]] || [ -z $1 ]
then
    echo "Скрипт монтирует в существующий каталог $ROOTDIR поочерёно \
каждый из захардкорженных в скрипте раздел файловой системы, затем для \
каждого смонтированного раздела создаёт снапшот в каталоге snapshots с \
указанным именем и комментаприем, если он есть."
    echo "Требуемые параметры:"
    echo "  1-й параметр - это имя снапшота (так будет назван каталог в \
$ROOTDIR/snapshots)"
    echo "  2-й параметр - это комментарий к снапшоту (будет размещён в \
файле $ROOTDIR/snapshots/имя-снапшота/README.txt). Когда длинный комментарий \
- не работает."
else
    echo "Имя скрипта: " $0
    echo "Имя снапшота: " $1
    if [ -n $2 ]
    then
        echo "Комментарий к снапшоту: " $2
    fi

    # ROOTFS (SSD)
    echo "ROOTFS: uuid=ddec6815-6e18-46da-b6a0-6fb3406ce0d8"
    mount --types btrfs --verbose --options defaults,dev,diratime,exec,iversion,mand,relatime,lazytime,suid,rw,acl,barrier,compress=zstd:3,datacow,datasum,discard=async,fatal_errors=bug,ssd,treelog,space_cache=v2 --uuid ddec6815-6e18-46da-b6a0-6fb3406ce0d8 $ROOTDIR

    echo "Содержимое каталога $ROOTDIR/snapshots:"
    echo ls $ROOTDIR/snapshots

    SNAPDIR=$ROOTDIR/snapshots/$1
    #echo $SNAPDIR
    mkdir --verbose $SNAPDIR

    echo "ROOTFS: @"
    btrfs --verbose subvolume snapshot -r $ROOTDIR/@ $SNAPDIR/@

    echo "ROOTFS: @var"
    btrfs --verbose subvolume snapshot -r $ROOTDIR/@var $SNAPDIR/@var

    echo "ROOTFS: @log"
    btrfs --verbose subvolume snapshot -r $ROOTDIR/@log $SNAPDIR/@log

    echo "ROOTFS: @tmp"
    btrfs --verbose subvolume snapshot -r $ROOTDIR/@tmp $SNAPDIR/@tmp

    if [ -n $2 ]
    then
        $2 >> $SNAPDIR/README.txt
        echo "Содержимое файла $SNAPDIR/README.txt"
        cat $SNAPDIR/README.txt
    fi

    echo "Содержимое каталога $ROOTDIR/snapshots:"
    echo ls $ROOTDIR/snapshots

    echo "Содержимое каталога $SNAPDIR:"
    echo ls $SNAPDIR

    umount --verbose $ROOTDIR

    echo

    # HOMEFS (HDD)
    echo "HOMEFS: uuid=271f984a-7199-4af1-b956-61fc82c4c368"
    sudo mount --types btrfs --verbose --options defaults,nodev,diratime,noexec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,autodefrag,compress=zstd:3,datacow,datasum,nodiscard,fatal_errors=bug,nossd,treelog,space_cache=v2 --uuid 271f984a-7199-4af1-b956-61fc82c4c368 $ROOTDIR

    echo "Содержимое каталога $ROOTDIR/snapshots:"
    echo ls $ROOTDIR/snapshots

    SNAPDIR=$ROOTDIR/snapshots/$1
    #echo $SNAPDIR
    mkdir --verbose $SNAPDIR

    echo "HOMEFS: @binpkgs"
    btrfs --verbose subvolume snapshot -r $ROOTDIR/@binpkgs $SNAPDIR/@binpkgs

    echo "HOMEFS: @distfiles"
    btrfs --verbose subvolume snapshot -r $ROOTDIR/@distfiles $SNAPDIR/@distfiles

    echo "HOMEFS: @home"
    btrfs --verbose subvolume snapshot -r $ROOTDIR/@home $SNAPDIR/@home

    if [ -n $2 ]
    then
        $2 >> $SNAPDIR/README.txt
        echo "Содержимое файла $SNAPDIR/README.txt"
        cat $SNAPDIR/README.txt
    fi

    echo "Содержимое каталога $ROOTDIR/snapshots:"
    echo ls $ROOTDIR/snapshots

    echo "Содержимое каталога $SNAPDIR:"
    echo ls $SNAPDIR

    umount --verbose $ROOTDIR

    echo

    echo "Создание снапшотов завершено!"

fi

exit 0
