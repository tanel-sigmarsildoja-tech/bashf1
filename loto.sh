#!/bin/bash

PLAYER_FILE="player_numbers.txt"
LOTTERY_FILE="lottery_numbers.txt"
RESULTS_FILE="results.txt"

# 1. Loome või tühjendame numbrite failid
> "$PLAYER_FILE"
> "$LOTTERY_FILE"

# 2. Küsime mängija nime (tühja sisendi korral Unknown)
read -r -p "Sisesta oma nimi: " player_name
if [ -z "$player_name" ]; then
    player_name="Unknown"
fi

echo "Tere, $player_name! Alustame lotomängu."
echo "Vali 5 erinevat numbrit vahemikust 1 kuni 50."
echo ""

# 3.–6. Mängija numbrite küsimine, valideerimine ja faili salvestamine
count=0
while [ "$count" -lt 5 ]; do
    num_index=$((count + 1))
    read -r -p "Sisesta number #$num_index: " input

    # Kontroll: kas midagi sisestati
    if [ -z "$input" ]; then
        echo "Viga: sisend ei tohi olla tühi. Proovi uuesti."
        continue
    fi

    # Kontroll: kas sisestatud väärtus on täisarv
    if ! [[ "$input" =~ ^[0-9]+$ ]]; then
        echo "Viga: palun sisesta korrektne täisarv."
        continue
    fi

    # Kontroll: kas number on vahemikus 1–50
    if [ "$input" -lt 1 ] || [ "$input" -gt 50 ]; then
        echo "Viga: number peab olema vahemikus 1 kuni 50."
        continue
    fi

    # Kontroll: kas number on juba varem valitud (failist)
    if grep -Fxq "$input" "$PLAYER_FILE"; then
        echo "Viga: number $input on juba valitud. Vali teine number."
        continue
    fi

    # Korrektne number -> salvesta faili
    echo "$input" >> "$PLAYER_FILE"
    count=$((count + 1))
done

# 7. Kuva mängija valitud numbrid
echo ""
echo "Sinu valitud numbrid:"
while read -r p_num; do
    echo -n "$p_num "
done < "$PLAYER_FILE"
echo ""
echo ""

# Loosimine (5 erinevat numbrit vahemikust 1–50 kasutades $RANDOM)
echo "Loosin võidunumbrid..."
drawn=0
while [ "$drawn" -lt 5 ]; do
    rand_num=$(( RANDOM % 50 + 1 ))

    # Kontrolli duplikaati
    if ! grep -Fxq "$rand_num" "$LOTTERY_FILE"; then
        echo "$rand_num" >> "$LOTTERY_FILE"
        drawn=$((drawn + 1))
    fi
done

echo "Loositud võidunumbrid:"
while read -r l_num; do
    echo -n "$l_num "
done < "$LOTTERY_FILE"
echo ""
echo ""

# Tulemuse kontrollimine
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

# Tulemuse hinnang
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

# Tulemuste lisamine faili results.txt (ei tühjendata)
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
