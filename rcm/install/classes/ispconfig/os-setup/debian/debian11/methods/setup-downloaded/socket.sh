#!/bin/bash

use ijortengab/ispconfig-autoinstaller modify-file-debian11

# Dependency.
[ -n "$RCM_PHP_VERSION" ] || { red "Unable to proceed, variable \$RCM_PHP_VERSION is empty."; x; }

modify-file-debian11 "$RCM_PHP_VERSION"
