#!/bin/bash

use ijortengab/rcm rcm-object

rcm-object run-method "$@" --method=setup-starting

rcm-object run-method "$@" --method=setup-started

# Source: ISPConfigDebianOS::runPerfectSetup()
chapter Mengecek existing ISPConfig.
path=/usr/local/ispconfig/server/lib/config.inc.php
code path=$
do_install=
if [ -f "$path" ]; then
    __ File '`'$path'`' found.
    __ The server already has ISPConfig installed.;
else
    __ File '`'$path'`' not found.;
    __ Installation is continue.
    do_install=1
fi
____

if [ -n "$do_install" ];then

    code RCM_PHP_VERSION=$
    code RCM_ISPCONFIG_VERSION=$

    rcm-object run-method "$@" --method=setup-downloading

    rcm-object run-method "$@" --method=setup-downloaded

    rcm-object run-method "$@" --method=setup-installing

    rcm-object run-method "$@" --method=setup-installed

fi

rcm-object run-method "$@" --method=setup-finishing

rcm-object run-method "$@" --method=setup-finished
