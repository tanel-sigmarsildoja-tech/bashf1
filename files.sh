#!/bin/bash

clear_files() {
    local player_file="$1"
    local lottery_file="$2"

    > "$player_file"
    > "$lottery_file"
}

show_numbers_from_file() {
    local title="$1"
    local file_path="$2"

    echo "$title"
    local num
    while read -r num; do
        echo -n "$num "
    done < "$file_path"
    echo ""
    echo ""
}
