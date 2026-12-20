#!/bin/bash
declare -ix horizontal_units=$(tput cols)
declare -ix horizontal_middle=$(( $horizontal_units / 2 ))

declare -ix vertical_units=$(tput lines)
declare -ix vertical_middle=$(( $vertical_units / 2 ))

update_term_size () {

    horizontal_units=$(tput cols)
    horizontal_middle=$(( $horizontal_units / 2 ))

    vertical_units=$(tput lines)
    vertical_middle=$(( $vertical_units / 2 ))

}; export -f update_term_size

create_page_break () {
    for ((i=0; i<$horizontal_units; i++)); do echo -n "_"; done 
}; export -f create_page_break

set_padding_amount () {
    export padding=''

    text="$1"
    declare -i text_len="${#text}"
    text_len=$(( $text_len / 2 ))

    declare -i loop_for=$(( $horizontal_middle - $text_len ))
    if [[ $loop_for -lt 0 ]]; then loop_for=0; fi
    for ((i=0; i<$loop_for; i++)); do padding+=' '; done
}; export -f set_padding_amount
