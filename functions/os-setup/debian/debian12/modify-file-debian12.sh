#!/bin/bash

use ijortengab/rcm rcm-file

modify-file-debian12() {
    local php_version="$1"
    local file=/tmp/ispconfig3_install/install/dist/conf/debian120.conf.php
    local string
    local number_1 number_1plus number_1plus2 part1 part2 additional

    if [ -z "$php_version" ];then
        code modify-file-debian12 '<php_version>';
        error Argument '`'"<php_version>"'`' is required.; x
    fi
    rcm-file terminateIfNotExists "$file"
    sed -i \
        -e 's,"8\.2","'"$php_version"'",g' \
        -e 's,/8\.2/,/'"$php_version"'/,g' \
        -e 's,php8\.2,php'"$php_version"',g' \
        "$file"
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
