#!/bin/bash

# Referensi:
# Git Repo: https://git.ispconfig.org/ispconfig/ispconfig-autoinstaller
# File: class.ISPConfigDebianOS.inc.php
# Commit: 249b7c2
# Line: 136
# Method: getInitialPackages().
RCM_PACKAGES+=('ssh')
RCM_PACKAGES+=('openssh-server')
RCM_PACKAGES+=('nano')
RCM_PACKAGES+=('vim-nox')
RCM_PACKAGES+=('lsb-release')
RCM_PACKAGES+=('apt-transport-https')
RCM_PACKAGES+=('ca-certificates')
RCM_PACKAGES+=('wget')
RCM_PACKAGES+=('git')
RCM_PACKAGES+=('gnupg')
RCM_PACKAGES+=('software-properties-common')
RCM_PACKAGES+=('curl')
RCM_PACKAGES+=('cron')
# todo, ntp
# RCM_PACKAGES+=('ntp')
