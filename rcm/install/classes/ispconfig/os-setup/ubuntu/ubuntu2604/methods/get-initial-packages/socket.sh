#!/bin/bash

# Catatan.
# Variable $section didapat dari --argument.

use ijortengab/rcm rcm-object
use ijortengab/bash in-array
use ijortengab/bash array-remove

rcm-object run-parent-method "$@"

if in-array 'ntp' RCM_PACKAGES[@];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigUbuntu2604OS.inc.php
    # Commit:
    # Line: 54, 57.
    # Method: getInitialPackages().
    # - ntp
    # - ntpsec
    array-remove 'ntp' RCM_PACKAGES[@]
    RCM_PACKAGES=("${_return_array[@]}"); unset _return_array
    RCM_PACKAGES+=('ntpsec')
fi
