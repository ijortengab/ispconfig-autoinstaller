#!/bin/bash

# Catatan.
# Variable $section didapat dari --argument.

use ijortengab/rcm rcm-object
use ijortengab/bash array-remove

rcm-object run-parent-method "$@"

if [ "$section" == first ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigDebian10OS.inc.php
    # Commit: 249b7c2
    # Line: 32, 35.
    # Method: getPackagesToInstall().
    # - getmail4
    # + getmail

    # code RCM_PACKAGES=@
    array-remove "getmail4" RCM_PACKAGES[@]
    RCM_PACKAGES=("${_return_array[@]}"); unset _return_array
    RCM_PACKAGES+=('getmail')
    # code RCM_PACKAGES=@
fi

if [ "$section" == mail ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigDebian10OS.inc.php
    # Commit: 249b7c2
    # Line: 32, 41.
    # Method: getPackagesToInstall().
    # + p7zip
    # + p7zip-full
    # + unrar-free
    # + lrzip
    RCM_PACKAGES+=('p7zip')
    RCM_PACKAGES+=('p7zip-full')
    RCM_PACKAGES+=('unrar-free')
    RCM_PACKAGES+=('lrzip')
fi
