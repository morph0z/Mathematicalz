#!/bin/bash

clear

source ./utils/text_utils.sh

unit_type_options=(
'[1] Length'
'[2] Mass'
'[3] Time'
'[4] Temperature'
'[q] Exit'
)

while true; do
    clear
    create_page_break

    echo
    echo
    for option in "${unit_type_options[@]}"; do
        set_padding_amount "$option"
        echo "$padding$option"
    done

    create_page_break

    read -n 1 -p "Input: " opt

    case $opt in
        '1')./modes/length_conversions.sh;;
        '2')./modes/mass_conversions.sh;;
        '3')./modes/time_conversions.sh;;
        '4')./modes/temperature_conversions.sh;;
        'q')exit;;
    esac

done