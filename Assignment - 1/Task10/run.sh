#!/bin/bash
set -e
gcc -std=c11 -Wall -Wextra -O0 -pthread bench.c -o bench
TIMEFORMAT='wall %3R  user %3U  sys %3S'
for mode in pid ordinary fork exec spawn thread
do
    for trial in 1 2 3
    do
        echo "$mode trial $trial"
        time ./bench "$mode"
    done
done
