#!/bin/bash

# Dependency.
[ -n "$RCM_PHP_VERSION" ] || { red "Unable to proceed, variable \$RCM_PHP_VERSION is empty."; x; }

use ijortengab/ispconfig-autoinstaller create-file-debian12
use ijortengab/ispconfig-autoinstaller edit-install-lib-debian12

create-file-debian12 "$RCM_PHP_VERSION"
edit-install-lib-debian12
