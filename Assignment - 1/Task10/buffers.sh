#!/bin/bash
set -e
# Reuse the exact counting function, varying only the buffer and input file.
for size in 8 64 4096
do
    sed '/^int main(void)/,$d' ../Task05/count.c |
        sed "s/buf\[64\]/buf[$size]/" > scan.c
    cat >> scan.c <<'C'
int main(int argc, char **argv) {
    if (argc != 2) return 1;
    long lines, bytes;
    long calls = count_file(argv[1], &lines, &bytes);
    if (calls < 0) return 1;
    printf("%ld bytes, %ld reads\n", bytes, calls);
    return 0;
}
C
    gcc -std=c11 -Wall -Wextra scan.c -o scan
    for n in 69 8192 65536
    do
        head -c "$n" /dev/zero > sample.bin
        printf 'buffer %s: ' "$size"
        ./scan sample.bin
        if [ "${TRACE:-0}" = 1 ]; then
            strace -c ./scan sample.bin
        fi
    done
done
