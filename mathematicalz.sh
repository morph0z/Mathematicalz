#!/bin/bash

clear

source ./utils/text_utils.sh

export functions=

declare title="
#     #
##   ##   ##   ##### #    # ###### #    #   ##   ##### #  ####    ##   #      ######
# # # #  #  #    #   #    # #      ##  ##  #  #    #   # #    #  #  #  #          #
#  #  # #    #   #   ###### #####  # ## # #    #   #   # #      #    # #         #
#     # ######   #   #    # #      #    # ######   #   # #      ###### #        #
#     # #    #   #   #    # #      #    # #    #   #   # #    # #    # #       #
#     # #    #   #   #    # ###### #    # #    #   #   #  ####  #    # ###### ######
"

title_forehead='##   ##   ##   ##### #    # ###### #    #   ##   ##### #  ####    ##   #      ######'
set_padding_amount "$title_forehead"

declare title="
$padding#     #
$padding##   ##   ##   ##### #    # ###### #    #   ##   ##### #  ####    ##   #      ######
$padding# # # #  #  #    #   #    # #      ##  ##  #  #    #   # #    #  #  #  #          #
$padding#  #  # #    #   #   ###### #####  # ## # #    #   #   # #      #    # #         #
$padding#     # ######   #   #    # #      #    # ######   #   # #      ###### #        #
$padding#     # #    #   #   #    # #      #    # #    #   #   # #    # #    # #       #
$padding#     # #    #   #   #    # ###### #    # #    #   #   #  ####  #    # ###### ######
"


option_list=(
'[1] Simple Calculator'
'[2] Scientific Calculator'
'[3] Graphing Calculator'
'[4] Function Table'
'[5] Logical Expressions'
'[6] Unit Conversion'
'[q] Exit'
)


while true; do
    clear
    update_term_size
    echo "$title" 

    create_page_break
    echo

    for choice in "${option_list[@]}"; do
        set_padding_amount "$choice"
        echo "$padding$choice"
    done

    create_page_break

    read -n 1 -p "Option: " opt

    case $opt in
        1)./modes/simple_calc.sh;;
        2)./modes/scientific_calc.sh;;
        3)./modes/graphing_calc.sh;;
        4)./modes/function_table.sh;;
        5)./modes/logic_calc.sh;;
        6)./modes/unit_conversion.sh;;
        'q')break; exit;;
    esac
done