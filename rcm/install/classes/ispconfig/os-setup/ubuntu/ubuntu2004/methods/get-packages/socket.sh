#!/bin/bash

# Catatan.
# Variable $section didapat dari --argument.

use ijortengab/rcm rcm-object

rcm-object run-parent-method "$@"

if [ "$section" == mail ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigUbuntu2004OS.inc.php
    # Commit:
    # Line: 57, 60.
    # Method: getPackagesToInstall().
    # + p7zip
    # + p7zip-full
    # + unrar-free
    # + lrzip
    RCM_PACKAGES+=('p7zip')
    RCM_PACKAGES+=('p7zip-full')
    RCM_PACKAGES+=('unrar-free')
    RCM_PACKAGES+=('lrzip')
fi

if [ "$section" == base ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigUbuntu2004OS.inc.php
    # Commit:
    # Line: 63, 70.
    # Method: runPerfectSetup(), getPackagesToInstall().
    # + php-pear
    # + php-memcache
    # + php-imagick
    # + mcrypt
    # + imagemagick
    # + libruby
    # + memcached
    # + php-apcu
    RCM_PACKAGES+=('php-pear')
    RCM_PACKAGES+=('php-memcache')
    RCM_PACKAGES+=('php-imagick')
    RCM_PACKAGES+=('mcrypt')
    RCM_PACKAGES+=('imagemagick')
    RCM_PACKAGES+=('libruby')
    RCM_PACKAGES+=('memcached')
    RCM_PACKAGES+=('php-apcu')
    # @todo, how about jailkit?
fi
