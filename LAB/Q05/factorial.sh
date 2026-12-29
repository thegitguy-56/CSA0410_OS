#!/bin/bash
factorial() {
    f=1
    for ((i = 2; i <= $1; i++)); do
        f=$((f * i))
    done
    echo $f
}
for n in 3 4 5; do
    echo "Factorial of $n = $(factorial $n)"
done
