#!/bin/bash
clear


functions="$functions"

nav_options=(
'[1] Backwards x 1 unit'
'[2] Forwards x 1 unit'
'[a] Backwards x 10 units'
'[s] Forwards x 10 units'
'[z] Backwards x 50 units'
'[x] Forwards x 50 units'
''
'[o] Down y 1 unit'
'[p] Up y 1 unit'
'[l] Down y 10 units'
'[;] Up y 10 units'
'[,] Down y 50 units'
'[.] Up y 50 units'
''
'[r] Reset'
'[q] Exit'
)


while true; do
    clear
    echo "y = $functions"
    create_page_break

    graph_grid

    create_page_break

    for choice in "${nav_options[@]}"; do
        set_padding_amount "$choice"
        echo "$padding$choice"
    done

    read -n 1 -p "Input: " opt

    case $opt in
        '1')x_offset=$(( $x_offset - 1 ));;
        '2')x_offset=$(( $x_offset + 1 ));;
        'a')x_offset=$(( $x_offset - 10 ));;
        's')x_offset=$(( $x_offset + 10 ));;
        'z')x_offset=$(( $x_offset - 50 ));;
        'x')x_offset=$(( $x_offset + 50 ));;

        'o')y_offset=$(( $y_offset - 1 ));;
        'p')y_offset=$(( $y_offset + 1 ));;
        'l')y_offset=$(( $y_offset - 10 ));;
        ';')y_offset=$(( $y_offset + 10 ));;
        ',')y_offset=$(( $y_offset - 50 ));;
        '.')y_offset=$(( $x_offset + 50 ));;

        'r')x_offset=0; y_offset=0;;
        'q')break;;
    esac

    if [[ $x_offset -le -74 ]]; then x_offset=-74; fi
    if [[ $x_offset -ge 74 ]]; then x_offset=74; fi

    if [[ $y_offset -le -74 ]]; then y_offset=-74; fi
    if [[ $y_offset -ge 74 ]]; then y_offset=74; fi

done


./modes/graphing_calc.sh
exit