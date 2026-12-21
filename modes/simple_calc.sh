#!/bin/bash

source ./utils/text_utils.sh

options=(
'[7][8][9]  [+][x] [)]'
'[4][5][6]  [-][/] [(]'
'[1][2][3]  [=][.] '
'[  0  ]    [ c ]'

'[q] Exit'
)
opt_width="${options[0]}"

expression=''

while true; do
    clear

    top_half=''

    create_page_break
    echo
    echo
    echo
    set_padding_amount $expression
    echo "$padding$expression"
    echo

    create_page_break

    echo

    set_padding_amount "$opt_width"
    echo

    for option in "${options[@]}"; do echo "$padding$option"; done

    echo

    info='Delete with the "," key'
    set_padding_amount $info
    echo "$padding$info"

    create_page_break

    read -n 1 -p "Input: " opt

    case $opt in
        #Numbers
            0)expression+='0';;
            1)expression+='1';;
            2)expression+='2';;
            3)expression+='3';;
            4)expression+='4';;
            5)expression+='5';;
            6)expression+='6';;
            7)expression+='7';;
            8)expression+='8';;
            9)expression+='9';;

        #Operators
            '+')expression+='+';;
            '-')expression+='-';;
            'x'|'*')expression+='*';;
            '/')expression+='/';;
            '='|'')expression=$(awk "BEGIN {print $expression}");;

        #Extra
            ',')
                declare -i expres_size_reduce=$(( ${#expression} - 1 ))
                if [[ ! $expres_size_reduce -lt 0 ]]; then expression="${expression:0:expres_size_reduce}"; fi
            ;;
            '.')
                contains_decimal=false

                for ((i=0; i<${#expression}; i++)); do
                    if [[ "${expression:i:1}" == '.' ]]; then contains_decimal=true; fi
                done

                if [[ $contains_decimal == false ]]; then expression+='.'; fi
            ;;
            'c')expression='';;
            ')')expression+=')';;
            '(')expression+='(';;

            'q')break;;
    esac
done

./mathematicalz.sh
exit