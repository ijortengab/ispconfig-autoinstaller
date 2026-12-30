#!/bin/bash

# Catatan.
# Variable $section didapat dari --argument.

use ijortengab/rcm rcm-object
use ijortengab/bash array-remove

rcm-object run-parent-method "$@"

if [ "$section" == stats ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigUbuntu2604OS.inc.php
    # Commit:
    # Line: 49.
    # Method: getPackagesToInstall().
    # - webalizer

    # code RCM_PACKAGES=@
    array-remove "webalizer" RCM_PACKAGES[@]
    RCM_PACKAGES=("${_return_array[@]}"); unset _return_array
    # code RCM_PACKAGES=@
fi
