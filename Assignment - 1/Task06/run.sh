#!/bin/bash
set -e
gcc -std=c11 -Wall -Wextra jobs.c -o jobs
./jobs
sed '/ int status = 0;/,/WTERMSIG(status));/c\ (void)label;' jobs.c | sed '/ run_job("C", 2);/a\ sleep(30);' > no_wait.c
gcc -std=c11 -Wall -Wextra no_wait.c -o no_wait
./no_wait &
parent=$!
sleep 1
ps -o pid,ppid,stat,cmd -p "$parent" --ppid "$parent"
wait "$parent"
