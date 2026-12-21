#!/bin/bash
clear

source ./utils/text_utils.sh

options=(
'[1] Set equation'
'[2] Remove equation'
'[3] Navigate graph'

'[q] Exit'
)

declare -ix x_offset=0
declare -ix y_offset=0

export CYAN=$(tput setaf 6)
export BLACK=$(tput setaf 0)
export RESET=$(tput sgr0)

graph_grid () {
    grid=''

    declare -i hight=50
    declare -i width=120

    for ((y=$(( $(( $hight / 2 )) + $y_offset  )); y>=$(( $(( $hight / -2 )) + $y_offset )); y--)); do
        for ((x=$(( $(( $width / -2 )) + $x_offset )); x<=$(( $(( $width / 2 )) + $x_offset )); x++)); do
            #echo X: $x
            #for func in ${#functions[@]}; do

            #done
            if [[ ! -z $functions ]]; then
                #echo yo
                exq=$functions
                #replace_char "$exq" exq $x
                #exp=
                exp=$(echo "${exq//x/($x)}")
                
                #y_val=
                y_val=$(awk "BEGIN {print $exp}")
                y_val=${y_val%.*}
                #echo "X: $x | y_val: $y_val"
            fi
            
            if [[ $x -eq $(( $(( $width / -2 )) + $x_offset )) && ${#y} -eq 1 ]]; then grid+="[  $y]"
            elif [[ $x -eq $(( $(( $width / -2 )) + $x_offset )) && ${#y} -eq 2 ]]; then grid+="[ $y]"
            elif [[ $x -eq $(( $(( $width / -2 )) + $x_offset )) && ${#y} -eq 3 ]]; then grid+="[$y]"; fi

            if [[ $x -eq 0 || $y -eq 0 ]]; then grid+="X"
            elif [[ $y -eq $y_val ]]; then grid+="${CYAN}M${RESET}"
            else grid+="${BLACK}X${RESET}"; fi
        done
        grid+="\n"
    done

    grid+="   "
    for ((x=$(( $(( $width / -2 )) + $x_offset )); x<=$(( $(( $width / 2 )) + $x_offset )); x++)); do
        if [[ ${#x} -eq 1 ]]; then grid+="$x"
        else grid+=" "; fi
    done
    echo -e "$grid"
}; export -f graph_grid


while true; do
    clear

    echo
    info1="- Only Use \"*\" for multiplication, it won't work otherwise. -"
    set_padding_amount "$info1"
    echo "$padding$info1"
    echo

    echo "y = $functions"
    create_page_break

    graph_grid

    create_page_break

    
    for choice in "${options[@]}"; do
        set_padding_amount "$choice"
        echo "$padding$choice"
    done


    read -n 1 -p "Input: " opt

    case $opt in
        1)
            echo
            read -e -p "Function: " graph_function
            functions=$graph_function
        ;;
        2)functions='';;
        3)./modes/navigate_graph.sh; break;;
        'q')break;;
    esac
done

./mathematicalz.sh
exit