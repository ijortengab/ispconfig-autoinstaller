#!/bin/bash

use ijortengab/rcm rcm-object

rcm-object run-static-method --class=os-setup/base --method=adjust-bash

if [ -n "$RCM_OS_TIMEZONE" ];then
    rcm-object run-static-method --class=os-setup/base --method=adjust-timezone
fi
