#!/bin/bash

rcm-plugin run-static-method "$@" --interface=mail-filtering

INDENT+="$RCM_INDENT" \
rcm spamassassin init \
    ; [ ! $? -eq 0 ] && x
