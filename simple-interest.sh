#!/usr/bin/env bash
# Calculate simple interest using principal, annual rate, and time in years.
read -r -p "Enter principal amount: " p
read -r -p "Enter rate of interest (%): " r
read -r -p "Enter time period (years): " t
for value in "$p" "$r" "$t"; do
    if ! [[ $value =~ ^[0-9]+([.][0-9]+)?$ ]]; then
        echo "Please enter non-negative numeric values." >&2
        exit 1
    fi
done
si=$(awk -v p="$p" -v r="$r" -v t="$t" 'BEGIN { printf "%.2f", p*r*t/100 }')
echo "Simple interest is: $si"
