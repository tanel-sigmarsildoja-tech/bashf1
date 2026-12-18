#!/bin/bash

generate_lottery_numbers() {
    local file_path="$1"
    local drawn=0

    echo "Loosin võidunumbrid..."
    while [ "$drawn" -lt 5 ]; do
        local rand_num=$(( RANDOM % 50 + 1 ))
        if ! grep -Fxq "$rand_num" "$file_path"; then
            echo "$rand_num" >> "$file_path"
            drawn=$((drawn + 1))
        fi
    done
}
