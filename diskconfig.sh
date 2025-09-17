#!/bin/bash
#This script creates a report of our disk config
FILENAME='hostname'
echo "Disk report saved to $FILENAME.report"

echo -e "\n LVM Configuration: \n" >> $FILENAME.report
lvscan >>$FILENAME.report

echo -e "\n\n Partition config: \n" >> $FILENAME.report
fdisk -l | head -17 >>$FILENAME.report

echo -e "\n\n Mounted filesystems: \n" >> $FILENAME.report
df -hT | grep -v tmp >>$FILENAME.report

echo -e "\n\n RAID config: \n" >> $FILENAME.report
mdadm --detail /dev/md0 >>$FILENAME.report
