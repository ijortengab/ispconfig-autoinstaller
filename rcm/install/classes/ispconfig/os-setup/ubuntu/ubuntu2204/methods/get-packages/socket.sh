#!/bin/bash

# Catatan.
# Variable $section didapat dari --argument.

use ijortengab/rcm rcm-object
use ijortengab/bash array-remove

rcm-object run-parent-method "$@"

if [ "$section" == first ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigUbuntu2204OS.inc.php
    # Commit:
    # Line: 46, 52.
    # Method: getPackagesToInstall().
    # - getmail4
    # + getmail6

    # code RCM_PACKAGES=@
    array-remove "getmail4" RCM_PACKAGES[@]
    RCM_PACKAGES=("${_return_array[@]}"); unset _return_array
    RCM_PACKAGES+=('getmail6')
    # code RCM_PACKAGES=@
fi
