#!bin/sh

cd /
ls /
tar -cpvf /mnt/BigData/gentoo/stage4-20230521.tar -X /mnt/BigData/gentoo/stage4.excl /
rar u -idc -dh -ed -htb -m5 -ma5 -md128m -oh -ow -qo+ -r -rr15p -scf -tsm -tsc -tsa -tsp -mt2 -idv /mnt/BigData/gentoo/stage4-20230521.tar.rar /mnt/BigData/gentoo/stage4-20230521.tar

