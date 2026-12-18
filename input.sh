#!/bin/bash

read_player() {
    local name
    read -r -p "Sisesta oma nimi: " name
    if [ -z "$name" ]; then
        name="Unknown"
    fi
    player_name="$name"
    echo "Tere, $player_name! Alustame."
    echo ""
}

validate_number() {
    local input="$1"
    local file_path="$2"

    if [ -z "$input" ]; then
        echo "Viga: sisend ei tohi olla tühi. Proovi uuesti."
        return 1
    fi

    if ! [[ "$input" =~ ^[0-9]+$ ]]; then
        echo "Viga: palun sisesta korrektne täisarv."
        return 1
    fi

    if [ "$input" -lt 1 ] || [ "$input" -gt 50 ]; then
        echo "Viga: number peab olema vahemikus 1 kuni 50."
        return 1
    fi

    if grep -Fxq "$input" "$file_path"; then
        echo "Viga: number $input on juba valitud. Vali teine number."
        return 1
    fi

    return 0
}

read_player_numbers() {
    local file_path="$1"
    local count=0

    while [ "$count" -lt 5 ]; do
        local num_index=$((count + 1))
        local input
        read -r -p "Sisesta number #$num_index: " input

        if validate_number "$input" "$file_path"; then
            echo "$input" >> "$file_path"
            count=$((count + 1))
        fi
    done
    echo ""
}
