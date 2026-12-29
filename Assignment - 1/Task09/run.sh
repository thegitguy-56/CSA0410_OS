#!/bin/bash
set -e
gcc -std=c11 -Wall -Wextra access.c -o access
./access
sed -e 's/0.98, 1, 0.999/0.91, 1, 0.990/' -e 's/0.99, 1, 0.9999/0.90, 1, 0.991/' access.c > sensitivity.c
gcc -std=c11 -Wall -Wextra sensitivity.c -o sensitivity
echo 'Sensitivity run: B raises cache hits; C raises memory hits'
./sensitivity
