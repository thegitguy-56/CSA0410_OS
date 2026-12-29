#!/bin/bash
gcc -std=c11 -Wall -Wextra count.c -o count
strace -c ./count
strace -e trace=read,write,openat ./count
