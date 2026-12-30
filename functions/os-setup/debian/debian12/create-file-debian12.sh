#!/bin/bash

use ijortengab/rcm rcm-file

create-file-debian12() {
    local php_version="$1"
    local source=/tmp/ispconfig3_install/install/dist/conf/debian110.conf.php
    local file=/tmp/ispconfig3_install/install/dist/conf/debian120.conf.php
    local string
    local number_1 number_1plus number_1plus2 part1 part2 additional

    if [ -z "$php_version" ];then
        code create-file-debian12 '<php_version>';
        error Argument '`'"<php_version>"'`' is required.; x
    fi

    if [ ! -f "$file" ];then
        rcm-file terminateIfNotExists "$source"
        __ Membuat file '`'debian120.conf.php'`'.
        cp "$source" "$file"
        rcm-file terminateIfNotExists "$file"
        sed -i \
            -e 's,Debian 11,Debian 12,g' \
            -e 's,debian110,debian120,g' \
            -e 's,"7\.4","'"$php_version"'",g' \
            -e 's,/7\.4/,/'"$php_version"'/,g' \
            -e 's,php7\.4,php'"$php_version"',g' \
            "$file"
    fi
    # Edit informasi cron dan ufw yang terlewat.
    string="//* cron"
    number_1=$(grep -n -F "$string" "$file" | head -1 | cut -d: -f1)
    number_1plus=$((number_1 - 1))
    number_1plus2=$((number_1 + 1))
    part1=$(sed -n '1,'$number_1plus'p' "$file")
    part2=$(sed -n $number_1plus2',$p' "$file")
    additional=$(cat << 'EOF'

//* ufw
$conf['ufw']['installed'] = false;

//* cron
$conf['cron']['installed'] = false;
EOF
        )
    echo "$part1"$'\n'"$additional"$'\n'"$part2" > "$file"
}
