#!/bin/bash

# Catatan.
# Variable $section didapat dari --argument.

use ijortengab/rcm rcm-object
use ijortengab/bash array-remove
use ijortengab/bash array-diff

rcm-object run-parent-method "$@"

if [ "$section" == first ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigDebian12OS.inc.php
    # Commit: 249b7c2
    # Line: 24, 27.
    # Method: getPackagesToInstall().
    # - getmail
    # + getmail6
    # + rsyslog

    # code RCM_PACKAGES=@
    array-remove "getmail" RCM_PACKAGES[@]
    RCM_PACKAGES=("${_return_array[@]}"); unset _return_array
    RCM_PACKAGES+=('getmail6')
    RCM_PACKAGES+=('rsyslog')
    # code RCM_PACKAGES=@
fi

if [ "$section" == base ];then
    RCM_PACKAGES_REMOVED=()
    RCM_PACKAGES_REMOVED+=('php-memcache') # Diambil alih oleh: `rcm php init`.
    RCM_PACKAGES_REMOVED+=('php-imagick') # Diambil alih oleh: `rcm php init`.
    RCM_PACKAGES_REMOVED+=('php-apcu') # Diambil alih oleh: `rcm php init`.
    array-diff RCM_PACKAGES[@] RCM_PACKAGES_REMOVED[@]
    RCM_PACKAGES=("${_return_array[@]}"); unset _return_array
fi
