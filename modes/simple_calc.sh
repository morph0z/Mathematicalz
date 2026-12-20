#!/bin/bash

options=(
'[7][8][9]  [+][x]'
'[4][5][6]  [-][/]'
'[1][2][3]  [ = ]'
'[  0  ]'
)
opt_width='[7][8][9]  [+][x]'

expression=''

while true; do
    clear

    top_half=''

    set_padding_amount $expression
    echo "$padding$expression"
    echo

    create_page_break

    set_padding_amount $opt_width

    for option in "${options[@]}"; do echo "$padding$option"; done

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
            '/')expression+='÷';;
            '='|'')expression=$(( $expression ));;

        #Extra
            

    esac
done