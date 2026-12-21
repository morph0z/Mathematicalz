#!/bin/bash

source ./utils/text_utils.sh

degs_or_rads='rad'

expression=''
memory=''

while true; do
    clear
    options=(
"( $degs_or_rads )"
'[Sin] [ 7 ][ 8 ][ 9 ]  [ + ][ x ] [ ^ ] [ ) ]'
'[Cos] [ 4 ][ 5 ][ 6 ]  [ - ][ / ] [Sqr] [ ( ]'
'[Tan] [ 1 ][ 2 ][ 3 ]  [ = ][ . ] [Log] [Mod]   '
'      [  0  ]  '
''
'      [MS ][MC ][MR ]  [ c ]'

'[q] Exit'
)
    opt_width="${options[2]}"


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

    info1='- Delete with the "," key. -'
    set_padding_amount "$info1"
    echo "$padding$info1"

    info2='- Press enter after every input. -'
    set_padding_amount "$info2"
    echo "$padding$info2"

    info3='- Type deg for degrees, and rad for radians. -'
    set_padding_amount "$info3"
    echo "$padding$info3"

    create_page_break

    read -n 3 -p "Input: " opt
    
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
            'mod'|'Mod'|'%')expression+='%';;
            '='|'')expression=$(awk "BEGIN {print $expression}");;

        #Trig Functions         
            'deg')degs_or_rads='deg'; expression=''; continue;;
            'rad')degs_or_rads='rad'; expression=''; continue;;

            'Sin'|'sin')
                if [[ $degs_or_rads == 'rad' ]]; then expression+='sin('
                else expression+='((1/57.29578)*sin('; fi
            ;;
            'Cos'|'cos')
                if [[ $degs_or_rads == 'rad' ]]; then expression+='cos('
                else expression+='((1/57.29578)*cos('; fi
            ;;
            'Tan'|'tan')
                if [[ $degs_or_rads == 'rad' ]]; then expression+='tan('
                else expression+='((1/57.29578)*tan('; fi
            ;;

        #Exponents
            '^'|'**')expression+='^';;
            'sqrt'|'sqr')expression+='sqrt(';;
            'log'|'Log')expression+='((1/log(10))*log(';;

        #Extra
            ',')
                declare -i expres_size_reduce=$(( ${#expression} - 1 ))
                if [[ ! $expres_size_reduce -lt 0 ]]; then expression="${expression:0:expres_size_reduce}"; fi
            ;;
            '.')
                contains_decimal=false

                opterator_within=false
                for ((i=0; i<${#expression}; i++)); do
                    case "${expression:i:1}" in
                        '+')opterator_within=true;;
                        '-')opterator_within=true;;
                        '/')opterator_within=true;;
                        '*')opterator_within=true;;
                    esac
                    if [[ "${expression:i:1}" == '.' ]]; then contains_decimal=true; fi
                done

                if [[ $contains_decimal == false || $opterator_within == true ]]; then expression+='.'; fi
            ;;
            'c')expression='';;
            ')')expression+=')';;
            '(')expression+='(';;

        #Memory
            'Ms'|'MS'|'ms')memory=$expression;;
            'Mc'|'MC'|'mc')memory='';;
            'Mr'|'MR'|'mr')expression+=$memory;;

        'q')break;;

        *) if [[ $opt =~ ^[0-9]+$ ]]; then expression+=$opt; fi ;;
    esac
done

./mathematicalz.sh
exit