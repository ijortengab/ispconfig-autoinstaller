#!/bin/bash

# Define variables and constants.
POSTFIX_CONFIG_FILE_MASTER=${POSTFIX_CONFIG_FILE_MASTER:=/etc/postfix/master.cf}

use ijortengab/rcm array
use ijortengab/rcm rcm-yaml
use ijortengab/rcm rcm-plugin
use ijortengab/rcm backup-file
use ijortengab/ispconfig-autoinstaller postfix-config-editor

# Reference: http://www.postfix.org/master.5.html
# SYNTAX
# The general format of the master.cf file is as follows:
# 1. Empty  lines and whitespace-only lines are ignored, as are lines
#    whose first non-whitespace character is a `#'.
# 2. A logical line starts with  non-whitespace  text.  A  line  that
#    starts with whitespace continues a logical line.
# 3. Each  logical  line defines a single Postfix service.  Each ser-
#    vice is identified by its name  and  type  as  described  below.
#    When multiple lines specify the same service name and type, only
#    the last one is remembered.  Otherwise, the order  of  master.cf
#    service definitions does not matter.
#
# Source: https://github.com/servisys/ispconfig_setup/blob/master/distros/debian11/install_postfix.sh
# service    type private unpriv chroot wakeup maxproc command + args
# submission inet n       -      y      -      -       smtpd
reference_contents=$(cat << 'EOF'
submission inet n       -       y       -       -       smtpd
  -o syslog_name=postfix/submission
  -o smtpd_tls_security_level=encrypt
  -o smtpd_sasl_auth_enable=yes
  -o smtpd_tls_auth_only=yes
  -o smtpd_client_restrictions=permit_sasl_authenticated,reject
smtps     inet  n       -       y       -       -       smtpd
  -o syslog_name=postfix/smtps
  -o smtpd_tls_wrappermode=yes
  -o smtpd_sasl_auth_enable=yes
  -o smtpd_client_restrictions=permit_sasl_authenticated,reject
EOF
)

chapter Mengecek konfigurasi Postfix.
is_different=
if postfix-config-editor is_different;then
    is_different=1
    __ Diperlukan modifikasi file '`'$POSTFIX_CONFIG_FILE_MASTER'`'.
else
    __ File '`'$POSTFIX_CONFIG_FILE_MASTER'`' tidak ada perubahan.
fi
____

if [ -n "$is_different" ];then
    chapter Memodifikasi file '`'$POSTFIX_CONFIG_FILE_MASTER'`'.
    __ Backup file $POSTFIX_CONFIG_FILE_MASTER
    backup-file copy $POSTFIX_CONFIG_FILE_MASTER
    echo "$append_contents" >> $POSTFIX_CONFIG_FILE_MASTER
    if postfix-config-editor is_different;then
        __; red Modifikasi file '`'$POSTFIX_CONFIG_FILE_MASTER'`' gagal.; x
    else
        __; green Modifikasi file '`'$POSTFIX_CONFIG_FILE_MASTER'`' berhasil.; _.
        __; magenta systemctl restart postfix; _.
        systemctl restart postfix
    fi
    ____
fi

# Populate variable RCM_PUBLIC_DOMAIN, just looking from configuration.
array="$RCM_PROMPT_YAML"
array postfix init
rcm-yaml init
for each in "${_return_array[@]}";do
    rcm-yaml append "${each}"
done
rcm-yaml find parameter --public-domain then get flag
RCM_PUBLIC_DOMAIN="$_return_value"

# Define variables and constants.
public_domain="$RCM_PUBLIC_DOMAIN"

if [ -n "$public_domain" ];then

    rcm-yaml find parameter --mailname then get value
    RCM_MAILNAME="$_return_value"

    rcm-yaml find parameter --acme-client then get value
    RCM_ACME_CLIENT="$_return_value"

    # Define variables and constants.
    acme_client="$RCM_ACME_CLIENT"
    mailname="$RCM_MAILNAME"

    RCM_FQDN="$mailname"

    rcm-plugin run-static-method --interface=ispconfig/acme-client --plugin-name=$acme_client --method=define

    [ -n "$RCM_TLS_CERTIFICATE" ] || { red "Unable to proceed, variable \$RCM_TLS_CERTIFICATE is empty."; x; }
    [ -n "$RCM_TLS_CERTIFICATE_KEY" ] || { red "Unable to proceed, variable \$RCM_TLS_CERTIFICATE_KEY is empty."; x; }

    rcm-plugin use-trait --interface=ispconfig/mail-server --plugin-name=postfix --method=setup-smtpd

fi
