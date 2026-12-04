#!/bin/sh

export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/mnt/sdcard/cubegm/lib:/mnt/sdcard/cubegm/usr/lib;
echo ran > /mnt/sdcard/ran.txt
sh /mnt/sdcard/MIPS_NATIVE/probe/probe.sh > /mnt/sdcard/probe_out.txt 2>&1
sync
/mnt/sdcard/MIPS_NATIVE/tiny_mc/tiny_mc /mnt/sdcard/MIPS_NATIVE &
init -q
