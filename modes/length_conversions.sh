#!/bin/bash

clear

source ./utils/text_utils.sh

declare -i numb=0
read -p "Amount: " numb

select_first_unit=(
    '[1] femtometers'
    '[2] picometers'
    '[3] nanometers'
    '[4] micrometers'
    '[5] millimeters'
    '[6] centimeters'
    '[7] decimeters'
    '[8] meters'
    '[9] decameters'
    '[a] hectometers'
    '[b] kilometers'

    '[q] Exit'
)

unit1=
unit_size=

unit_order=(
    0.000000000000001
    0.000000000001 
    0.000000001
    0.000001
    0.001
    0.01
    0.1 
    1
    10
    100
    1000
)

unit_suffix=(
    fm
    pm
    nm
    μm
    mm
    cm
    dm
    m
    dam
    hm
    km
)

unit_full_name=(
    femtometers
    picometers
    nanometers
    micrometers
    millimeters
    centimeters
    decimeters
    meters
    decameters
    hectometers
    kilometers
)

declare -i index=0

declare -i loops=0

value=
while true; do
    clear


    echo $numb meters
    create_page_break

    echo
    echo

    set_padding_amount "$unit1"
    echo "$padding$unit1"
    echo
    for option in "${select_first_unit[@]}"; do
        set_padding_amount "$option"
        echo "$padding$option"
    done

    create_page_break

    if [[ $loops -gt 0 ]]; then break; fi

    read -n 1 -p "Input: " opt

    case $opt in
        '1')unit1=femtometers;;
        '2')unit1=picometers;;
        '3')unit1=nanometers;;
        '4')unit1=micrometers;;
        '5')unit1=millimeters;;
        '6')unit1=centimeters;;
        '7')unit1=decimeters;;
        '8')unit1=meters;;
        '9')unit1=decameters;;
        'a')unit1=hectometers;;
        'b')unit1=kilometers;;

        'q')exit;;
    esac


    case $unit1 in
        'femtometers')value="$(awk "BEGIN {print $numb / ${unit_order[0]}}") ${unit_suffix[0]}"
            index=0;;
        'picometers')value="$(awk "BEGIN {print $numb / ${unit_order[1]}}") ${unit_suffix[1]}"
            index=1;;
        'nanometers')value="$(awk "BEGIN {print $numb / ${unit_order[2]}}") ${unit_suffix[2]}"
            index=2;;
        'micrometers')value="$(awk "BEGIN {print $numb / ${unit_order[3]}}") ${unit_suffix[3]}"
            index=3;;
        'millimeters')value="$(awk "BEGIN {print $numb / ${unit_order[4]}}") ${unit_suffix[4]}"
            index=4;;
        'centimeters')value="$(awk "BEGIN {print $numb / ${unit_order[5]}}") ${unit_suffix[5]}"
            index=5;;
        'decimeters')value="$(awk "BEGIN {print $numb / ${unit_order[6]}}") ${unit_suffix[6]}"
            index=6;;
        'meters')value="$(awk "BEGIN {print $numb / ${unit_order[7]}}") ${unit_suffix[7]}"
            index=7;;
        'decameters')value="$(awk "BEGIN {print $numb / ${unit_order[8]}}") ${unit_suffix[8]}"
            index=8;;
        'hectometers')value="$(awk "BEGIN {print $numb / ${unit_order[9]}}") ${unit_suffix[9]}"
            index=9;;
        'kilometers')value="$(awk "BEGIN {print $numb / ${unit_order[10]}}") ${unit_suffix[10]}"
            index=10;;
    esac

    create_page_break

    loops+=1
done



select_second_unit=(
    '[1] Decrease unit'
    '[2] Increase unit'

    '[q] Exit'
)

while true; do
    clear
    create_page_break

    echo
    echo

    set_padding_amount "$value"
    echo "$padding$value"
    echo 

    info1='Convert to:'
    set_padding_amount "$info1"
    echo "$padding$info1"

    echo

    info2="${unit_full_name[index]}"
    set_padding_amount "$info2"
    echo "$padding$info2"

    set_padding_amount "$unit2"
    echo "$padding$unit2"
    echo
    for option in "${select_second_unit[@]}"; do
        set_padding_amount "$option"
        echo "$padding$option"
    done

    create_page_break

    read -n 1 -p "Input: " opt

    case $opt in
        '1')
            if [[ ! $index -eq 0 ]]; then index=$(( $index - 1 ))
                value="$(awk "BEGIN {print $numb / ${unit_order[index]}}") ${unit_suffix[index]}"
            else index=0; fi
        ;;
        '2')
            if [[ ! $index -eq $(( ${#unit_order[@]} - 1 )) ]]; then index+=1
                value="$(awk "BEGIN {print $numb / ${unit_order[index]}}") ${unit_suffix[index]}"
            else index=$(( ${#unit_order[@]} - 1 )); fi
        ;;

        'q')exit;;
    esac

    create_page_break

done