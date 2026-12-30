#!/bin/bash

# Dependency.
[ -n "$RCM_ISPCONFIG_VERSION" ] || { red "Unable to proceed, variable \$RCM_ISPCONFIG_VERSION is empty."; x; }

# Define variables and constants.
ispconfig_version="$RCM_ISPCONFIG_VERSION"

chapter Get ISPConfig
code cd /tmp
cd /tmp
filename="ISPConfig-${ispconfig_version}.tar.gz"
rcm-file isExists "$filename"
if [ -n "$notfound" ];then
    __ Downloading ISPConfig
    code wget https://www.ispconfig.org/downloads/ISPConfig-$ispconfig_version.tar.gz
    url="https://www.ispconfig.org/downloads/ISPConfig-${ispconfig_version}.tar.gz"
    wget -T 3 -t 1 "$url" || wget -4 "$url"
    rcm-file mustExists "$filename"
else
    __ Use downloaded ISPConfig.
fi
rcm-file terminateIfNotExists "$filename"
path=/tmp/ispconfig3_install/install/install.php
code path=$
rcm-file isExists "$path"
if [ -n "$notfound" ];then
    __ Extracting downloaded ISPConfig
    tar xfz ISPConfig-$ispconfig_version.tar.gz
    rcm-file mustExists "$path"
fi
rcm-file terminateIfNotExists "$path"
cd - >/dev/null
____
