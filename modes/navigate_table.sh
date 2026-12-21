#!/bin/bash
clear

functions="$functions"

nav_options=(
'[1] Down 1 unit'
'[2] Up x 1 unit'
'[a] Down x 10 units'
'[s] Up x 10 units'
'[z] Down x 50 units'
'[x] Up x 50 units'
''
'[r] Reset'
'[q] Exit'
)


while true; do
    clear
    echo "y = $functions"
    create_page_break

    create_table

    create_page_break

    for choice in "${nav_options[@]}"; do
        set_padding_amount "$choice"
        echo "$padding$choice"
    done

    read -n 1 -p "Input: " opt

    case $opt in
        '1')offset=$(( $offset - 1 ));;
        '2')offset=$(( $offset + 1 ));;
        'a')offset=$(( $offset - 10 ));;
        's')offset=$(( $offset + 10 ));;
        'z')offset=$(( $offset - 50 ));;
        'x')offset=$(( $offset + 50 ));;

        'r')offset=0;;
        'q')break;;
    esac
done


./modes/function_table.sh
exit