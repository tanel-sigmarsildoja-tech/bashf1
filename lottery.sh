SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/files.sh"
source "$SCRIPT_DIR/input.sh"
source "$SCRIPT_DIR/lottery_functions.sh"
source "$SCRIPT_DIR/result.sh"

PLAYER_FILE="$SCRIPT_DIR/player_numbers.txt"
LOTTERY_FILE="$SCRIPT_DIR/lottery_numbers.txt"
RESULTS_FILE="$SCRIPT_DIR/results.txt"

show_header() {
    echo "========================================"
    echo "               LOTOMÄNG                 "
    echo "========================================"
    echo "Vali 5 erinevat numbrit vahemikust 1–50."
    echo ""
}
