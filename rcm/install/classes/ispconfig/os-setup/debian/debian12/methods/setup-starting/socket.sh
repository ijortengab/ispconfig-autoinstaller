#!/bin/bash

use ijortengab/rcm rcm-object

# Dependency.
[ -n "$RCM_PHP_VERSION" ] || { red "Unable to proceed, variable \$RCM_PHP_VERSION is empty."; x; }

INDENT+="$RCM_INDENT" \
rcm php init \
    --php-version=$RCM_PHP_VERSION \
    --extension=common \
    --extension=gd \
    --extension=mysql \
    --extension=imap \
    --extension=cli \
    --extension=fpm \
    --extension=curl \
    --extension=intl \
    --extension=pspell \
    --extension=sqlite3 \
    --extension=tidy \
    --extension=xmlrpc \
    --extension=xsl \
    --extension=zip \
    --extension=mbstring \
    --extension=soap \
    --extension=opcache \
    --extension=memcache \
    --extension=imagick \
    --extension=apcu \
    && INDENT+="$RCM_INDENT" \
rcm php switch \
    --php-version=$RCM_PHP_VERSION \
    ; [ ! $? -eq 0 ] && x

# Base.
RCM_PACKAGES=()
rcm-object run-method "$@" --method=get-packages --argument=base
rcm-object run-method "$@" --method=install-packages
