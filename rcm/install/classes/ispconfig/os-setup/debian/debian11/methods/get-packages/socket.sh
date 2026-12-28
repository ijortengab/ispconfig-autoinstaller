#!/bin/bash

# Catatan.
# Variable $section didapat dari --argument.

use ijortengab/rcm rcm-object
use ijortengab/bash array-remove

rcm-object run-parent-method "$@"

if [ "$section" == base ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigDebian11OS.inc.php
    # Commit: 249b7c2
    # Line: 27.
    # Method: getPackagesToInstall().
    # - php-gettext
    array-remove "php-gettext" RCM_PACKAGES[@]
    RCM_PACKAGES=("${_return_array[@]}"); unset _return_array
fi
