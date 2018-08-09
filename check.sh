#!/bin/bash

function check-word {
    grep -sr $2 --color=always "$1" *.md
}
# check-word 'АПИ' '-i'
# check-word 'Allpay'
check-word 'олпей'
# check-word 'СЭД' '-i'
