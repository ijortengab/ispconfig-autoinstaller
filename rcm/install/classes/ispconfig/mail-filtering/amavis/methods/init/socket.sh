#!/bin/bash

use ijortengab/rcm rcm-object

rcm-object run-parent-method "$@"

INDENT+="$RCM_INDENT" \
rcm spamassassin init \
    ; [ ! $? -eq 0 ] && x
