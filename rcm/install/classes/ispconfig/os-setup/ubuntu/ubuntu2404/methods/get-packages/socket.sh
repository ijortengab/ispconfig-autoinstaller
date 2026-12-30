#!/bin/bash

# Catatan.
# Variable $section didapat dari --argument.

use ijortengab/rcm rcm-object

rcm-object run-parent-method "$@"

if [ "$section" == first ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigUbuntu2404OS.inc.php
    # Commit:
    # Line: 49.
    # Method: getPackagesToInstall().
    # + rsyslog

    # code RCM_PACKAGES=@
    RCM_PACKAGES+=('rsyslog')
    # code RCM_PACKAGES=@
fi
