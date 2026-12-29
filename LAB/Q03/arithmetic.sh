#!/bin/bash
read -p "Enter two numbers: " a b
echo
echo "a = $a, b = $b"
echo "Sum        = $((a + b))"
echo "Difference = $((a - b))"
echo "Product    = $((a * b))"
echo "Quotient   = $((a / b))"
echo "Remainder  = $((a % b))"
