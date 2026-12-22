#!/bin/zsh
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
sw_vers
uname -m
ioreg -p IOUSB -w0 | grep -i M1136 || echo "M1136 missing from USB"
lpstat -r
lpstat -a HP_M1136
lpstat -p HP_M1136 -l
lpstat -o HP_M1136
lpoptions -p HP_M1136 -l
cupstestppd /etc/cups/ppd/HP_M1136.ppd
codesign --verify --verbose /Library/Printers/M1136/rastertoxqx
