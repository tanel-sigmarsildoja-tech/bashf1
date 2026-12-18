#!/bin/bash
#muudetud, funktsioonidega
PLAYER_FILE="player_numbers.txt"
LOTTERY_FILE="lottery_numbers.txt"
RESULTS_FILE="results.txt"

show_header() {
    echo "========================================"
    echo "               LOTOMÄNG                 "
    echo "========================================"
    echo "Vali 5 erinevat numbrit vahemikust 1–50."
    echo ""
}

clear_files() {
    > "$PLAYER_FILE"
    > "$LOTTERY_FILE"
}

read_player() {
    read -r -p "Sisesta oma nimi: " player_name
    if [ -z "$player_name" ]; then
        player_name="Unknown"
    fi
    echo "Tere, $player_name! Alustame."
    echo ""
}

read_player_numbers() {
    local count=0
    while [ "$count" -lt 5 ]; do
        local num_index=$((count + 1))
        local input
        read -r -p "Sisesta number #$num_index: " input

        if [ -z "$input" ]; then
            echo "Viga: sisend ei tohi olla tühi. Proovi uuesti."
            continue
        fi

        if ! [[ "$input" =~ ^[0-9]+$ ]]; then
            echo "Viga: palun sisesta korrektne täisarv."
            continue
        fi

        if [ "$input" -lt 1 ] || [ "$input" -gt 50 ]; then
            echo "Viga: number peab olema vahemikus 1 kuni 50."
            continue
        fi

        if grep -Fxq "$input" "$PLAYER_FILE"; then
            echo "Viga: number $input on juba valitud. Vali teine number."
            continue
        fi

        echo "$input" >> "$PLAYER_FILE"
        count=$((count + 1))
    done
}

show_player_numbers() {
    echo ""
    echo "Sinu valitud numbrid:"
    while read -r p_num; do
        echo -n "$p_num "
    done < "$PLAYER_FILE"
    echo ""
    echo ""
}

generate_lottery_numbers() {
    echo "Loosin võidunumbrid..."
    local drawn=0
    while [ "$drawn" -lt 5 ]; do
        local rand_num=$(( RANDOM % 50 + 1 ))
        if ! grep -Fxq "$rand_num" "$LOTTERY_FILE"; then
            echo "$rand_num" >> "$LOTTERY_FILE"
            drawn=$((drawn + 1))
        fi
    done
}

show_lottery_numbers() {
    echo "Loositud võidunumbrid:"
    while read -r l_num; do
        echo -n "$l_num "
    done < "$LOTTERY_FILE"
    echo ""
    echo ""
}

check_matches() {
    matches=0
    while read -r p_num; do
        echo "Kontrollin numbrit $p_num..."
        if grep -Fxq "$p_num" "$LOTTERY_FILE"; then
            echo "TABAMUS!"
            matches=$((matches + 1))
        else
            echo "Ei tabanud."
        fi
        echo ""
    done < "$PLAYER_FILE"
}

show_result() {
    case "$matches" in
        5) result_msg="JACKPOT!" ;;
        4) result_msg="Väga hea tulemus!" ;;
        3) result_msg="Hea tulemus." ;;
        2) result_msg="Kaks tabamust." ;;
        1) result_msg="Üks tabamus." ;;
        0) result_msg="Seekord tabamusi ei olnud." ;;
    esac

    echo "Mängija: $player_name"
    echo "Tabamusi: $matches / 5"
    echo "Tulemus: $result_msg"
}

save_result() {
    {
        echo "========================================"
        echo "Date: $(date)"
        echo "Player: $player_name"
        echo "Player numbers:"
        cat "$PLAYER_FILE"
        echo "Lottery numbers:"
        cat "$LOTTERY_FILE"
        echo "Matches: $matches"
        echo "Result: $result_msg"
    } >> "$RESULTS_FILE"
}
