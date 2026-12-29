#!/bin/bash
set -e
for size in 64 8 4096
do
    sed "s/buf\[64\]/buf[$size]/" count.c > variant.c
    gcc -std=c11 -Wall -Wextra variant.c -o count
    echo "Buffer $size bytes"
    ./count
done
gcc -std=c11 -Wall -Wextra count.c -o count
