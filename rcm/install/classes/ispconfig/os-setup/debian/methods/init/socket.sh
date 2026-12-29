#!/bin/bash

use ijortengab/rcm rcm-object
use ijortengab/bash array-diff

rcm-object run-parent-method "$@"

rcm-object run-method "$@" --method=update-repository


chapter Install aplikasi untuk kebutuhan ISPConfig.
____

# Initial.
RCM_PACKAGES=()
rcm-object run-method "$@" --method=get-initial-packages
rcm-object run-method "$@" --method=install-packages

# Section first.
RCM_PACKAGES=()
rcm-object run-method "$@" --method=get-packages --argument=first

# Hapus yang diambil alih oleh plugin.
RCM_PACKAGES_REMOVED=()
RCM_PACKAGES_REMOVED+=('postfix') # Diambil alih oleh: `rcm plugin get-socket mail-server postfix init`.
RCM_PACKAGES_REMOVED+=('postfix-mysql') # Diambil alih oleh: `rcm plugin get-socket postfix/dbms mysql init`.
RCM_PACKAGES_REMOVED+=('mariadb-client') # Diambil alih oleh: `rcm plugin get-socket dbms mariadb init`.
RCM_PACKAGES_REMOVED+=('mariadb-server') # Diambil alih oleh: `rcm plugin get-socket dbms mariadb init`.
# code RCM_PACKAGES=@
array-diff RCM_PACKAGES[@] RCM_PACKAGES_REMOVED[@]
RCM_PACKAGES=("${_return_array[@]}"); unset _return_array

# Install.
rcm-object run-method "$@" --method=install-packages

# Section mail.
RCM_PACKAGES=()
rcm-object run-method "$@" --method=get-packages --argument=mail
rcm-object run-method "$@" --method=install-packages

chapter Install aplikasi yang dibutuhkan oleh '`'rcm ispconfig init'`'.
____

# Section second.
RCM_PACKAGES=()
rcm-object run-method "$@" --method=get-packages --argument=second
rcm-object run-method "$@" --method=install-packages
