#!/bin/bash

clear

source ./utils/text_utils.sh

declare -i numb=0
read -p "Amount: " numb

select_first_unit=(
    '[1] milliseconds'
    '[2] seconds'
    '[3] minuites'
    '[4] hours'
    '[5] days'
    '[6] weeks'
    '[7] months'
    '[8] years'

    '[q] Exit'
)

unit1=
unit_size=

unit_order=(
    1000
    1 
    0.0166666667
    0.0002777778
    0.0000115741
    0.0000016534
    3.802570537E-7
    3.168808781E-8
)

unit_suffix=(
    ms
    s
    minuites
    hours
    days
    weeks
    months
    years
)

unit_full_name=(
    'milliseconds'
    'seconds'
    'minuites'
    'hours'
    'days'
    'weeks'
    'months'
    'years'
)

declare -i index=0

declare -i loops=0

value=
while true; do
    clear


    echo $numb seconds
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
        '1')unit1=milliseconds;;
        '2')unit1=seconds;;
        '3')unit1=minuites;;
        '4')unit1=hours;;
        '5')unit1=days;;
        '6')unit1=weeks;;
        '7')unit1=months;;
        '8')unit1=years;;

        'q')exit;;
    esac


    case $unit1 in
        'milliseconds')value="$(awk "BEGIN {print $numb * ${unit_order[0]}}") ${unit_suffix[0]}"
            index=0;;
        'seconds')value="$(awk "BEGIN {print $numb * ${unit_order[1]}}") ${unit_suffix[1]}"
            index=1;;
        'minuites')value="$(awk "BEGIN {print $numb * ${unit_order[2]}}") ${unit_suffix[2]}"
            index=2;;
        'hours')value="$(awk "BEGIN {print $numb * ${unit_order[3]}}") ${unit_suffix[3]}"
            index=3;;
        'days')value="$(awk "BEGIN {print $numb * ${unit_order[4]}}") ${unit_suffix[4]}"
            index=4;;
        'weeks')value="$(awk "BEGIN {print $numb * ${unit_order[5]}}") ${unit_suffix[5]}"
            index=5;;
        'months')value="$(awk "BEGIN {print $numb * ${unit_order[6]}}") ${unit_suffix[6]}"
            index=6;;
        'years')value="$(awk "BEGIN {print $numb * ${unit_order[7]}}") ${unit_suffix[7]}"
            index=7;;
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
                value="$(awk "BEGIN {print $numb * ${unit_order[index]}}") ${unit_suffix[index]}"
            else index=0; fi
        ;;
        '2')
            if [[ ! $index -eq $(( ${#unit_order[@]} - 1 )) ]]; then index+=1
                value="$(awk "BEGIN {print $numb * ${unit_order[index]}}") ${unit_suffix[index]}"
            else index=$(( ${#unit_order[@]} - 1 )); fi
        ;;

        'q')exit;;
    esac

    create_page_break

done