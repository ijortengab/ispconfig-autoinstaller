#!/bin/bash

# Catatan.
# Variable $section didapat dari --argument.

if [ "$section" == first ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigDebianOS.inc.php
    # Commit: 249b7c2
    # Line: 1067, 1068, 158, 159.
    # Method: runPerfectSetup(), getPackagesToInstall().
    RCM_PACKAGES+=('dbconfig-common')
    RCM_PACKAGES+=('postfix')
    RCM_PACKAGES+=('postfix-mysql')
    RCM_PACKAGES+=('mariadb-client')
    RCM_PACKAGES+=('mariadb-server')
    RCM_PACKAGES+=('openssl')
    RCM_PACKAGES+=('getmail4')
    RCM_PACKAGES+=('rkhunter')
    RCM_PACKAGES+=('binutils')
    RCM_PACKAGES+=('sudo')
fi

if [ "$section" == mail ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigDebianOS.inc.php
    # Commit: 249b7c2
    # Line: 1200, 1201, 158, 172.
    # Method: runPerfectSetup(), getPackagesToInstall('mail').
    RCM_PACKAGES+=('update-inetd')
    RCM_PACKAGES+=('dnsutils')
    # RCM_PACKAGES+=('resolvconf') # Terdapat trouble, error resolve dns. @todo cari tahu.
    RCM_PACKAGES+=('clamav')
    RCM_PACKAGES+=('clamav-daemon')
    RCM_PACKAGES+=('zip')
    RCM_PACKAGES+=('unzip')
    RCM_PACKAGES+=('bzip2')
    RCM_PACKAGES+=('xz-utils')
    RCM_PACKAGES+=('lzip')
    RCM_PACKAGES+=('borgbackup')
    RCM_PACKAGES+=('arj')
    RCM_PACKAGES+=('nomarch')
    RCM_PACKAGES+=('lzop')
    RCM_PACKAGES+=('cabextract')
    RCM_PACKAGES+=('apt-listchanges')
    RCM_PACKAGES+=('libnet-ldap-perl')
    RCM_PACKAGES+=('libauthen-sasl-perl')
    RCM_PACKAGES+=('daemon')
    RCM_PACKAGES+=('libio-string-perl')
    RCM_PACKAGES+=('libio-socket-ssl-perl')
    RCM_PACKAGES+=('libnet-ident-perl')
    RCM_PACKAGES+=('libnet-dns-perl')
    RCM_PACKAGES+=('libdbd-mysql-perl')
fi

if [ "$section" == second ];then
    RCM_PACKAGES+=('net-tools')
    RCM_PACKAGES+=('pwgen')
    RCM_PACKAGES+=('patch')
fi

if [ "$section" == base ];then
    # Referensi:
    # Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
    # File: class.ISPConfigDebianOS.inc.php
    # Commit: 249b7c2
    # Line: 230.
    # Method: runPerfectSetup(), getPackagesToInstall().
    # + php-pear
    # + php-memcache
    # + php-imagick
    # + php-gettext
    # + mcrypt
    # + imagemagick
    # + libruby
    # + memcached
    # + php-apcu
    RCM_PACKAGES+=('php-pear')
    RCM_PACKAGES+=('php-memcache')
    RCM_PACKAGES+=('php-imagick')
    RCM_PACKAGES+=('php-gettext')
    RCM_PACKAGES+=('mcrypt')
    RCM_PACKAGES+=('imagemagick')
    RCM_PACKAGES+=('libruby')
    RCM_PACKAGES+=('memcached')
    RCM_PACKAGES+=('php-apcu')
fi
