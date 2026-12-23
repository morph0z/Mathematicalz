#!/bin/bash

source ./utils/text_utils.sh

options=(
'[t] True'
'[f] False'
'[~] NOT'
'[^] AND'
'[v] OR'
#'[>] XNOR'
#'[<] XOR'
#'[)]'
#'[(]'
'[c] Clear'
'[q] Exit'
)


evaluate_logic () {
    
    local_expression=$1

    proper_name=

    declare -i inc=0
    until [[ $inc -ge $((${#local_expression}+1)) ]]; do
        if [[ "${local_expression:inc:4}" == 'True' ]]; then proper_name+="true"; inc+=4
        elif [[ "${local_expression:inc:4}" == 'Fals'  ]]; then proper_name+="false"; inc+=4
        elif [[ "${local_expression:inc:1}" == '~' ]]; then proper_name+=" ! "; inc+=1
        elif [[ "${local_expression:inc:1}" == '^' ]]; then proper_name+="&&"; inc+=1
        elif [[ "${local_expression:inc:1}" == 'v' ]]; then proper_name+="||"; inc+=1; fi
        #elif [[ "${local_expression:inc:1}" == '⊙' ]]; then proper_name+="!^"; inc+=1
        #elif [[ "${local_expression:inc:1}" == '⊕' ]]; then proper_name+="^"; inc+=1; fi
        #elif [[ "${local_expression:inc:1}" == ')' ]]; then proper_name+=")"; inc+=1
        #elif [[ "${local_expression:inc:1}" == '(' ]]; then proper_name+="("; inc+=1; fi
        inc+=1
    done

    expression="$proper_name"
    if $(eval "$expression"); then expression=true
    else expression=false; fi
    
}

restriction () {

    declare -i add_unit_size=0

    declare -i add_unit_size=${#add_unit}
    check_range=$(( $exp_ind - $add_unit_size ))

    if [[ $check_range -lt 0 ]]; then check_range=0; fi
    if [[ -z $expression ]]; then last_unit_type=''; fi
    if [[ -z $last_unit_type && $unit_type == 'LB' ]]; then log="cant start with LB "
    elif [[ -z $last_unit_type && $unit_type == 'Op' ]]; then log="cant start with Op "
    elif [[ $last_unit_type == 'RB' && $unit_type == 'LB' ]]; then 
        log=" shoulden't be able to close before anything inside"
    elif [[ $unit_type == 'LB' && $start_brac_num -eq 0 ]]; then log="al ready closed bracket "
    elif [[ ! -z $last_unit_type && $unit_type == $last_unit_type ]]; then
        if [[ $unit_type == 'RB' && $last_unit_type == 'RB' ]]; then expression+=" $add_unit"; log="Can put multiple bracets R"; start_brac_num+=1
        elif [[ $unit_type == 'LB' && $last_unit_type == 'LB' ]]; then
            if [[ $unit_type == 'LB' && $last_unit_type == 'RB' ]]; then
                expression+=" $add_unit"; log="Can put multiple bracets L"; start_brac_num=$(( $start_brac_num - 1 ))
            fi
        else log="yo $unit_type -eq $last_unit_type "; fi
    elif [[ ! -z $last_unit_type && $last_unit_type == 'Pref' && $unit_type == 'Op' ]]; then log="cant pref op"
    else 
        if [[ $unit_type == 'RB' ]]; then start_brac_num+=1
        elif [[ $unit_type == 'LB' ]]; then start_brac_num=$(( $start_brac_num - 1 )); fi
        expression+=" $add_unit"; log=none

        case $unit_type in
            'TF')unit_size_amounts+=(5);;
            'Pref')unit_size_amounts+=(2);;
            'Op')unit_size_amounts+=(2);;
            'LB')unit_size_amounts+=(2);;
            'RB')unit_size_amounts+=(2);;
        esac 
    fi
}

expression=''
unit_size_amounts=()

unit_type=
log=
declare -i start_brac_num=0
while true; do
    clear

    top_half=''

    create_page_break
    echo $inc
    echo
    echo
    set_padding_amount "$expression"
    echo "$padding$expression"
    echo

    create_page_break

    echo
    #echo $add_unit_size
    #echo $unit_type
    #echo $last_unit_type
    #echo $log
    #echo newarr: ${new_ray[@]}
    #echo $start_brac_num
    #echo array: ${unit_size_amounts[@]}
    #echo array size: ${#unit_size_amounts[@]}

    echo

    for option in "${options[@]}"; do
        set_padding_amount "$option"
        echo "$padding$option"
    done


    info='Delete with the "," key'
    set_padding_amount $info
    echo "$padding$info"

    create_page_break

    read -n 1 -p "Input: " opt

    exp_ind="${#expression}"

    last_unit_type=$unit_type
    case $opt in
        't')unit_type='TF'; add_unit='True'; restriction;;
        'f')unit_type='TF'; add_unit='Fals'; restriction;;

        '~')unit_type='Pref'; add_unit='~'; restriction;;
        
        '^')unit_type='Op'; add_unit='^'; restriction;;
        'v')unit_type='Op'; add_unit='v'; restriction;;
        #'>')unit_type='Op'; add_unit='⊙'; restriction;;
        #'<')unit_type='Op'; add_unit='⊕'; restriction;;

#        ')')unit_type='LB'; add_unit=')'; restriction;;
#        '(')unit_type='RB'; add_unit='('; restriction;;

        ',')
            #if [[ $unit_size_amounts_size -ne 0 ]]; then
                ray_size=${#unit_size_amounts[@]}
                ray_size=$(( $ray_size - 1 ))

                declare -i expres_size_reduce=$(( ${#expression} - ${unit_size_amounts[ray_size]} ))
                if [[ ! $expres_size_reduce -lt 0 ]]; then expression="${expression:0:expres_size_reduce}"; fi
                
                last_unit_type=''
                unit_type=''
                
                if [[ ${#unit_size_amounts[@]} -eq 1 ]]; then
                    unit_size_amounts=()
                else
                    new_ray=()
                    for ((i=0; i<$(( ${#unit_size_amounts[@]} - 1 )); i++)); do new_ray+=(${unit_size_amounts[i]}); done
                    unit_size_amounts=(${new_ray[@]})
                fi
            #fi
        ;;

        '')evaluate_logic "$expression";;

        'c')
            unit_type=
            last_unit_type=

            expression=
        ;;
        'q')break;;
    esac
done


./mathematicalz.sh
exit