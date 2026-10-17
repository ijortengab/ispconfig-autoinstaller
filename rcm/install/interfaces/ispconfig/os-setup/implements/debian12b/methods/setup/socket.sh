#!/bin/bash

rcm-plugin extends --plugin-parent-name=debian12 "$@"

rcm-plugin run-parent-method "$@"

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

    # use-trait utamanya digunakan untuk me-load function-function yang
    # digunakan bersama-sama.
    rcm-plugin use-trait --interface=ispconfig/os-setup --plugin-name=base --method=setup-downloading

    rcm-plugin use-trait --interface=ispconfig/os-setup --plugin-name=debian12 --method=setup-modify

    modify-file-debian12

    rcm-plugin use-trait --interface=ispconfig/os-setup --plugin-name=base --method=setup

fi

rcm-plugin use-trait --interface=ispconfig/os-setup --plugin-name=base --method=setup-finishing
