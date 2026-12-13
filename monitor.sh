#!/bin/bash

architecture=$(uname -a)
physical_cpu=$(nproc --all)
max_mem=$(cat /proc/meminfo | grep MemTotal | sed 's/MemTotal: *//' | sed 's/ kB//')
free_mem=$(cat /proc/meminfo | grep MemFree | sed 's/MemFree: *//' | sed 's/ kB//')
used_mem=$((max_mem-free_mem))
boot_time=$(who -b | sed 's/ *system boot *//')

LVM() {
        echo -n "#LVM use: "
        if mount | grep -q /dev/mapper
        then
                echo "yes"
        else
                echo "no"
        fi
}





echo "#Architecture: $architecture"
echo "#Physical CPU: $physical_cpu"
echo "#vCPU: "
echo "#Memory Usage: $used_mem"
echo "#Last boot: $boot_time"
LVM
