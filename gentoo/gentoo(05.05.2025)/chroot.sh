#!/bin/sh

# Цвета
# Сброс
Color_Off='\[\e[0m\]'       # Text Reset

# Обычные цвета
Black='\[\e[0;30m\]'        # Black
Red='\[\e[0;31m\]'          # Red
Green='\[\e[0;32m\]'        # Green
Yellow='\[\e[0;33m\]'       # Yellow
Blue='\[\e[0;34m\]'         # Blue
Purple='\[\e[0;35m\]'       # Purple
Cyan='\[\e[0;36m\]'         # Cyan
White='\[\e[0;37m\]'        # White

# Жирные
BBlack='\[\e[1;30m\]'       # Black
BRed='\[\e[1;31m\]'         # Red
BGreen='\[\e[1;32m\]'       # Green
BYellow='\[\e[1;33m\]'      # Yellow
BBlue='\[\e[1;34m\]'        # Blue
BPurple='\[\e[1;35m\]'      # Purple
BCyan='\[\e[1;36m\]'        # Cyan
BWhite='\[\e[1;37m\]'       # White

# Подчёркнутые
UBlack='\[\e[4;30m\]'       # Black
URed='\[\e[4;31m\]'         # Red
UGreen='\[\e[4;32m\]'       # Green
UYellow='\[\e[4;33m\]'      # Yellow
UBlue='\[\e[4;34m\]'        # Blue
UPurple='\[\e[4;35m\]'      # Purple
UCyan='\[\e[4;36m\]'        # Cyan
UWhite='\[\e[4;37m\]'       # White

# Фоновые
On_Black='\[\e[40m\]'       # Black
On_Red='\[\e[41m\]'         # Red
On_Green='\[\e[42m\]'       # Green
On_Yellow='\[\e[43m\]'      # Yellow
On_Blue='\[\e[44m\]'        # Blue
On_Purple='\[\e[45m\]'      # Purple
On_Cyan='\[\e[46m\]'        # Cyan
On_White='\[\e[47m\]'       # White

# Высоко Интенсивные
IBlack='\[\e[0;90m\]'       # Black
IRed='\[\e[0;91m\]'         # Red
IGreen='\[\e[0;92m\]'       # Green
IYellow='\[\e[0;93m\]'      # Yellow
IBlue='\[\e[0;94m\]'        # Blue
IPurple='\[\e[0;95m\]'      # Purple
ICyan='\[\e[0;96m\]'        # Cyan
IWhite='\[\e[0;97m\]'       # White

# Жирные Высоко Интенсивные
BIBlack='\[\e[1;90m\]'      # Black
BIRed='\[\e[1;91m\]'        # Red
BIGreen='\[\e[1;92m\]'      # Green
BIYellow='\[\e[1;93m\]'     # Yellow
BIBlue='\[\e[1;94m\]'       # Blue
BIPurple='\[\e[1;95m\]'     # Purple
BICyan='\[\e[1;96m\]'       # Cyan
BIWhite='\[\e[1;97m\]'      # White

# Высоко Интенсивные фоновые
On_IBlack='\[\e[0;100m\]'   # Black
On_IRed='\[\e[0;101m\]'     # Red
On_IGreen='\[\e[0;102m\]'   # Green
On_IYellow='\[\e[0;103m\]'  # Yellow
On_IBlue='\[\e[0;104m\]'    # Blue
On_IPurple='\[\e[0;105m\]'  # Purple
On_ICyan='\[\e[0;106m\]'    # Cyan
On_IWhite='\[\e[0;107m\]'   # White



if ${use_color} ; then
        if [[ ${EUID} == 0 ]] ; then
                PS1="$White[$IPurple\l$IWhite:$Purple\s$White] $Blue\d $IPurple- $Blue\t \
$IPurple{$IYellow\w$IPurple}\n\
$BIRed\u$BIYellow@$Green\h$IYellow:$BIBlue\$ $Color_Off "
        else
                PS1="$White[$IPurple\l$IWhite:$Purple\s$White] $Blue\d $IPurple- $Blue\t \
$IPurple{$IYellow\w$IPurple}\n\
$Red\u$BIYellow@$Green\h$IYellow:$BIBlue\$ $Color_Off "
        fi

        alias ls='ls --color=auto --file-type --group-directories-first --human-readable --size --sort=extension --context'
        alias dir='dir --color=auto'
        alias vdir='vdir --color=auto'

        alias grep='grep --color=auto'
        alias fgrep='fgrep --color=auto'
        alias egrep='egrep --color=auto'

        # Писать историю терминала сразу и показывать историю соседнихе терминалов
        shopt -s histappend
        PROMPT_COMMAND='history -a'

        # Игнорировать дубликаты в истории
        export HISTCONTROL="ignoredups"

        # ошибки в написании (например, ect вместо etc) будут исправляться.
        shopt -s cdspell

        # Не разрывать на несколько строк длинные команды
        shopt -s cmdhist

        # в истории команд будет записано и время выполнения, красиво выводящееся в команде history
        export HISTTIMEFORMAT='%h %d %H:%M:%S '

        HISTSIZE=10000
        shopt -s checkjobs
        shopt -s dirspell
        shopt -s checkwinsize

        # Локаль терминала
        # LANG = "ru_RU.utf8" 
        # LC_MESSAGES = "ru_RU.utf8"  
        # LC_TIME = "ru_RU.utf8"

else
        # show root@ when we don't have colors
        PS1="[\l:\s] \d - \t {\w}\n\u@\h: " #  '\u@\h \w \$ '
fi



mkdir /mnt/gentoo

mount --types btrfs --verbose --options defaults,dev,diratime,exec,iversion,mand,relatime,lazytime,suid,rw,acl,barrier,compress=zstd:3,datacow,datasum,discard=async,fatal_errors=bug,ssd,treelog,space_cache=v2,subvolid=259 --uuid ddec6815-6e18-46da-b6a0-6fb3406ce0d8 /mnt/gentoo

mount --types btrfs --verbose --options defaults,nodev,diratime,exec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,compress=zstd:3,datacow,datasum,discard=async,fatal_errors=bug,ssd,treelog,space_cache=v2,subvolid=256 --uuid ddec6815-6e18-46da-b6a0-6fb3406ce0d8 /mnt/gentoo/tmp

mount --types btrfs --verbose --options defaults,nodev,diratime,exec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,compress=zstd:3,datacow,datasum,discard=async,fatal_errors=bug,ssd,treelog,space_cache=v2,subvolid=257 --uuid ddec6815-6e18-46da-b6a0-6fb3406ce0d8 /mnt/gentoo/var

mount --types btrfs --verbose --options defaults,nodev,diratime,noexec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,compress=zstd:3,datacow,datasum,discard=async,fatal_errors=bug,ssd,treelog,space_cache=v2,subvolid=258 --uuid ddec6815-6e18-46da-b6a0-6fb3406ce0d8 /mnt/gentoo/var/log

mount --types btrfs --verbose --options defaults,nodev,diratime,noexec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,autodefrag,compress=zstd:3,datacow,datasum,nodiscard,fatal_errors=bug,nossd,treelog,space_cache=v2,subvolid=256 --uuid 271f984a-7199-4af1-b956-61fc82c4c368 /mnt/gentoo/var/cache/distfiles

mount --types btrfs --verbose --options defaults,nodev,diratime,noexec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,autodefrag,compress=zstd:3,datacow,datasum,nodiscard,fatal_errors=bug,nossd,treelog,space_cache=v2,subvolid=257 --uuid 271f984a-7199-4af1-b956-61fc82c4c368 /mnt/gentoo/var/cache/binpkgs

mount --types btrfs --verbose --options defaults,nodev,diratime,exec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,autodefrag,compress=zstd:3,datacow,datasum,nodiscard,fatal_errors=bug,nossd,treelog,space_cache=v2,subvolid=258 --uuid 271f984a-7199-4af1-b956-61fc82c4c368 /mnt/gentoo/home

swapon --verbose --discard=pages -LSWAP -U38c5c12f-fe6d-4a53-a5e5-350520a840ea
#sysctl vm.swappiness=133
# https://docs.kernel.org/admin-guide/sysctl/vm.html
sysctl vm.swappiness=133
# https://docs.kernel.org/admin-guide/sysctl/vm.html
sysctl vm.defrag_mode=1                # Стараться дефрагментировать ОЗУ
sysctl vm.enable_soft_offline=1        # Переносить страницы с повреждённых участков физической ОЗУ в работоспосбные страницы
sysctl vm.memory_failure_recovery=1    # Пытаться восстановиться после физического сбоя памяти
sysctl vm.watermark_scale_factor=1000  # При каком остатке свободной памяти запускать kswapd. По умолчанию 10=0,1%. 1000=10%


mount --types btrfs --verbose --options defaults,nodev,diratime,noexec,iversion,mand,relatime,lazytime,nosuid,rw,acl,barrier,nodatacow,nodatasum,discard=async,fatal_errors=bug,ssd_spread,treelog,space_cache,subvol=/swap  --uuid ba03c801-a8ea-4cc8-bd4d-a29449d371c0 /mnt/gentoo/swap

mount  --verbose --options defaults,discard,fat=32,nodev,rw,relatime,fmask=0077,dmask=0077,codepage=437,iocharset=ascii,shortname=mixed,utf8,errors=remount-ro --uuid 2144-FE0E /mnt/gentoo/boot/efi



#rm -vR /mnt/gentoo/*

#tar xpvf "/run/media/manjaro/BIG_DATA/gentoo/gentoo(05.05.2025)/stage3-amd64-hardened-openrc-20250504T164008Z.tar.xz" --xattrs-include='*.*' --numeric-owner -C /mnt/gentoo
#cp --verbose --archive --force "/run/media/manjaro/BIG_DATA/gentoo/gentoo(05.05.2025)/backup_configs/etc" /mnt/gentoo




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


#swapoff --verbose /mnt/gentoo/swap/swapfile

umount --verbose /mnt/gentoo/boot/efi
umount --verbose /mnt/gentoo/var/cache/binpkgs
umount --verbose /mnt/gentoo/var/cache/distfiles
umount --verbose /mnt/gentoo/home
#umount --verbose /mnt/gentoo/swap
umount --verbose --force --lazy --recursive /mnt/gentoo

