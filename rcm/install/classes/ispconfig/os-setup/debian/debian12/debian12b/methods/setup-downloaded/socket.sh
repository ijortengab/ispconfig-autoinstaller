#!/bin/bash

# Dependency.
[ -n "$RCM_PHP_VERSION" ] || { red "Unable to proceed, variable \$RCM_PHP_VERSION is empty."; x; }

use ijortengab/ispconfig-autoinstaller modify-file-debian12

modify-file-debian12 "$RCM_PHP_VERSION"
