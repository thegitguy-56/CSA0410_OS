#!/bin/bash
for command in 'uname -sr' 'cat /proc/1/comm' 'head -1 /proc/modules' 'dmesg | head -2' 'systemd-analyze time'
do
    echo "$ $command"
    bash -c "$command"
done
