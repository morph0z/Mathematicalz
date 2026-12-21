#!/bin/bash

options=(
'[1] Set equation'
'[2] Remove equation'
'[3] Navigate table'

'[q] Exit'
)

declare -ix offset=0

create_table () {
    table=()

    declare -i load_amount=10
    table+=("___________")
    table+=("| x   |   y |")
    for ((x=$offset; x<$(( $load_amount + $offset )); x++)); do
        exq=$functions
        exp=$(echo "${exq//x/($x)}")
        y_val=$(awk "BEGIN {print $exp}")
        table+=("$x   |   $y_val")
    done
    table+=("|___________|")

    for row in "${table[@]}"; do
        set_padding_amount "$row"
        echo -e "$padding$row"
    done
}; export -f create_table

while true; do
    clear

    echo

    echo "y = $functions"
    create_page_break

    create_table

    create_page_break

    
    for choice in "${options[@]}"; do
        set_padding_amount "$choice"
        echo "$padding$choice"
    done


    read -n 1 -p "Input: " opt

    case $opt in
        1)
            echo
            read -e -p "Function: " tab_function
            functions=$tab_function
        ;;
        2)functions='';;
        3)./modes/navigate_table.sh; break;;
        'q')break;;
    esac
done

./mathematicalz.sh
exit