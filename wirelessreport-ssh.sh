#!/bin/sh
#═════════════════════════════════════════════════════════════════#
#                                                                 #
#                                                                 #
#  ██╗    ██╗██╗██████╗ ███████╗██╗     ███████╗███████╗███████╗  #
#  ██║    ██║██║██╔══██╗██╔════╝██║     ██╔════╝██╔════╝██╔════╝  #
#  ██║ █╗ ██║██║██████╔╝█████╗  ██║     █████╗  ███████╗███████╗  #
#  ██║███╗██║██║██╔══██╗██╔══╝  ██║     ██╔══╝  ╚════██║╚════██║  #
#  ╚███╔███╔╝██║██║  ██║███████╗███████╗███████╗███████║███████║  #
#   ╚══╝╚══╝ ╚═╝╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝  #
#                                                                 #
#       ██████╗ ███████╗██████╗  ██████╗ ██████╗ ████████╗        #
#       ██╔══██╗██╔════╝██╔══██╗██╔═══██╗██╔══██╗╚══██╔══╝        #
#       ██████╔╝█████╗  ██████╔╝██║   ██║██████╔╝   ██║           #
#	    ██╔══██╗██╔══╝  ██╔═══╝ ██║   ██║██╔══██╗   ██║           #
#	    ██║  ██║███████╗██║     ╚██████╔╝██║  ██║   ██║           #
#       ╚═╝  ╚═╝╚══════╝╚═╝      ╚═════╝ ╚═╝  ╚═╝   ╚═╝           #
#                                                                 #
#                                                                 #
#═════════════════════════════════════════════════════════════════#
#                                                                 #
#      Copyright (c) 2026-2027 JB_1366 - All Rights Reserved      #
#           https://github.com/JB1366/WirelessReportSSH           #
#                                                                 #
#                     Original SSH Version                        #
#═════════════════════════════════════════════════════════════════#

SCRIPT_VERSION="2.9.5"
INSTALL_DIR="/jffs/addons/wirelessreport-ssh"
REPORT_SCRIPT="$INSTALL_DIR/wirelessreport-ssh.sh"
CONFIG="$INSTALL_DIR/webui-ssh.conf"
WEB_PAGE="/tmp/wireless-ssh.asp"
SYSTEM_MENU="/www/require/modules/menuTree.js"
TEMP_MENU="/tmp/menuTree.js"
SS_FILE="/jffs/scripts/services-start"
SE_FILE="/jffs/scripts/service-event"
PROFILE_ADD="/jffs/configs/profile.add"
YAZ_CACHE="/tmp/yaz_cache.tmp"
ARP_CACHE="/tmp/arp_cache.tmp"
ERROR_LOG="/tmp/ssh_error.log"
RUNTIME_DB="/tmp/wr_runtime.db"
LEASES_CACHE="/tmp/dnsmasq_leases.cache"
DHCPSTATIC_CACHE="/tmp/dhcp_static.cache"
DEVICE_LIST_CACHE="/tmp/asus_device_list.cache"
CUSTOM_CLIENTS_CACHE="/tmp/custom_clients.cache"
GITHUB_CACHE="/tmp/wr_github.cache"
if [ -f "$CONFIG" ]; then . "$CONFIG"; fi
export PATH="/usr/sbin:/usr/bin:/sbin:/bin:$PATH"
unset LD_LIBRARY_PATH

#══════════════════#
#  Script Install  #
#══════════════════#
show_header() {
	clear; menu_vars
	#═══════════════════════════════════════════════════════════════════════#
	echo -e "                                                               "
	echo -e " ██╗    ██╗██╗██████╗ ███████╗██╗     ███████╗███████╗███████╗ "
	echo -e " ██║    ██║██║██╔══██╗██╔════╝██║     ██╔════╝██╔════╝██╔════╝ "
	echo -e " ██║ █╗ ██║██║██████╔╝█████╗  ██║     █████╗  ███████╗███████╗ "
	echo -e " ██║███╗██║██║██╔══██╗██╔══╝  ██║     ██╔══╝  ╚════██║╚════██║ "
	echo -e " ╚███╔███╔╝██║██║  ██║███████╗███████╗███████╗███████║███████║ "
	echo -e "  ╚══╝╚══╝ ╚═╝╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝╚══════╝╚══════╝ "
	echo -e "                                                               "
	echo -e "       ██████╗ ███████╗██████╗  ██████╗ ██████╗ ████████╗      "
	echo -e "       ██╔══██╗██╔════╝██╔══██╗██╔═══██╗██╔══██╗╚══██╔══╝      "
	echo -e "       ██████╔╝█████╗  ██████╔╝██║   ██║██████╔╝   ██║         "
	echo -e "       ██╔══██╗██╔══╝  ██╔═══╝ ██║   ██║██╔══██╗   ██║         "
	echo -e "       ██║  ██║███████╗██║     ╚██████╔╝██║  ██║   ██║         "
	echo -e "       ╚═╝  ╚═╝╚══════╝╚═╝      ╚═════╝ ╚═╝  ╚═╝   ╚═╝         "
	echo -e "                                                               "
    echo -e "    $JB_1366                                                   "
    echo -e "          $JB1366                                              "
    echo -e "                                                               "
    printh  "       $PRODID"                                   "$FWID       "
    #═══════════════════════════════════════════════════════════════════════#
}

install_menu() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        check_version
        printb "╠═════════════════════════════════════════════════════════════╣"
        printr "  $TIME"                                             "$VERIFY  "
        printr ""                                                   "$VERIFY2  "
        printm "  $N1  Install/Update"
        printm "  $N2  Uninstall"
        printm "  $N3  Set Temp Unit & Date Format"
        printm "  $N4  Set Device Nicknames"
        printm "  $N5  Set Device $COLORS"
        printm "  $N6  Set Node Display Order"
        printm "  $N7  Set Report Theme ($TM_STAT)"
        printm "  $N8  Set Report Options"
        printm "  $N9  Set Header/Menu Border Color"
        printm "  $N10 Set SSH Config Options"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection no-e no-z
            case "$choice" in
                1) do_install; break ;;
                2|3|4|5|6|7|8|9|10)
                    froze || continue
                    case "$choice" in
                        2) do_uninstall ;;
                        3) set_temp_date ;;
                        4) set_device_nicknames ;;
                        5) set_device_colors ;;
                        6) set_node_order ;;
                        7) set_theme ;;
                        8) set_options ;;
                        9) set_border_color ;;
                        10) set_ssh_config ;;
                    esac
                    break ;;
                *) freeze 2; continue ;;
            esac
        done
    done
}

check_version() {
    local mode="$1" version_cmp="" prev_state="$STATE"
    froze() { return 0; }
    if [ ! -f "$REPORT_SCRIPT" ]; then
        STATE="NOT_INSTALLED"; N1="$BL(1)"
        froze() { freeze 2; return 1; }
    elif [ -z "$REMOTE_VERSION" ]; then
        STATE="OFFLINE"
    else
        version_cmp=$(version_compare "$SCRIPT_VERSION" "$REMOTE_VERSION")
        case "$version_cmp" in -1|0|1) ;; *) version_cmp=0 ;; esac
        if [ "${version_cmp:-0}" -gt 0 ]; then
            STATE="UP_TO_DATE"
        elif [ "${version_cmp:-0}" -lt 0 ]; then
            STATE="OUTDATED"
        elif [ -n "$REMOTE_HASH" ] && [ "$LOCAL_HASH" != "$REMOTE_HASH" ]; then
            STATE="HASH_DIFF"
        else
            STATE="UP_TO_DATE"
        fi
    fi
    if [ "$STATE" != "$prev_state" ] || [ ! -f "$CONFIG" ]; then
        mkdir -p "$(dirname "$CONFIG")"
        if [ -f "$CONFIG" ]; then
            grep -v '^STATE=' "$CONFIG" > "${CONFIG}.tmp" 2>/dev/null || : > "${CONFIG}.tmp"
        else
            : > "${CONFIG}.tmp"
        fi
        echo "STATE=\"$STATE\"" >> "${CONFIG}.tmp"
        mv -f "${CONFIG}.tmp" "$CONFIG"
    fi
    case "$mode" in
        update_box)
            BLU="<span style='color: #0096ff;'>"; GRE="<span style='color: #30d158;'>"; SP="</span>"
            case "$STATE" in
                OFFLINE)
                    HOVER_TEXT="Current:$GRE v$SCRIPT_VERSION$DEV$SP<br>${BLU}Github Offline or Unreachable$SP<br>Last Update: $LAST_UPDATE<br>Last Check: $LAST_CHECK"
                    VERSION_HASH="$DEV [Offline]"
                    UPDATE_TITLE="update-title"
                    ;;
                OUTDATED)
                    HOVER_TEXT="Current:$GRE v$SCRIPT_VERSION$DEV$SP<br>${BLU}New Version$SP v$REMOTE_VERSION$BLU available$SP<br>Last Update: $LAST_UPDATE<br>Last Check: $LAST_CHECK"
                    VERSION_HASH="$DEV [$REMOTE_VERSION]"
                    UPDATE_TITLE="update-title2"
                    ;;
                HASH_DIFF)
                    HOVER_TEXT="Current:$GRE v$SCRIPT_VERSION$DEV$SP<br>${BLU}Hash Update available$SP<br>Last Update: $LAST_UPDATE<br>Last Check: $LAST_CHECK"
                    VERSION_HASH="$DEV [Hash]"
                    UPDATE_TITLE="update-title2"
                    ;;
                UP_TO_DATE|*)
                    HOVER_TEXT="Current:$GRE v$SCRIPT_VERSION$DEV$SP<br>Last Update: $LAST_UPDATE<br>Last Check: $LAST_CHECK"
                    VERSION_HASH="$DEV"
                    UPDATE_TITLE="update-title"
                    ;;
            esac
            ;;
        do_install)
            case "$STATE" in
                OFFLINE)
                    echo -e "\n$RD[!] Github Offline.$NC\n"
                    UP="try again later?" ;;
                OUTDATED)
                    echo -e "\n$GR[i] A new version (${WH}v$REMOTE_VERSION$GR) is available!$NC\n"
                    UP="update version?" ;;
                HASH_DIFF)
                    echo -e "\n$GR[i] There is a Hash Update for (${WH}v$SCRIPT_VERSION$DEV$GR).$NC\n"
                    UP="update Hash?" ;;
                UP_TO_DATE|*)
                    echo -e "\n$GR[i] You are already on the latest version (${WH}v$SCRIPT_VERSION$DEV$GR).$NC\n"
                    UP="reinstall/overwrite anyway?" ;;
            esac
            ;;
        *)
            case "$STATE" in
                OFFLINE)
                    printr " $STATUS $RD[Offline]" "[GitHub Unreachable]  " ;;
                NOT_INSTALLED)
                    printr " $STATUS $GR[Not Installed]$NC" "Latest Available:$GR v$REMOTE_VERSION$NC  " ;;
                OUTDATED)
                    printr " $STATUS $GR[New Version ${WH}v$REMOTE_VERSION$GR Available]" "$CURRENT  " ;;
                HASH_DIFF)
                    printr " $STATUS $GR[Hash Update Available]" "$CURRENT  " ;;
                UP_TO_DATE|*)
                    printr " $STATUS $GR[Up to date]" "$CURRENT  " ;;
            esac
            ;;
    esac
}

version_compare() {
    awk -v left="$1" -v right="$2" '
        function num(part) { return (part ~ /^[0-9]+$/) ? part + 0 : 0 }
        BEGIN {
            lc = split(left, L, "."); rc = split(right, R, ".")
            max = (lc > rc) ? lc : rc
            for (i = 1; i <= max; i++) {
                lv = (i <= lc) ? num(L[i]) : 0
                rv = (i <= rc) ? num(R[i]) : 0
                if (lv < rv) { print -1; exit }
                if (lv > rv) { print 1; exit }
            }
            print 0
        }'
}

menu_vars() {
    if [ -f "$CONFIG" ]; then . "$CONFIG"; fi
    menu_buffer=""; MB="61"; echo -e "$B_COLOR"
    PORT="$GR$SSH_PORT$NC"
    ON="${GR}ON$NC"; OFF="${RD}OFF$NC"
    STATUS="$NC Status:"
    CURRENT="$NC Current:$GR v$SCRIPT_VERSION$DEV$NC"
    SELECTION="\n$NC Selection [${B_COLOR}E=Exit$NC]: "

    case "$SSH_KEY" in
        "") KEY="${RD}NO$NC" ;;
        *) KEY="${GR}YES$NC" ;;
    esac

    TM_STAT="$BL$THEME$NC"
    TM1_STAT="$GR$THEME$NC"

    PD1="${GR}Last 2 Octets$NC"
    PD2="${BL}Last Octet$NC"
    PD3="${RD}Disabled$NC"
    case "$IPPAD" in
        2) PD_STAT="$PD1" ;;
        1) PD_STAT="$PD2" ;;
        *) PD_STAT="$PD3" ;;
    esac

    case "$BACKHAUL" in 0) WB_STAT="$OFF" ;; *) WB_STAT="$ON" ;; esac
    case "$HOSTNAME_COLOR" in 1) HN_STAT="${BL}Colored$NC" ;; *) HN_STAT="${GR}Numbered$NC" ;; esac
    case "$PULSE_MINS" in 0) UP_STAT="$OFF" ;; *) UP_STAT="$GR${PULSE_MINS} Mins$NC" ;; esac
    case "$RADIO_TEMPS" in 1) WF_STAT="$ON" ;; *) WF_STAT="$OFF" ;; esac
    case "$RS_HIST_DATE" in 0|1) ;; *) RS_HIST_DATE=0 ;; esac
    case "$RTIME" in 0) RT_STAT="$OFF" ;; *) RT_STAT="$ON" ;; esac
    case "$RTIME_LOG" in 0) WS_STAT="$OFF" ;; *) WS_STAT="$ON" ;; esac
    case "$SHOW_FW" in 1) SF="$ON" ;; *) SF="$OFF" ;; esac
    case "$TABLE_HEADERS" in 1) TH_STAT="$ON" ;; *) TH_STAT="$OFF" ;; esac

    case "$RS_HIST_ENTRIES" in ""|*[!0-9]*) RS_HIST_ENTRIES=5 ;; esac
    if [ "$RS_HIST_ENTRIES" -lt 5 ] || [ "$RS_HIST_ENTRIES" -gt 20 ]; then RS_HIST_ENTRIES=5; fi

    CUR_RS_HIST=${CUR_RS_HIST:-$RS_HIST}
    case "$CUR_RS_HIST" in 1) CH="$ON" ;; *) CH="$OFF" ;; esac

    CUR_ENTRIES=${CUR_ENTRIES:-$RS_HIST_ENTRIES}
    CE="$GR$CUR_ENTRIES$NC"

    CUR_DATE=${CUR_DATE:-$RS_HIST_DATE}
    case "$CUR_DATE" in 1) TS="$ON" ;; *) TS="$OFF" ;; esac
}

printm() {
    local box_color="$B_COLOR"
    local text="$1"
    local align="${2:-left}"
    local esc=$(printf '\033')
    local plain=$(printf "%b" "$text" | sed "s/${esc}\[[0-9;]*m//g")
    local len=${#plain}
    local pad=$((MB - len))
    [ "$pad" -lt 0 ] && pad=0
    local lpad=0
    local rpad=0
    if [ "$align" = "center" ]; then
        lpad=$((pad / 2))
        rpad=$((pad - lpad))
    elif [ "$align" = "right" ]; then
        lpad="$pad"
        rpad=0
    else
        rpad="$pad"
    fi
    local line="${box_color}║$NC"
    local i=0
    while [ "$i" -lt "$lpad" ]; do
        line="${line} "
        i=$((i + 1))
    done
    line="${line}${text}"
    i=0
    while [ "$i" -lt "$rpad" ]; do
        line="${line} "
        i=$((i + 1))
    done
    local line="${line}${box_color}║$NC\n"
    menu_buffer="${menu_buffer}${line}"
}

printr() {
    local box_color="$B_COLOR"
    local left_text="$1"
    local right_text="$2"
    local esc=$(printf '\033')
    local plain_l=$(printf "%b" "$left_text" | sed "s/${esc}\[[0-9;]*m//g")
    local plain_r=$(printf "%b" "$right_text" | sed "s/${esc}\[[0-9;]*m//g")
    local used=$((${#plain_l} + ${#plain_r}))
    local gap=$((MB - used))
    [ "$gap" -lt 0 ] && gap=0
    local spaces=""
    local i=0
    while [ "$i" -lt "$gap" ]; do
        spaces="${spaces} "
        i=$((i + 1))
    done
    menu_buffer="${menu_buffer}${box_color}║$NC${left_text}${spaces}${right_text}${box_color}║$NC\n"
}

printh() {
    local MB=$((MB + 2))
    local left_text="$1"
    local right_text="$2"
    local esc=$(printf '\033')
    local plain_l=$(printf "%b" "$left_text" | sed "s/${esc}\[[0-9;]*m//g")
    local plain_r=$(printf "%b" "$right_text" | sed "s/${esc}\[[0-9;]*m//g")
    local used=$((${#plain_l} + ${#plain_r}))
    local gap=$((MB - used))
    [ "$gap" -lt 0 ] && gap=0
    local spaces=""
    local i=0
    while [ "$i" -lt "$gap" ]; do
        spaces="${spaces} "
        i=$((i + 1))
    done
    menu_buffer="${menu_buffer}${left_text}${spaces}${right_text}\n"
}

printb() {
    menu_buffer="${menu_buffer}$B_COLOR$1$NC\n"
}

get_main_fw() {
    prodid=$(nvram get productid)
    firmver="$(nvram get firmver | tr -d '.')"
    buildno="$(nvram get buildno)"
    extendno="$(nvram get extendno)"
    extendno="${extendno%%-*}"
    fwVersion="${firmver}.${buildno}_${extendno}"
}

menu_time_color() {
    UL='\033[4m'; WH='\033[1;37m'; YL='\033[0;33m'; RD='\033[0;31m'
    BL='\033[38;5;39m'; GR='\033[0;32m'; NC='\033[0m'
    trap 'printf "\033[0m"' 0; trap 'exit 130' INT TERM HUP

    update_time
    get_hex_to_ansi

    DU="$TC°$TEMP_UNIT$NC"
    CT="$TC$CUR_TIME$NC"
    B_COLOR=${B_COLOR:-$BL}
    TIME="$B_COLOR$CUR_TIME$NC"

    DATE_USA="$GR$(date +'%b-%-d %-H:%M:%S')$NC"
    DATE_INTL="$GR$(date +'%d-%b %-H:%M:%S')$NC"
    DATE_ISO="$GR$(date +'%Y-%m-%d %H:%M:%S')$NC"
    DATE_ISO2="$DATE_ISO"
    DATE_USA1="$BL$(date +'%b-%-d %-I:%M:%S %p')$NC"
    DATE_INTL1="$BL$(date +'%d-%b %-I:%M:%S %p')$NC"
    DATE_ISO1="$BL$(date +'%Y-%m-%d %-I:%M:%S %p')$NC"
    DATE_ISO3="$DATE_ISO1"

    for i in 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16; do eval "N${i}=\"\$B_COLOR(${i})\$NC\""; done
	for i in C E Q R S Z; do eval "L${i}=\"\$B_COLOR(${i})\$NC\""; done

    PRODID="${B_COLOR}Router: ${NC}${prodid}"
    FWID="${B_COLOR}FW:${NC} ${fwVersion}"
    COLORS="${MP}C${NB}o${LG}l${YW}o${SB}r${OR}s"
    JB_1366="$NC Copyright (c) 2026-2027 JB_1366 - All Rights Reserved"
    JB1366="$B_COLOR${UL}https://github.com/JB1366/WirelessReportSSH$NC"
}

get_usb() {
    [ -n "$ROOT_PATH" ] && return 0
    ROOT_PATH="$(awk '$1 ~ /^\/dev\/sd/ && $2 ~ /^\/tmp\/mnt\// {print $2}' /proc/mounts | sort -u | head -n 1)"
}

ssh_init () {
	NODE_USER=$(nvram get http_username)
	SSH_PORT=$(nvram get sshd_port)
    if [ -f "/root/.ssh/id_dropbear" ]; then
        SSH_KEY="/root/.ssh/id_dropbear"
	else
        SSH_KEY=""
    fi
}

device_default_colors() {
    MAIN_COLOR="${MAIN_COLOR:-#0096ff}"
    NODE_COLORS="${NODE_COLORS:-#30d158 #bf40bf #ffd60a #64d2ff #ff9500 #ff453a #ffffff #ff70a6 #64ffda}"
}

get_ssh_nodes() {
    AIMESH_NODES=$(nvram get asus_device_list |
    sed 's/</\n/g' |
    grep '>2$' |
    awk -F '>' '{print $2 "|" $3}' |
    sort -t . -k 4,4n)
}

wr_curl() {
    local url="$1" out="$2" max_t="${3:-25}" rc=0
    curl -sfL --connect-timeout 10 --max-time "$max_t" --retry 3 --retry-delay 1 "$url" -o "$out" 2>/dev/null
    rc=$?
    if [ "$rc" -ne 0 ] || [ ! -s "$out" ]; then
        curl -4 -sfL --connect-timeout 10 --max-time "$max_t" --retry 2 --retry-delay 1 "$url" -o "$out" 2>/dev/null
        rc=$?
    fi
    if [ "$rc" -eq 0 ] && [ ! -s "$out" ]; then
        return 1
    fi
    return "$rc"
}

do_hash_check() {
    local file="$1" hash=""
    [ -f "$file" ] || return 1
    hash=$(sha256sum "$file" 2>/dev/null | awk '{print $1}')
    [ "${#hash}" -eq 64 ] || hash=$(busybox sha256sum "$file" 2>/dev/null | awk '{print $1}')
    [ "${#hash}" -eq 64 ] || hash=$(openssl dgst -sha256 "$file" 2>/dev/null | awk '{print $NF}')
    [ "${#hash}" -eq 64 ] || return 1
    printf '%s\n' "$hash"
}

get_github_source() {
    case "${BRANCH:-0}" in
        1)
            BRANCH_NAME="Development"; DEV="D"
            GITHUB="https://raw.githubusercontent.com/JB1366/WirelessReportSSH/Development/wirelessreport-ssh.sh"
            ;;
        *)
            BRANCH_NAME="main"; DEV=""
            GITHUB="https://github.com/JB1366/WirelessReportSSH/releases/latest/download/wirelessreport-ssh.sh"
            ;;
    esac
    BN="$GR$BRANCH_NAME$NC"
}

check_github() {
    local force="${1:-}" remote_tmp rc=1 curl_rc=0 now_ts ttl

    get_github_source
    remote_tmp="/tmp/wr_remote.$$.tmp"
    REMOTE_VERSION=""; LOCAL_HASH=""; REMOTE_HASH=""

    if [ "${WR_JUST_UPDATED:-0}" = "1" ]; then
        unset WR_JUST_UPDATED
        REMOTE_VERSION="$SCRIPT_VERSION"
        LOCAL_HASH="same"; REMOTE_HASH="same"
        return 0
    fi

    now_ts=$(date +%s)
    if [ "$force" != "force" ] && [ -f "$GITHUB_CACHE" ]; then
        GH_CACHE_TS=0; GH_CACHE_BRANCH=""
        . "$GITHUB_CACHE" 2>/dev/null
        ttl=300; [ -n "$REMOTE_VERSION" ] && ttl=3600
        if [ "$GH_CACHE_BRANCH" = "$BRANCH_NAME" ] && [ $((now_ts - GH_CACHE_TS)) -lt "$ttl" ]; then
            [ -n "$REMOTE_VERSION" ] && return 0 || return 1
        fi
        REMOTE_VERSION=""; LOCAL_HASH=""; REMOTE_HASH=""
    fi

    if wr_curl "$GITHUB" "$remote_tmp" 10; then
        REMOTE_VERSION=$(awk -F'"' '/^SCRIPT_VERSION="/ { gsub(/[^0-9.]/, "", $2); print $2; exit }' "$remote_tmp")
        if [ -n "$REMOTE_VERSION" ]; then
            rc=0
            if [ -f "$REPORT_SCRIPT" ]; then
                if [ -x /usr/bin/cmp ] || [ -x /opt/bin/cmp ]; then
                    if cmp -s "$REPORT_SCRIPT" "$remote_tmp" >/dev/null 2>&1; then
                        LOCAL_HASH="same"; REMOTE_HASH="same"
                    else
                        LOCAL_HASH="local"; REMOTE_HASH="remote"
                    fi
                else
                    LOCAL_HASH=$(do_hash_check "$REPORT_SCRIPT" 2>/dev/null)
                    REMOTE_HASH=$(do_hash_check "$remote_tmp" 2>/dev/null)
                    if [ -z "$LOCAL_HASH" ] || [ -z "$REMOTE_HASH" ]; then
                        LOCAL_HASH=""; REMOTE_HASH=""
                    fi
                fi
            fi
        fi
    else
        curl_rc=$?
        sys_log "GitHub check failed (curl exit $curl_rc): $GITHUB"
    fi

    cat <<GHCACHE > "$GITHUB_CACHE"
GH_CACHE_TS=$now_ts
GH_CACHE_BRANCH="$BRANCH_NAME"
REMOTE_VERSION="$REMOTE_VERSION"
LOCAL_HASH="$LOCAL_HASH"
REMOTE_HASH="$REMOTE_HASH"
GHCACHE

    rm -f "$remote_tmp"
    return "$rc"
}

releasepubkeys() {
    cat <<'WRSSHKEYS'
-----BEGIN PUBLIC KEY-----
MIGbMBAGByqGSM49AgEGBSuBBAAjA4GGAAQAoOoE7q2rxj0vxlw7pPOcZyDaPDUd
hVwKyPvfLhI/QZowc0ALmSISRSY1xrqWuQ5RRX57g6qVpxXNcdORCLE+f0QAtzyP
hsjoX3sazro6oyWyb+vlyMlKZO3SGEUbc5P4cV4yewTdQFWdSH3/nb2vLIGzVWWW
/gAN0MhX0kG7h5w8Ezk=
-----END PUBLIC KEY-----
-----BEGIN PUBLIC KEY-----
MIIKMjALBglghkgBZQMEAxMDggohALF5FLlPssA4sPvKwoSEUwjjtI4e/5bawK54
gqqcoY2yoSD39gUrgwg+MVZ9VP9RGszmtKE0dWhBD3dXM9ZY81C7+MTIBV2zppGo
bUkjeW3kURUy9wqRou/EeiJ2dDuQ9j/UaMVM2kSdZA1s3ldWoyYswYHIBbin1RO4
ARxpD21sU/V510pTL7KaOLOAB8v+gT+79x3zKAR2rl0p93IUnsB9OtlzDuJ1Qm/e
YJEiqSPeNWiAA5Qesrcuog3rx8yPRtRXD2iV5fxNiVgQ7V5WW1k+Qp0vqDWxBDDd
mwJr0qOqiLWOIeJEhY9kczvD6CVUx8/kU1BKRdyx3VkzEOlWRBCsBAa540nRQ5F7
qJb5brxJCN+RB85SSL1YIJKp7QPyJSudSLbIdWsmI5JdaYZMFz9l1nGPGduFYx5b
VH+7pS3aGN0OfKeSQa5IjtYAij8zPGL7tHF/KJgGkWwFRLj8zRz4xlI482FpSPVe
AbwamLcOfdkk3PtCkVdlZbnd3UTMv5/DXOXmQ4QflaB21ExyPowlmnnuU3X2twAe
CWIf/vjPis0I/fTadg9fmhK2rUUvESwZmZhmD2RKVTIztnDuWJJuUMCNZqCj6H/V
1HSmKdIxRKfO8NLsa6EdInIHvfmK5IwiwMqvq2eB+xVyCR/BO02L88EzHn/rh+8Z
oR+AiTg4uh1oMQYAZmIhcU5lbbt2ftekRchD/Fu/gLWbMRYLG0439WPuj7K+HHbd
QjAbNb1E3JRotfnx+RuGjWbFMUpqgemqj9MQtcfp6rDV8qpsxUbu+89zS2Oh0Gse
hnNKTqfHWbHMP6QX6GVtq+OiobWsLnqghZdbSBQNhwYBTAWLVePqHtwEgjdkTte4
gfaZ+KV8T2aK4p0LeTD2oTopTR6JeGdQxK4O1WH4SBB+3cb0v/ZoNsWUitu70wc3
wAV/YwHQkkBJlont711mAXl0kHQmD6n62dBSsWrfmHkQl6qZLA3xKAwnKErqZoU2
5Z6R4pVZTc4dKQIkJRRSR5qWYEYEDRT9puaIjkzqCVFmXq3Qg26VkUdGB4B9wXGF
JhzKIWbPrPJ8rsBEn8vgmnVDmzHJCnKMHNrEu6MounLDS8+y0Eb2hxuNTXq+DNFy
n8PWyF0E0+lm9YvRU9GKREIf9xOlcQiAGVKydiU/koMN/lE3HuL2szUyBz4trr4E
p5mNjBwkn2O88OHiN05mHOEWHhLYSlynJOwS1JcNhBUmT6y2uXygpYf/GR0LsHE0
NOn6Vm95Q5AYcbmYs451Kr39qGnMlwyxDUzfFo1EeRoHZFc/RkgJT548D87o45gl
Jw94qUSBAgaKf8WpQgRz1M2RR9OYKuztSM+DKSfeVcUzj84kk9gCSgdZwyj3UG01
oZ84WDDS4mAz+TmKJzGxzqge8bHol9ttpyYyOdOMD2ZvKv84K6Su+D5bjt6uF5QI
o3oEm5VUaKDMvEKEJtFnO5acMHOGMTMQ0dNueGYYci4J9EW/Su2DUMxB0h2B1sfI
6sqXlP05kWv7pf/pUOlvGP6znFtfbyMY2BtdVGzEUVeVASfe239fB75I+L128bYJ
aFo1Bsu0CB3JCQRuUdTjxDGR83KqtF2LVN4glJgMkhchcfBmxvTUgKqECVZ/rflh
r0T1o6Auk2cLRbKgKw8fqumcwCHZFmbk84fV5sgnCu3anReDhfvhWGcE2RgXnud7
uuto2IkLUvhfNZfJHNSTuuchuiXO7l4ZoLG7L8+8LH3N5+qr3aAYzlpsFL6EJSOZ
rbcAvnlcv+D5DnlxrU9DNvpjYfJJ4RUtGWtYbs6Y6Q2XMpRW1BY+iEnIVDC8y/6n
gCiN5meSCLyf3ZO3S1Kb+hDA64BgINK10L7nyfMjQcp7r+Tes5M6qoG+5+nSs2fu
KGRNvztM6jn8s0cDx5Oslf05KcgX8SMWw/4FHCjlUy7/C1gTIOWTyU/f+oRpbeMZ
DXgOP/ebXGkUxr6eXEDgCqCrDzLbmVGw5bceXeB2nWYYiM4ylvDyYlxaGqcHqbCc
QeqmHetXQwRPwaS3DfOKk2okNdWmzDAF8C+JeDIKyy/wnWN+gqQoW9ncKMERYsqn
kwECMSrLMD2fM0lIi6yU88oin6LhEuDe8/1WkJKsqYY4SLgz4+SsR099wGv0/KB5
0E5FLizPWTtsZqCXy6JXqD7dyE2l4uMwNFuSoPv3aUpArdhNykA7OkbCMGmnp716
Bb0429qY4YEokkqy8hF3N1/bv2lx1lXhmY4gCBxxJhSU3IC9IpAL8UNT+B0w51zG
8IjB2fKUQFu55nVfjNkXoBaT6yLolhqBOkPWg3gc1L02CwPhEdl1C0C8pBqvywbs
Qd0dmrH3TJt7xTzxUImUGBjzsJefpGX7lKGZfelG8PuRhR82n+1A2IfyVajriZJ0
cLyoAGHu3+JEGog27H59E5uwH8Ap/op7BVdggPx5hjCmuvzNcAsqlkGkX+UGt8T2
RKPhTuwgaB4wtYys1E8+1bsCRizPfUPOUsfOzipU9phvCzasxCqhvp4VQCzl66UQ
8a9CNz8jRSvS3shGXfTTkiWqBBUwgHWLzTxGy3wPMVBUN3CdCq3ApGycdXjuvzYp
bYrBMSf5ICfuD4rg0rJ2aVJmXo13NmMJ0jMtSFVDTCqld7y6RIZCp1PJSl+eKXyc
Nng39TIfGNJcRGsF8HeH9O9wTr1VWy48auxVhRiavMH9QiB8XD0OCr96PulmyYff
eJwThYy0FCj7TNl9kaD/8FRzp+LyTSD4JYgbgIgWxuaqoHPCNFcskTeaAexu8hr9
BF3PRnvS2doqDBPO1p7Vw7TQPQ5uuSVYFpP0KcxRYUbmVPfg43brrlpjwb43yDAo
pDanrRHgSN2TkdA1/rwXeI6lQkQ1CMV5rXApQ6qGUoyA2bM8nlEMQQCfHk6YsatG
TNshCQPh5NpB3+kKeIqrhU0r1qSb28WGpPk0imZW9Hm4hNpAL2PTxu4oxEqmnD7F
56DhfMVMyPBSorQO6Vo10wD0SRh7GjKkEsduO6acbVz0gkoNZ5P1i1pHU7t+nBS3
mZjq4Iv4QNWyIvrKpm22xpPXE8uQ6ZypcQWpjB2J8CrQyy0x10bGDTPcxzn1SE9m
tttuySzQLt0E3Le/JMl56AeW8MBnG6+VsZODXMAlgyNCiSy+WJrhlm0R5mtzaL8q
JxIbqYSZbBzW28KFju4/IT7MYW1W97V1cT4ZT6eH2TMRmItl0eXw0DNfyXBw7GtG
UjHWGcjiBbjoihHrrjhEl+vxhL8bnS+EA7dl1TTpHc/7fv2mCDJaXjUlHbm1VEFN
4uNB4wpzZ4iU5ckvKY/6M912tCVullf5kAmTca6rm6Z7PrH0Yrw7k+DENwO/ZsZt
h3zUKyqg1EekxMOTjAV9sZzzEbZ8yQg/N7RVqrOWuMoSdL9OgLzmXtmx2F7AyLwP
YjQcb5Yd43aAehO0MriT+EyY5xr54w==
-----END PUBLIC KEY-----
WRSSHKEYS
}

get_openssl() {
    local b
    openssl_paths="/usr/sbin/openssl /usr/bin/openssl /opt/bin/openssl"
    for b in $openssl_paths; do
        [ -x "$b" ] && { echo "$b"; return 0; }
    done
    return 1
}

releasesigverify() {
    local f="$1" t="$2" keys="$3" want="$4" d="/tmp/relsig.$$"
    local o b n e last start i k kind tag kt txt dg po rc=1 h=0 clok=0 pqt=0 pb ps ok=1 hd
    relsigfp=""; relsigpqfp=""; relsigpq=0; relsigpqkind=""
    relsigsigned=""; relsigerr=""; relsigfile=""; relsigproject=""

    rm -rf "$d"
    mkdir -p "$d" || { relsigerr="could not create $d"; return 1; }

    if [ -z "$keys" ]; then
        keys="$d/keys"
        releasepubkeys > "$keys"
    fi

    grep -q '^-----BEGIN PUBLIC KEY-----$' "$keys" 2>/dev/null || { relsigerr="this copy holds no release key"; rm -rf "$d"; return 4; }

    case "$t" in asp|htm|html) h=1 ;; esac

    n="$(grep -n '^#-----BEGIN SIGNATURE-----$' "$f" 2>/dev/null | head -n 1 | cut -d: -f1)"
    last="$(grep -c '' "$f" 2>/dev/null)"

    if [ -n "$n" ]; then
        e=$((n - 1 - h))
    else
        e="${last:-0}"
    fi

    if [ "$h" -eq 1 ] && [ "$e" -ge 1 ]; then
        if [ "$(sed -n "${e}p" "$f")" = "-->" ]; then
            e=$((e - 1))
        else
            e=0
        fi
    fi

    tag=""
    if [ "$e" -ge 1 ]; then
        tag="$(sed -n "${e}p" "$f" | sed -n 's/^#-----END \([A-Za-z0-9-]*\) SIGNATURE-----$/\1/p')"
    fi

    [ -n "$n" ] || [ -n "$tag" ] || { relsigerr="it has no release signature"; rm -rf "$d"; return 3; }

    o="$(get_openssl)" || { relsigerr="no openssl here can check it"; rm -rf "$d"; return 2; }
    for b in $openssl_paths; do
        [ -x "$b" ] && "$b" list -signature-algorithms 2>/dev/null | grep -qF -- "${tag:-ML-DSA-}" && { o="$b"; break; }
    done

    relsigerr="its signature block is damaged or followed by other content"
    : > "$d/body"

    if [ -n "$n" ]; then
        start=$((n - h)); ok=0
        if [ "$start" -ge 1 ]; then
            head -n "$((start - 1))" "$f" > "$d/body"
            tail -n "+$start" "$f" > "$d/block"

            if [ "$h" -eq 1 ]; then
                if [ "$(head -n 1 "$d/block")" = "<!--" ] && [ "$(tail -n 1 "$d/block")" = "-->" ]; then
                    sed '1d;$d' "$d/block" > "$d/inner"
                fi
            else
                cp "$d/block" "$d/inner"
            fi

            if [ -s "$d/inner" ] && ! grep -qv '^#' "$d/inner" && [ "$(tail -n 1 "$d/inner")" = "#-----END SIGNATURE-----" ] && cat "$d/body" "$d/block" | cmp -s - "$f"; then
                sed '1d;$d;s/^#//' "$d/inner" | "$o" base64 -d > "$d/sig" 2>/dev/null
                if [ -s "$d/sig" ]; then
                    ok=1
                fi
            fi
        fi
    fi

    cp "$d/body" "$d/pqbody"

    if [ "$ok" -eq 1 ] && [ -n "$tag" ]; then
        ok=0
        pb="$(head -n "$e" "$f" | grep -n "^#-----BEGIN $tag SIGNATURE-----\$" | tail -n 1 | cut -d: -f1)"
        ps="${pb:-0}"

        if [ "$h" -eq 1 ]; then
            if [ "$ps" -gt 1 ] && [ "$(sed -n "$((ps - 1))p" "$f")" = "<!--" ]; then
                ps=$((ps - 1))
            else
                ps=0
            fi
        fi

        if [ "$ps" -ge 1 ] && ! sed -n "${pb},${e}p" "$f" | grep -qv '^#'; then
            head -n "$((ps - 1))" "$f" > "$d/pqbody"
            sed -n "$((pb + 1)),$((e - 1))p" "$f" | sed 's/^#//' | "$o" base64 -d > "$d/pqsig" 2>/dev/null
            if [ -s "$d/pqsig" ]; then
                ok=1
            fi
        fi
    fi

    if [ "$ok" -eq 1 ]; then
        awk -v d="$d" '/^-----BEGIN PUBLIC KEY-----$/ { c++ } c { print > (d "/k" c) }' "$keys"
        relsigerr="its signature does not match: it was changed after signing, or was not signed with the release key"

        for i in 1 2 3 4 5 6 7 8; do
            k="$d/k$i"
            [ -s "$k" ] || break
            txt="$("$o" pkey -pubin -in "$k" -text -noout 2>/dev/null)" || continue

            case "$txt" in
                ML-DSA-*|SLH-DSA-*) kind=pq; kt="${txt%% *}" ;;
                *Modulus*) kind=rsa ;;
                *P-384*|*secp384r1*) kind=p384 ;;
                *P-521*|*secp521r1*) kind=p521 ;;
                *) kind=ec ;;
            esac

            if [ "$kind" = "pq" ]; then
                pqt=1
                if [ "$relsigpq" != "1" ] && [ "$kt" = "$tag" ] && [ -s "$d/pqsig" ] && "$o" pkeyutl -verify -pubin -inkey "$k" -rawin -in "$d/pqbody" -sigfile "$d/pqsig" >/dev/null 2>&1; then
                    relsigpq=1; relsigpqkind="$kt"
                    relsigpqfp="$("$o" pkey -pubin -in "$k" -outform DER 2>/dev/null | "$o" dgst -sha256 2>/dev/null | tr -d '\r' | sed 's/.*= *//')"
                fi
                continue
            fi

            [ "$clok" -eq 1 ] || [ ! -s "$d/sig" ] && continue

            dg="sha256"; po=""
            if [ "$kind" = "p384" ]; then
                dg="sha384"
            fi
            if [ "$kind" = "p521" ]; then
                dg="sha512"
            fi
            if [ "$kind" = "rsa" ]; then
                po="-sigopt rsa_padding_mode:pss -sigopt rsa_pss_saltlen:32"
            fi

            if "$o" dgst -"$dg" -verify "$k" $po -signature "$d/sig" "$d/body" >/dev/null 2>&1; then
                clok=1
                relsigfp="$("$o" pkey -pubin -in "$k" -outform DER 2>/dev/null | "$o" dgst -sha256 2>/dev/null | tr -d '\r' | sed 's/.*= *//')"
            fi
        done

        if [ -n "$n" ] && [ "$clok" -ne 1 ]; then
            rc=1
        elif [ "$pqt" -eq 1 ] && [ "$relsigpq" != "1" ]; then
            rc=1; relsigerr="its post-quantum signature is missing or does not match"
        elif [ -z "$n" ] && [ "$relsigpq" != "1" ]; then
            rc=2; relsigerr="its only signature is post-quantum ($tag), which needs OpenSSL 3.5 or later"
        else
            rc=0; relsigerr=""
            if [ -z "$n" ]; then
                relsigfp="$relsigpqfp"
            fi
        fi

        if [ "$rc" -eq 0 ]; then
            relsigsigned="$(tail -n 1 "$d/pqbody" | tr -d '\r' | sed -n 's/^#Signed: \(.*\)$/\1/p; s/^<!-- Signed: \(.*\) -->$/\1/p')"
            hd="$(tail -n 2 "$d/pqbody" | head -n 1 | tr -d '\r' | sed -n 's/^#Signature: \(sigmon\/[0-9][0-9]* .*\)$/\1/p; s/^<!-- Signature: \(sigmon\/[0-9][0-9]* .*\) -->$/\1/p')"
            relsigfile="$(printf '%s\n' "$hd" | sed -n 's/.* file=\([^ ]*\).*/\1/p')"
            relsigproject="$(printf '%s\n' "$hd" | sed -n 's/.* project=\([^ ]*\).*/\1/p')"

            if [ -n "$want" ] && [ "$relsigfile" != "$want" ]; then
                rc=1; relsigerr="it was signed as $relsigfile, not $want"
                if [ -z "$relsigfile" ]; then
                    relsigerr="its signature does not name the file it was signed for, so it can't be taken as $want"
                fi
            fi
        fi

        if [ "$rc" -ne 0 ]; then
            relsigfp=""; relsigpqfp=""; relsigpq=0; relsigpqkind=""; relsigsigned=""; relsigfile=""; relsigproject=""
        fi
    fi

    rm -rf "$d"
    return "$rc"
}

do_sig_verify_header() {
    local TARGET_SCRIPT="${1:-$REPORT_SCRIPT}"
    local RC=1
    VERIFY2=""

    ICON_ED="<svg style=\"vertical-align:-2px;margin-right:4px;\" width=\"14\" height=\"14\" viewBox=\"0 0 24 24\"><path fill=\"#34d399\" d=\"M12 1l3.09 2.26L19 2.7l.72 3.87L23 8.83l-1.58 3.6L23 16.03l-3.28 2.26L19 22.16l-3.91-.56L12 23.86l-3.09-2.26L5 22.16l-.72-3.87L1 16.03l1.58-3.6L1 8.83l3.28-2.26L5 2.7l3.91.56L12 1z\"/><path fill=\"none\" stroke=\"#0b141a\" stroke-width=\"2.6\" stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M8 12.5l2.7 2.7L16.5 9.4\"/></svg>"

    ICON_PQ="<svg style=\"vertical-align:-2px;margin-right:4px;\" width=\"14\" height=\"14\" viewBox=\"0 0 24 24\"><path fill=\"#38bdf8\" d=\"M12 2L4 5.5v6.2c0 5.1 3.4 9.8 8 11.3 4.6-1.5 8-6.2 8-11.3V5.5L12 2z\"/><path fill=\"none\" stroke=\"#0b141a\" stroke-width=\"2.6\" stroke-linecap=\"round\" stroke-linejoin=\"round\" d=\"M8.5 12.3l2.4 2.4 4.8-4.8\"/></svg>"

    ICON_ERR="<svg style=\"vertical-align:-2px;margin-right:4px;\" width=\"14\" height=\"14\" viewBox=\"0 0 24 24\"><path fill=\"#ff5555\" d=\"M12 2L4 5.5v6.2c0 5.1 3.4 9.8 8 11.3 4.6-1.5 8-6.2 8-11.3V5.5L12 2z\"/><path fill=\"none\" stroke=\"#0b141a\" stroke-width=\"2.6\" stroke-linecap=\"round\" d=\"M9 9l6 6M15 9l-6 6\"/></svg>"

    # [$1=file] [$2=sh|asp] [$3=key file] [$4=file name it must be signed as] returns
    # [0-valid] [1-not valid] [2-can't check here] [3-no signature] [4-no key]
    releasesigverify "$TARGET_SCRIPT" sh "" "$(basename "$TARGET_SCRIPT")"

    RC=$?
    case "$RC" in
        0)
            if [ "${relsigpq:-0}" -eq 1 ]; then
                HEADER_VERIFY="<span style='color:#34d399;'>${ICON_ED}ECDSA P-521 Verified</span><br><span style='color:#38bdf8;font-weight:normal;'>${ICON_PQ}${relsigpqkind:-ML-DSA-87} Verified</span>"
                VERIFY="$GR✓ ECDSA P-521 Verified$NC"
                VERIFY2="$BL✓ ${relsigpqkind:-ML-DSA-87} Verified$NC"
            else
                HEADER_VERIFY="<span style='color:#34d399;'>${ICON_ED}ECDSA P-521 Verified</span><br><span style='color:#34d399;font-weight:normal;'>${ICON_ED}Integrity OK</span>"
                VERIFY="$GR✓ ECDSA P-521 Verified$NC"
            fi
            return 0
            ;;
        1)
            HEADER_VERIFY="<span style='color:#ff5555;'>${ICON_ERR}Signature Verification Failed</span><br><span style='color:#ff5555;font-weight:normal;'>${ICON_ERR}${relsigerr:-Signature Mismatch or Invalid Block}</span>"
            VERIFY="$RD✕ Verification Failed ($RC)$NC"
            return 1
            ;;
        2)
            HEADER_VERIFY="⚠ Verification Unavailable<br><span style='color:#ffaa00;font-weight:normal;'>${relsigerr:-Requires OpenSSL 3.5+ for ML-DSA-87}</span>"
            VERIFY="$YL⚠ PQ Check Unavailable ($RC)$NC"
            return 1
            ;;
        3)
            HEADER_VERIFY="<span style='color:#ff5555;'>${ICON_ERR}Unsigned Script</span><br><span style='color:#ff5555;font-weight:normal;'>${ICON_ERR}${relsigerr:-No Embedded Release Signature}</span>"
            VERIFY="$RD✕ Unsigned ($RC)$NC"
            return 1
            ;;
        4)
            HEADER_VERIFY="⚠ Verification Unavailable<br><span style='color:#ffaa00;font-weight:normal;'>${relsigerr:-this copy holds no release key}</span>"
            VERIFY="$YL⚠ No Release Key ($RC)$NC"
            return 1
            ;;
        *)
            HEADER_VERIFY="<span style='color:#ff5555;'>${ICON_ERR}Signature Checks Failed</span><br><span style='color:#ff5555;font-weight:normal;'>${ICON_ERR}${relsigerr:-Untrusted or Altered}</span>"
            VERIFY="$RD✕ Signatures Failed ($RC)$NC"
            return 1
            ;;
    esac
}

do_install() {
	if [ "$(nvram get jffs2_scripts)" != "1" ]; then
        echo -e "$RD[!] ERROR: JFFS custom scripts not enabled.$NC"
        pause; return 1
    fi

    mkdir -p "$INSTALL_DIR" 2>/dev/null
    if [ ! -f "$CONFIG" ]; then touch "$CONFIG"; fi

    local is_update=0
	if [ -f "$REPORT_SCRIPT" ]; then is_update=1; fi

    if [ "$is_update" = "1" ]; then
        while true; do
            check_version do_install
            echo -e "Last Updated: $B_COLOR$LAST_UPDATE$NC\n"
            printf "Do you want to $UP (y/n): "
            read -r update
            case "$update" in y|Y) break ;; n|N) return 0 ;; *) freeze 4 ;; esac
        done
    fi

    echo -e "\n$GR[+] Downloading latest version (${WH}v$REMOTE_VERSION$GR)$NC"
    do_update || return 1

    if [ "$is_update" = "1" ]; then
		echo -e "\n$BL[✓] Wireless Report SSH successfully installed.$NC"
		send_counter update
        printf "\nPress $BL[Enter]$NC to apply changes & restart script..."
        read -r discard
        sys_log "Shell Update: (v$REMOTE_VERSION) successfully installed."
        export WR_JUST_UPDATED=1
        exec "$REPORT_SCRIPT" install "$@"
		echo -e "$RD[!]Error: Failed to restart script!$NC" >&2; exit 1
	fi

	echo -e "\n$GR[+] Mounting Tab Wireless Report SSH$NC"
    mount_webpage

    echo -e "\n$GR[+] Processing Wireless Report SSH Files...$NC"

    mkdir -p "$(dirname "$PROFILE_ADD")"
    [ ! -f "$PROFILE_ADD" ] && touch "$PROFILE_ADD"
    if ! grep -q "alias wrssh=" "$PROFILE_ADD" 2>/dev/null; then
        echo "alias wrssh=\"$REPORT_SCRIPT install\" # added by Wireless Report SSH" >> "$PROFILE_ADD"
        echo -e "\n$GR[+] Adding alias 'wrssh' to $PROFILE_ADD$NC"
    fi

    if [ ! -f "$SS_FILE" ]; then echo "#!/bin/sh" > "$SS_FILE"; fi
    sed -i "\|$REPORT_SCRIPT|d" "$SS_FILE" 2>/dev/null
    echo "$REPORT_SCRIPT mount & # Mount Wireless Report SSH" >> "$SS_FILE"
    chmod 755 "$SS_FILE"

    if [ ! -f "$SE_FILE" ]; then echo "#!/bin/sh" > "$SE_FILE"; fi
    sed -i "\|$REPORT_SCRIPT|d" "$SE_FILE" 2>/dev/null
    echo 'case "$1:$2" in start:report*) '"$REPORT_SCRIPT"' "$2" & ;; esac # WR SSH' >> "$SE_FILE"
    chmod 755 "$SE_FILE"

    if [ -f "$SSH_KEY" ]; then
        node_auth
    else
        install="1"
        printf "\n$BL[+] Press $WH[Enter]$BL to proceed to SSH Environment Setup$NC\n"
        printf "$BL[+] (1) Generate RSA Keys or (2) Provision router-only$NC"
        read -r discard
        case "$install" in 1) N1="$BL(1)"; N2="$BL(2)" ;; esac
        set_ssh_config || return 1
    fi

    SCRIPT_VERSION="$REMOTE_VERSION"; N1="$B_COLOR(1)$NC"
    sys_log "(v$REMOTE_VERSION) successfully installed."
    send_counter install
    echo -e "\n$GR[✓] SUCCESS: Installation complete!$NC\n"
    echo -e "$YL[i] To access Report, navigate to Advanced Settings > Wireless "
    echo -e "$YL    in the ASUS WebGUI and select the Wireless Report SSH tab on the far right.$NC\n"
    echo -e "$BL[i] Tip: On router only install, you can add node(s) later."
    echo -e "$BL    Use option #7 in SSH menu to authenticate new node(s).$NC\n\n"
    pause
    export WR_JUST_UPDATED=1
    exec "$REPORT_SCRIPT" install "$@"
    echo -e "$RD[!]Error: Failed to restart script!$NC" >&2; exit 1
}

do_update() {
    local TEMP_SCRIPT="/tmp/wirelessreport-ssh.sh"
    local rc=1

    if wr_curl "$GITHUB" "$TEMP_SCRIPT" 30; then
        # [$1=file] [$2=sh|asp] [$3=key file] [$4=file name it must be signed as] returns
        # [0-valid] [1-not valid] [2-can't check here] [3-no signature] [4-no key]
        releasesigverify "$TEMP_SCRIPT" "sh" "" "wirelessreport-ssh.sh"

        rc=$?
        case "$rc" in
            0)  echo -e "\n$GR  [✓] ECDSA P-521 Verified.$NC"
                [ "${relsigpq:-0}" -eq 1 ] && echo -e "$BL  [✓] ${relsigpqkind:-PQ} Verified.$NC"

                REMOTE_VERSION=$(awk -F'"' '/^SCRIPT_VERSION="/ { gsub(/[^0-9.]/, "", $2); print $2; exit }' "$TEMP_SCRIPT")
                cp "$TEMP_SCRIPT" "${REPORT_SCRIPT}.tmp" && mv -f "${REPORT_SCRIPT}.tmp" "$REPORT_SCRIPT"
                rm -f "$TEMP_SCRIPT"
                chmod 755 "$REPORT_SCRIPT" 2>/dev/null
                last_update
                return 0
                ;;
            1)  echo -e "\n$RD[!] Signature verification failed ($rc): ${relsigerr:-signature mismatch or damaged block}.$NC" ;;
            2)  echo -e "\n$YL[!] Cannot verify update ($rc): ${relsigerr:-Requires OpenSSL 3.5+ for ML-DSA-87}.$NC" ;;
            3)  echo -e "\n$RD[!] Unsigned update ($rc): ${relsigerr:-No Embedded Release Signature}.$NC" ;;
            4)  echo -e "\n$YL[!] Cannot verify update ($rc): ${relsigerr:-this copy holds no release key}.$NC" ;;
            *)  echo -e "\n$RD[!] Signature verification failed ($rc): ${relsigerr:-Untrusted or Altered}$NC" ;;
        esac

        rm -f "$TEMP_SCRIPT"
        [ -t 0 ] && pause
        return 1
    else
        rm -f "$TEMP_SCRIPT"
        if [ ! -f "$0" ]; then
            echo -e "$RD[!] Download failed. Aborting installation.$NC"
            return 1
        fi

        local CURRENT_PATH TARGET_PATH
        CURRENT_PATH=$(readlink -f "$0" 2>/dev/null || echo "$0")
        TARGET_PATH=$(readlink -f "$REPORT_SCRIPT" 2>/dev/null || echo "$REPORT_SCRIPT")

        if [ "$CURRENT_PATH" != "$TARGET_PATH" ]; then
            echo -e "\n$GR[+] GitHub unreachable. Installing current local copy...$NC"
            cp "$0" "${REPORT_SCRIPT}.tmp" && mv -f "${REPORT_SCRIPT}.tmp" "$REPORT_SCRIPT"
            chmod 755 "$REPORT_SCRIPT" 2>/dev/null
            [ -t 0 ] && pause
            return 0
        else
            echo -e "\n$YL[!] GitHub unreachable and script is already in place.$NC"
            [ -t 0 ] && pause
            return 1
        fi
    fi
}

ScriptUpdateFromAMTM() {
    doScriptUpdateFromAMTM=true
    if [ "$doScriptUpdateFromAMTM" != "true" ]; then
        printf "Automatic updates via AMTM are currently disabled."
        return 1
    fi
    if [ "$1" = "check" ]; then return 0; fi
    #AG-2.9.4
    if check_github force; then
        echo -e "  [+] Downloading latest version (v$REMOTE_VERSION)\n\n"
        if do_update; then
             echo -e "  [✓] Wireless Report SSH successfully updated.\n"
             send_counter update
             sys_log "AMTM Update: (v$REMOTE_VERSION) successfully installed."
             return 0
        fi
    fi
    return 1
}

last_update() {
    update_time
    LAST_UPDATE="$CUR_TIME"
    if grep -q "LAST_UPDATE=" "$CONFIG"; then
        sed -i "s|^LAST_UPDATE=.*|LAST_UPDATE=\"$LAST_UPDATE\"|" "$CONFIG"
    else
        echo "LAST_UPDATE=\"$LAST_UPDATE\"" >> "$CONFIG"
    fi
}

last_check() {
    update_time
    LAST_CHECK="$CUR_TIME"
    if grep -q "LAST_CHECK=" "$CONFIG"; then
        sed -i "s|^LAST_CHECK=.*|LAST_CHECK=\"$LAST_CHECK\"|" "$CONFIG"
    else
        echo "LAST_CHECK=\"$LAST_CHECK\"" >> "$CONFIG"
    fi
}

webui_update() {
    send_counter update
    sys_log "WebUI Update: (v$REMOTE_VERSION) successfully installed."

    #AG-2.9.4 Refresh cache state without downloading the entire script a 3rd time
    local now_ts
    now_ts=$(date +%s)
    get_github_source

    cat <<GHCACHE > "$GITHUB_CACHE"
GH_CACHE_TS=$now_ts
GH_CACHE_BRANCH="$BRANCH_NAME"
REMOTE_VERSION="$REMOTE_VERSION"
LOCAL_HASH="same"
REMOTE_HASH="same"
GHCACHE
}

send_counter() {
    local event_type="${1:-update}" url="" base_url
    base_url="https://script.google.com/macros/s/AKfycbzg5z1ihLgkxqsvDWoPwYhltX_1YSl8uWsnlcbG-444jJDIesssrC61PMWn6siCunMt/exec"
    case "$event_type" in
        update)  url="${base_url}?event=wrssh-update&version=${SCRIPT_VERSION}" ;;
        install) url="${base_url}?event=wrssh-install&version=${SCRIPT_VERSION}" ;;
        uninst)  url="${base_url}?event=wrssh-uninst&version=${SCRIPT_VERSION}" ;;
        *)       return 1 ;;
    esac
    [ -n "$SCRIPT_VERSION" ] && curl -fsSL --max-time 10 "$url" >/dev/null 2>&1 &
}

mount_webpage() {
	. /usr/sbin/helper.sh
    TAB_LABEL="Wireless Report SSH"

    if [ -n "$INSTALLED_PAGE" ]; then
		umount -l "/www/user/$INSTALLED_PAGE" >/dev/null 2>&1
		rm -f /www/user/"${INSTALLED_PAGE}" >/dev/null 2>&1
        rm -f "/www/user/${INSTALLED_PAGE%.asp}.title" >/dev/null 2>&1
	fi

    if [ -f "$CONFIG" ]; then
        sed -i '/^INSTALLED_PAGE=/d' "$CONFIG"
    else
        touch "$CONFIG"
    fi

    if ! nvram get rc_support | grep -q am_addons; then
        echo -e "\n$RD[!] ERROR: This firmware does not support addons!$NC"
        exit 5
    fi
    if [ ! -f "$WEB_PAGE" ]; then
        echo "<html><body>$TAB_LABEL Loading...</body></html>" > "$WEB_PAGE"
    fi

    LOCKFILE=/tmp/addonwebui.lock
    FD=386; eval exec "$FD>$LOCKFILE"
    flock -x "$FD"

    am_get_webui_page "$WEB_PAGE"

    if [ "$am_webui_page" = "none" ]; then
        echo -e "\n$RD[!] ERROR: Unable to install $TAB_LABEL.$NC"
        flock -u "$FD"
        exit 5
    fi

    cp "$WEB_PAGE" "/www/user/$am_webui_page" 2>/dev/null
    echo "$TAB_LABEL" > "/www/user/${am_webui_page%.asp}.title"
    echo "INSTALLED_PAGE=\"$am_webui_page\"" >> "$CONFIG"

    if [ ! -f "$TEMP_MENU" ]; then
        cp "$SYSTEM_MENU" /tmp/
        mount -o bind "$TEMP_MENU" "$SYSTEM_MENU"
    fi

    sed -i 'N; /menuName: "Wireless Report SSH"/ { N; N; N; N; N; N; d; }; P; D' "$TEMP_MENU" 2>/dev/null
	sed -i '/tabName:[[:space:]]*"Wireless Report SSH"/d' "$TEMP_MENU" 2>/dev/null

    case "$INJECT" in
        2)
            get_main_fw
            INSERT_DATA="{\
            \nmenuName: \"$TAB_LABEL\",\
            \nindex: \"menu_AiMesh\",\
            \ntab: [\
            \n{url: \"$am_webui_page\", tabName: \"$TAB_LABEL\"},\
            \n{url: \"NULL\", tabName: \"__INHERIT__\"}\
            \n]\
            \n},"
            sed -i "/^.*{[[:space:]]*$/ { N; /menuName: \"$INSERT_BEFORE\",/ i $INSERT_DATA
            }" "$TEMP_MENU"
            sys_log "Mounting Menu $TAB_LABEL as $am_webui_page"
            ;;
        1)
            sed -i "/url: \"javascript:var helpwindow=window.open('\/ext\/shared-jy\/redirect.htm'/i {url: \"$am_webui_page\", tabName: \"$TAB_LABEL\"}," "$TEMP_MENU"
            sys_log "Mounting TAB $TAB_LABEL as $am_webui_page"
            ;;
        *)
            sed -i "/index: \"menu_Wireless\"/,/{url: \"NULL\", tabName: \"__INHERIT__\"}/ s|{url: \"NULL\", tabName: \"__INHERIT__\"}|{url: \"$am_webui_page\", tabName: \"$TAB_LABEL\"},\n&|" "$TEMP_MENU"
            sys_log "Mounting TAB $TAB_LABEL as $am_webui_page"
            ;;
    esac

    umount "$SYSTEM_MENU" && mount -o bind "$TEMP_MENU" "$SYSTEM_MENU"
    umount "/www/user/$am_webui_page" 2>/dev/null
	mount -o bind "$WEB_PAGE" "/www/user/$am_webui_page"

    flock -u "$FD"

    if ! [ -f /tmp/index_style.css ] || ! grep -qF '.menu_Addons { background:' /tmp/index_style.css; then
        umount /www/index_style.css 2>/dev/null
        cp -fp /www/index_style.css /tmp/index_style.css
        echo ".menu_Addons { background: url(ext/shared-jy/addons.png); }" >> /tmp/index_style.css
        mount -o bind /tmp/index_style.css /www/index_style.css
    fi

    WR_JUST_UPDATED="${WR_JUST_UPDATED:-0}" "$REPORT_SCRIPT" >/dev/null 2>&1 &
}

do_uninstall() {
    echo -e "\n$RD[!] WARNING: Removing Wireless Report SSH...$NC\n"
    while true; do
        printf "Are you sure? (y/n): "
        read -r confirm
        case "$confirm" in y|Y) break ;; n|N) return 0 ;; *) freeze ;; esac
    done

    if [ -f "$CONFIG" ]; then . "$CONFIG"; fi
    if mount | grep -q "menuTree.js"; then
		umount -l "$SYSTEM_MENU" >/dev/null 2>&1
		sed -i 'N; /menuName: "Wireless Report SSH"/ { N; N; N; N; N; N; d; }; P; D' "$TEMP_MENU" 2>/dev/null
		sed -i '/tabName:[[:space:]]*"Wireless Report SSH"/d' "$TEMP_MENU" 2>/dev/null
		mount --bind "$TEMP_MENU" "$SYSTEM_MENU"
		sys_log "Unmounting Wireless Report SSH Tab."
		echo -e "\n$BL[*] Removing Wireless Report SSH Tab and restoring defaults...$NC"
	fi
    if [ -n "$INSTALLED_PAGE" ]; then
		umount -l "/www/user/$INSTALLED_PAGE" >/dev/null 2>&1
		rm -f /www/user/"${INSTALLED_PAGE}" >/dev/null 2>&1
        rm -f "/www/user/${INSTALLED_PAGE%.asp}.title" >/dev/null 2>&1
	fi

    sed -i "\|$REPORT_SCRIPT|d" "$PROFILE_ADD" "$SS_FILE" "$SE_FILE" 2>/dev/null
    sed -i "\|#_sshpairs|d" "$SS_FILE" 2>/dev/null
    sed -i "\|#_known_hosts|d" "$SS_FILE" 2>/dev/null
    rm -rf "$INSTALL_DIR" "$WEB_PAGE" "$ERROR_LOG" "$RUNTIME_DB" 2>/dev/null

    uninstall_script="1"
    del_ssh_keys || return 1
    if [ "$KEY_NO" = true ]; then
        echo -e "\n$YL[!] RSS Keys and Fingerprints preserved in /jffs/.ssh$NC"
    fi

	echo -e "\n$GR[+] Success: Wireless Report SSH uninstalled.$NC\n\n"
    send_counter uninst
    sys_log "(v$SCRIPT_VERSION) successfully uninstalled."
	exit 0
}

get_hex_to_ansi() {
    PK='\033[38;5;211m'; LG='\033[38;5;82m'; MP='\033[38;5;133m'
    RD='\033[38;5;196m'; NB='\033[38;5;39m'; OR='\033[38;5;208m'
    YW='\033[38;5;226m'; SB='\033[38;5;75m'; BK='\033[30m'
    WT='\033[38;5;231m'; MT='\033[38;5;86m'; DG='\033[0;90m'
    case "$1" in
        "#0096ff") echo -e "$NB" ;;
        "#30d158") echo -e "$LG" ;;
        "#bf40bf") echo -e "$MP" ;;
        "#ffd60a") echo -e "$YW" ;;
        "#64d2ff") echo -e "$SB" ;;
        "#ff9500") echo -e "$OR" ;;
        "#ff453a") echo -e "$RD" ;;
        "#ffffff") echo -e "$WT" ;;
        "#555555") echo -e "$DG" ;;
        "#ff70a6") echo -e "$PK" ;;
        "#64ffda") echo -e "$MT" ;;
        "#000000") echo -e "$DG" ;;
        *)         echo -e "$NC" ;;
    esac
}

get_hex_ansi_selection() {
    menu_vars; MB=30
    printb "╔══════════════════════════════╗"
    printm "      Hex Color Pallete"
    printb "╠══════════════════════════════╣"
    printm ""
    printm " $NB (1)  Neon-Blue (#0096ff)"
    printm " $LG (2)  Lime-Green (#30d158)"
    printm " $MP (3)  Med-Purple (#bf40bf)"
    printm " $YW (4)  Yellow (#ffd60a)"
    printm " $SB (5)  SkyBlue (#64d2ff)"
    printm " $OR (6)  Orange (#ff9500)"
    printm " $RD (7)  Red (#ff453a)"
    printm " $WT (8)  White (#ffffff)"
    printm " $DG (9)  Dark Gray (#555555)"
    printm " $PK (10) Light-Pink (#ff70a6)"
    printm " $MT (11) Mint-Green (#64ffda)"
    printm " $DG (12) Black (#000000)"
    printm ""
    printb "╚══════════════════════════════╝"
    printf "%b" "$menu_buffer"
    while true; do
        selection
        case "$choice" in
            1)  selected_hex="#0096ff"; selected_ansi="$NB" ;;
            2)  selected_hex="#30d158"; selected_ansi="$LG" ;;
            3)  selected_hex="#bf40bf"; selected_ansi="$MP" ;;
            4)  selected_hex="#ffd60a"; selected_ansi="$YW" ;;
            5)  selected_hex="#64d2ff"; selected_ansi="$SB" ;;
            6)  selected_hex="#ff9500"; selected_ansi="$OR" ;;
            7)  selected_hex="#ff453a"; selected_ansi="$RD" ;;
            8)  selected_hex="#ffffff"; selected_ansi="$WT" ;;
            9)  selected_hex="#555555"; selected_ansi="$DG" ;;
            10) selected_hex="#ff70a6"; selected_ansi="$PK" ;;
            11) selected_hex="#64ffda"; selected_ansi="$MT" ;;
            12) selected_hex="#000000"; selected_ansi="$DG" ;;
            *) freeze 2; continue ;;
        esac
        break
    done
}

set_temp_date() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                 Set Temp Unit & Date Format"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printr "  Current: $DN $DU"                                "Date: $CT  "
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm "                                          [MILITARY]"
        printm "  $N1  USA   ($GR°F$NC)                      ($DATE_USA)"
        printm "  $N2  INTL  ($GR°C$NC)                      ($DATE_INTL)"
        printm "  $N3  ISO   ($GR°C$NC)                    ($DATE_ISO)"
        printm "  $N4  ISO   ($GR°F$NC)                    ($DATE_ISO2)"
        printm ""
        printm "                                         [12-HR AM/PM]"
        printm "  $N5  USA   ($BL°F$NC)                     ($DATE_USA1)"
        printm "  $N6  INTL  ($BL°C$NC)                     ($DATE_INTL1)"
        printm "  $N7  ISO   ($BL°C$NC)                   ($DATE_ISO1)"
        printm "  $N8  ISO   ($BL°F$NC)                   ($DATE_ISO3)"
        printm ""
		printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) NEW_UNIT="USA" ;;
                2) NEW_UNIT="INTL" ;;
                3) NEW_UNIT="ISO" ;;
                4) NEW_UNIT="ISO2" ;;
                5) NEW_UNIT="USA1" ;;
                6) NEW_UNIT="INTL1" ;;
                7) NEW_UNIT="ISO1" ;;
                8) NEW_UNIT="ISO3" ;;
                *) freeze 2; continue ;;
            esac
            sed -i '/REPORT_UNIT=/d' "$CONFIG"
            echo "REPORT_UNIT=\"$NEW_UNIT\"" >> "$CONFIG"
            REPORT_UNIT="$NEW_UNIT"
            menu_time_color
            break
        done
    done
}

do_timedate() {
	local num=${1##*timedate}
	case $num in
		1) NEW_UNIT="USA" ;;
		2) NEW_UNIT="INTL" ;;
		3) NEW_UNIT="ISO" ;;
		4) NEW_UNIT="ISO2" ;;
		5) NEW_UNIT="USA1" ;;
		6) NEW_UNIT="INTL1" ;;
		7) NEW_UNIT="ISO1" ;;
		8) NEW_UNIT="ISO3" ;;
		*) return 1 ;;
	esac
	sed -i '/REPORT_UNIT=/d' "$CONFIG"
	echo "REPORT_UNIT=\"$NEW_UNIT\"" >> "$CONFIG"
	REPORT_UNIT="$NEW_UNIT"
}

set_device_nicknames() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                    Set Device Nicknames"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
		printm "  $N1 Reset to Default Nicknames"
		printm "  $N2 Location-Based Nicknames"
		printm "  $N3 Manual Custom Nicknames"
        printm ""
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        local MAIN_ROUTER MAIN_IP MAIN_CLR node_idx node MODEL IP CLEAN_IP HEX_CLR
        local NODE_CLR OLD_NAME NEW_LOC NODE_LOC OLD_NICK manual_main input_node row_text

        MAIN_ROUTER=$(nvram get productid)
        MAIN_IP=$(nvram get lan_ipaddr)
        MAIN_CLR=$(get_hex_to_ansi "$MAIN_COLOR")

        formatted_main=$(printf "  Main %s -> %s" "$MAIN_IP" "${MAIN_NICK:-$MAIN_ROUTER}")
        row_text="${MAIN_CLR}${formatted_main}$NC"
        printm "$row_text"

        get_node_color() { idx="$1"; echo "$NODE_COLORS" | awk -v i="$idx" '{print $i}'; }
        node_idx=1
        for node in $SSH_NODES; do
            MODEL="${node%%|*}"
            IP="${node#*|}"
            CLEAN_IP="${IP//./_}"
            eval SAVED_NICK=\$NODE_NICK_$CLEAN_IP
            HEX_CLR=$(get_node_color "$node_idx")
            NODE_CLR=$(get_hex_to_ansi "$HEX_CLR")

            formatted_node=$(printf "  Node %s -> %s" "$IP" "${SAVED_NICK:-$MODEL}")
            row_text="${NODE_CLR}${formatted_node}$NC"
            printm "$row_text"

            node_idx=$((node_idx + 1))
        done
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1)
                    echo -e "\n$BL[+] Resetting to hardware defaults...$NC"
                    OLD_NAME="${MAIN_NICK:-$MAIN_ROUTER}"
                    sed -i '/^MAIN_NICK=/d' "$CONFIG"
                    unset MAIN_NICK

                    printf "\n    ${MAIN_CLR}$OLD_NAME -> $MAIN_ROUTER$NC"; sleep 1

                    node_idx=1
                    for node in $SSH_NODES; do
                        MODEL="${node%%|*}"
                        IP="${node#*|}"
                        CLEAN_IP="${IP//./_}"
                        eval OLD_NICK=\$NODE_NICK_$CLEAN_IP
                        sed -i "/^NODE_NICK_$CLEAN_IP=/d" "$CONFIG"
                        eval "unset NODE_NICK_$CLEAN_IP"
                        HEX_CLR=$(echo "$NODE_COLORS" | awk -v i="$node_idx" '{print $i}')
                        NODE_CLR=$(get_hex_to_ansi "$HEX_CLR")

                        printf "\n    ${NODE_CLR}${OLD_NICK:-$MODEL} -> $MODEL$NC"; sleep 1

                        node_idx=$((node_idx + 1))
                    done
                    printf "\n\n$GR[+] Default hardware models restored.$NC\n"
                    ;;
                2)
                    echo -e "\n$BL[*] Updating nicknames with Locations...$NC"
                    OLD_NAME="${MAIN_NICK:-$MAIN_ROUTER}"
                    NEW_LOC=$(nvram get cfg_alias)
                    sed -i '/^MAIN_NICK=/d' "$CONFIG"
                    if [ -n "$NEW_LOC" ]; then
                        #AG-2.9.4
                        echo "MAIN_NICK=\"$(esc_sh "$NEW_LOC")\"" >> "$CONFIG"
                        printf "\n    ${MAIN_CLR}$OLD_NAME -> $NEW_LOC$NC"; sleep 1
                    else
                        unset MAIN_NICK
                        printf "\n    ${MAIN_CLR}$OLD_NAME -> $MAIN_ROUTER (Default)$NC"; sleep 1
                    fi
                    node_idx=1
                    for node in $SSH_NODES; do
                        MODEL="${node%%|*}"
                        IP="${node#*|}"
                        CLEAN_IP="${IP//./_}"
                        eval OLD_NICK=\$NODE_NICK_$CLEAN_IP

                        NODE_LOC=$(cat /jffs/.sys/cfg_mnt/re.info 2>/dev/null |
                        sed 's/},/}\n/g' |
                        grep "$IP" |
                        sed -n 's/.*"alias":"\([^"]*\)".*/\1/p')

                        sed -i "/^NODE_NICK_$CLEAN_IP=/d" "$CONFIG"
                        HEX_CLR=$(echo "$NODE_COLORS" | awk -v i="$node_idx" '{print $i}')
                        NODE_CLR=$(get_hex_to_ansi "$HEX_CLR")
                        if [ -n "$NODE_LOC" ]; then
                            #AG-2.9.4
                            echo "NODE_NICK_$CLEAN_IP=\"$(esc_sh "$NODE_LOC")\"" >> "$CONFIG"
                            printf "\n    ${NODE_CLR}${OLD_NICK:-$MODEL} -> $NODE_LOC$NC"; sleep 1
                        else
                            eval "unset NODE_NICK_$CLEAN_IP"
                            printf "\n    ${NODE_CLR}${OLD_NICK:-$MODEL} -> $MODEL (Default)$NC"; sleep 1
                        fi
                        node_idx=$((node_idx + 1))
                    done
                    printf "\n\n$GR[+] Nicknames updated to Locations...$NC\n"
                    ;;
                3)
                    echo -e "\n$BL[*] Manual Entry Mode$NC"
                    OLD_MAIN="${MAIN_NICK:-$MAIN_ROUTER}"

                    printf "\n  ${MAIN_CLR}Main $MAIN_IP [$OLD_MAIN]:$NC "
                    read -r manual_main

                    if [ -n "$manual_main" ]; then
                        manual_main="${manual_main:0:25}"
                        sed -i '/^MAIN_NICK=/d' "$CONFIG"
                        #AG-2.9.4
                        echo "MAIN_NICK=\"$(esc_sh "$manual_main")\"" >> "$CONFIG"
                    fi
                    node_idx=1
                    for node in $SSH_NODES; do
                        MODEL="${node%%|*}"
                        IP="${node#*|}"
                        CLEAN_IP="${IP//./_}"
                        eval OLD_NICK=\$NODE_NICK_$CLEAN_IP
                        HEX_CLR=$(echo "$NODE_COLORS" | awk -v i="$node_idx" '{print $i}')
                        NODE_CLR=$(get_hex_to_ansi "$HEX_CLR")

                        printf "  ${NODE_CLR}Node $IP [${OLD_NICK:-$MODEL}]:$NC "
                        read -r input_node

                        if [ -n "$input_node" ]; then
                            input_node="${input_node:0:25}"
                            sed -i "/^NODE_NICK_$CLEAN_IP=/d" "$CONFIG"
                            #AG-2.9.4
                            echo "NODE_NICK_$CLEAN_IP=\"$(esc_sh "$input_node")\"" >> "$CONFIG"
                        fi
                        node_idx=$((node_idx + 1))
                    done
                    printf "\n$GR[+] Manual nicknames saved (max 25 chars).$NC\n"
                    ;;
                *)
                    freeze 2; continue ;;
            esac
            pause
            break
        done
    done
}

set_device_colors() {
    local main_name main_ip m_color_hex current_colors total_nodes working_colors i
    local main_display_name main_display_color formatted_main_ip idx node MODEL IP
    local CLEAN_IP active_color nick_var_name node_display_name display_color formatted_ip
    local node_choice default_node_pool next_color target_name target_hex target_node target_ip
    local target_CLEAN_IP target_nick_var target_prompt_color selected_hex new_string step color_choice

    main_name=$(nvram get productid)
    main_ip=$(nvram get lan_ipaddr)
    m_color_hex="" current_colors=""

    if [ -f "$CONFIG" ]; then
        m_color_hex=$(grep "^MAIN_COLOR=" "$CONFIG" | cut -d'"' -f2)
        current_colors=$(grep "^NODE_COLORS=" "$CONFIG" | cut -d'"' -f2)
    fi
    [ -z "$m_color_hex" ] && m_color_hex="$MAIN_COLOR"
    [ -z "$current_colors" ] && current_colors="$NODE_COLORS"
    total_nodes=0
    for node in $SSH_NODES; do total_nodes=$((total_nodes + 1)); done
    working_colors="" i=1
    while [ $i -le $total_nodes ]; do
        c_color=$(echo "$current_colors" | awk -v col="$i" '{print $col}')
        working_colors="${working_colors:+$working_colors }$c_color"
        i=$((i + 1))
    done
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                     Set Device $COLORS"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  Current Device Configuration:"
        printm ""
        main_display_name="${MAIN_NICK:-$main_name}"
        main_display_color=$(get_hex_to_ansi "$m_color_hex")
        formatted_main_ip=$(printf "(%s)" "$main_ip")

        formatted_main2=$(printf "  (0) %-14s %-16s (Main)" "$main_display_name" "($main_ip)")
        local row_text="${main_display_color}${formatted_main2}$NC"
        printm "$row_text"

        idx=1
        for node in $SSH_NODES; do
            MODEL="${node%%|*}"
            IP="${node#*|}"
            CLEAN_IP="${IP//./_}"
            active_color=$(echo "$working_colors" | awk -v col="$idx" '{print $col}')
            nick_var_name="NODE_NICK_${CLEAN_IP}"
            node_display_name=$(eval echo \"\${$nick_var_name}\")
            node_display_name="${node_display_name:-$MODEL}"
            display_color=$(get_hex_to_ansi "$active_color")
            formatted_ip=$(printf "(%s)" "$IP")

           formatted_node2=$(printf "  (%d) %-14s %-16s (Node)" "$idx" "$node_display_name" "($IP)")
           row_text="${display_color}${formatted_node2}$NC"
           printm "$row_text"

            idx=$((idx + 1))
        done
        printm ""
        printm "  $LR Restore Default Colors"
        printm "  $LS Save Changes & Exit"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            SELECTION="\n$NC Select number to change color [${B_COLOR}E=Exit$NC] (${B_COLOR}0-$total_nodes$NC): "
            selection no-c
            node_choice="$choice"
            case "$node_choice" in
                r|R)
                    unset MAIN_COLOR NODE_COLORS
                    device_default_colors
                    m_color_hex="$MAIN_COLOR"
                    working_colors=""
                    local idx=1
                    while [ $idx -le $total_nodes ]; do
                        local next_color=$(echo "$NODE_COLORS" | awk -v col="$idx" '{print $col}')
                        next_color="${next_color:-#30d158}"
                        working_colors="${working_colors:+$working_colors }$next_color"
                        idx=$((idx + 1))
                    done
                    echo -e "$BL\n[+] Colors restored to defaults.$NC"
                    pause
                    continue 2 ;;
                s|S) break 2 ;;
            esac
            case "$node_choice" in ""|*[!0-9]*) freeze 2; continue ;; esac
            if [ "$node_choice" -gt "$total_nodes" ]; then freeze 2; continue; fi
            target_name="" target_hex=""
            if [ "$node_choice" -eq 0 ]; then
                target_name="${MAIN_NICK:-$main_name}"
                target_hex="$m_color_hex"
            else
                #AG-2.9.4
                local lookup_idx=1 l_node l_model l_ip l_clean l_nick_var
                for l_node in $SSH_NODES; do
                    if [ "$lookup_idx" -eq "$node_choice" ]; then
                        l_model="${l_node%%|*}"
                        l_ip="${l_node#*|}"
                        l_clean=$(printf '%s' "$l_ip" | tr '.' '_')
                        l_nick_var="NODE_NICK_${l_clean}"
                        eval "target_name=\"\${$l_nick_var:-$l_model}\""
                        break
                    fi
                    lookup_idx=$((lookup_idx + 1))
                done
                target_hex=$(echo "$working_colors" | awk -v col="$node_choice" '{print $col}')
            fi
            selected_hex=""
            target_prompt_color=$(get_hex_to_ansi "$target_hex")
            echo -e "\n$NC Select a new color for ${target_prompt_color}[${target_name}]:"

            get_hex_to_ansi
            get_hex_ansi_selection

            if [ "$node_choice" -eq 0 ]; then
                m_color_hex="$selected_hex"
            else
                new_string="" step=1
                for hex in $working_colors; do
                    [ "$step" -eq "$node_choice" ] && hex="$selected_hex"
                    new_string="${new_string:+$new_string }$hex"
                    step=$((step + 1))
                done
                working_colors="$new_string"
            fi
            echo -e "\n$selected_ansi[+] [${target_name}] Color changed.$NC"
            pause
            break
        done
    done
    if grep -q "^MAIN_COLOR=" "$CONFIG" 2>/dev/null; then
        sed -i "s|^MAIN_COLOR=.*|MAIN_COLOR=\"$m_color_hex\"|" "$CONFIG"
    else
        echo "MAIN_COLOR=\"$m_color_hex\"" >> "$CONFIG"
    fi
    if grep -q "^NODE_COLORS=" "$CONFIG" 2>/dev/null; then
        sed -i "s|^NODE_COLORS=.*|NODE_COLORS=\"$working_colors\"|" "$CONFIG"
    else
        echo "NODE_COLORS=\"$working_colors\"" >> "$CONFIG"
    fi
    echo -e "$BL\n[+] Device colors successfully saved to CONFIG.$NC"
    pause
}

set_node_order() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                     Node Display Order"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  Current order:"
        printm ""
        get_node_color() { idx="$1"; echo "$NODE_COLORS" | awk -v i="$idx" '{print $i}'; }
        node_idx=1
        for node in $SSH_NODES; do
            MODEL="${node%%|*}"
            IP="${node#*|}"
            CLEAN_IP="${IP//./_}"
            eval SAVED_NICK=\$NODE_NICK_$CLEAN_IP
            HEX_CLR=$(get_node_color "$node_idx")
            NODE_CLR=$(get_hex_to_ansi "$HEX_CLR")

            printm "  $B_COLOR($node_idx) ${NODE_CLR}Node $IP -> ${SAVED_NICK:-$MODEL}$NC"

            node_idx=$((node_idx + 1))
        done
        orig_count=$((node_idx - 1))
        printm ""
        printm "  $LR Reset to default, sort by IP."
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            SELECTION="\n Enter new order by index [${B_COLOR}E=Exit$NC] (e.g., ${B_COLOR}2 1 3$NC): "
            selection no-c
            new_order="$choice"
            [ -z "$new_order" ] && { freeze 2; continue; }
            case "$new_order" in
                r|R)
                    sed -i '/^SSH_NODES=/d' "$CONFIG"
                    printf "\n$B_COLOR[+] Reset node order to default.$NC\n"
                    get_ssh_nodes
                    MESH_NODES=""
                    for node in $AIMESH_NODES; do
                        MESH_NODES="$MESH_NODES $node"
                    done
                    echo "SSH_NODES=\"$MESH_NODES\"" >> "$CONFIG"
                    pause
                    continue 2
                    ;;
            esac
            valid="true"
            entered_count=0
            for idx in $new_order; do
                entered_count=$((entered_count + 1))
                case "$idx" in
                    *[!0-9]*|'')
                        valid="false"
                        ;;
                    *)
                        if [ "$idx" -lt 1 ] || [ "$idx" -gt "$orig_count" ]; then
                            valid="false"
                        fi
                        ;;
                esac
            done
            if [ "$entered_count" -ne "$orig_count" ]; then
                valid="false"
            fi
            if [ "$valid" = "true" ]; then
                unique_check=$(for idx in $new_order; do echo "$idx"; done | sort -n | uniq | wc -l | tr -d ' ')
                if [ "$unique_check" -ne "$orig_count" ]; then
                    freeze 2
                    continue
                fi
                new_ssh_nodes=""
                for idx in $new_order; do
                    current_idx=1
                    for node in $SSH_NODES; do
                        if [ "$current_idx" -eq "$idx" ]; then
                            new_ssh_nodes="$new_ssh_nodes $node"
                            break
                        fi
                        current_idx=$((current_idx + 1))
                    done
                done
                break
            else
                freeze 2
                continue
            fi
        done
        sed -i '/^SSH_NODES=/d' "$CONFIG"
        echo "SSH_NODES=\"$new_ssh_nodes\"" >> "$CONFIG"
        SSH_NODES="$new_ssh_nodes"
        printf "\n$B_COLOR[+] Node order successfully updated!$NC\n"
        pause
    done
}

set_theme() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printr "  Set Theme"                              "Current: $TM1_STAT  "
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1 Original Theme"
        printm "  $N2 Darkmode Theme"
        printm "  $N3 Asus WebUI Theme"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) TM="ORIGINAL" ;;
                2) TM="DARKMODE" ;;
                3) TM="ASUS_WEBUI" ;;
                *) freeze 2; continue ;;
            esac
            if grep -q "^THEME=" "$CONFIG"; then
                sed -i "s/^THEME=.*/THEME=\"$TM\"/" "$CONFIG"
            else
                echo "THEME=\"$TM\"" >> "$CONFIG"
            fi
            break
        done
    done
}

do_change_theme() {
    local num=${1##*theme}
    case $num in
        1) TM="ORIGINAL" ;;
        2) TM="DARKMODE" ;;
        3) TM="ASUS_WEBUI" ;;
        *) return 1 ;;
    esac
    if grep -q "^THEME=" "$CONFIG"; then
        sed -i "s/^THEME=.*/THEME=\"$TM\"/" "$CONFIG"
    else
        echo "THEME=\"$TM\"" >> "$CONFIG"
    fi
}

set_options() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                      Report Options"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1  Toggle Runtime Tracking: ($RT_STAT)"
        printm "  $N2  Toggle Wireless Backhaul: ($WB_STAT)"
        printm "  $N3  Configure Uptime Alert Pulse: ($UP_STAT)"
        printm "  $N4  Toggle IP Column Padding: ($PD_STAT)"
        printm "  $N5  Toggle Node Hostname Display: ($HN_STAT)"
        printm "  $N6  Toggle Loading Table Headers: ($TH_STAT)"
        printm "  $N7  Toggle WiFi Radio Temps: ($WF_STAT)"
        printm "  $N8  Configure RSSI Tooltip History: ($CH)"
        printm "  $N9  Toggle Show Firmware: ($SF)"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) set_runtime_tracking ;;
                2) do_backhaul ;;
                3) set_uptime_pulse ;;
                4) set_ip_padding ;;
                5) do_host_color ;;
                6) do_tableheaders ;;
                7) do_radiotemps ;;
                8) set_rssi_tooltip ;;
                9) do_showfirmware ;;
                *) freeze 2; continue ;;
            esac
            break
        done
    done
}

set_runtime_tracking() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                     Runtime Tracking"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1 Toggle Runtime Tracking: ($RT_STAT)"
        printm "  $N2 Log Stats to Syslog: ($WS_STAT)"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) do_runtime_tracking ;;
                2) do_runtime_tracking_log ;;
                *) freeze 2; continue ;;
            esac
            break
        done
    done
}

do_runtime_tracking() {
    case "$RTIME" in
        1) NEW_RTIME="0"; rm -f "$RUNTIME_DB" 2>/dev/null ;;
        *) NEW_RTIME="1" ;;
    esac
    if grep -q "RTIME=" "$CONFIG"; then
        sed -i "s/RTIME=.*/RTIME=\"$NEW_RTIME\"/" "$CONFIG"
    else
        echo "RTIME=\"$NEW_RTIME\"" >> "$CONFIG"
    fi
    if [ "$NEW_RTIME" = "0" ]; then
        if grep -q "RTIME_LOG=" "$CONFIG"; then
            sed -i "s/RTIME_LOG=.*/RTIME_LOG=\"0\"/" "$CONFIG"
        else
            echo "RTIME_LOG=\"0\"" >> "$CONFIG"
        fi
    fi
}

#AG-2.9.4
do_runtime_logcheck() {
    if [ "$NEW_RTIME" = "1" ] && [ "$RTIME_LOG" != "1" ]; then
        do_runtime_tracking_log
    fi
}

do_runtime_tracking_log() {
    case "$RTIME_LOG" in
        1) NEW_LOG="0" ;;
        *) NEW_LOG="1" ;;
    esac
    if grep -q "RTIME_LOG=" "$CONFIG"; then
        sed -i "s/RTIME_LOG=.*/RTIME_LOG=\"$NEW_LOG\"/" "$CONFIG"
    else
        echo "RTIME_LOG=\"$NEW_LOG\"" >> "$CONFIG"
    fi
    if [ "$RTIME" != "1" ]; then
        if grep -q "RTIME=" "$CONFIG"; then
            sed -i "s/RTIME=.*/RTIME=\"1\"/" "$CONFIG"
        else
            echo "RTIME=\"1\"" >> "$CONFIG"
        fi
    fi
}

do_backhaul() {
    if grep -q "^BACKHAUL=" "$CONFIG"; then
        case "$BACKHAUL" in 1) NEW_BH="0" ;; *) NEW_BH="1" ;; esac
        sed -i "s/^BACKHAUL=.*/BACKHAUL=\"$NEW_BH\"/" "$CONFIG"
    else
        echo 'BACKHAUL="1"' >> "$CONFIG"
    fi
}

set_uptime_pulse() {
    while true; do
        echo -e "\n (${GR}0$NC) disable      (${GR}15$NC)def      (${GR}1440$NC) max "
        printf " Enter alert interval in mins [${B_COLOR}E=exit$NC]: "
        read -r user_mins
        case "$user_mins" in e|E) break 2 ;; ""|*[!0-9]*) freeze 3; continue ;; esac
        if [ "$user_mins" -le 1440 ]; then NEW_MINS="$user_mins"
            if grep -q "PULSE_MINS=" "$CONFIG"; then
                sed -i "s/PULSE_MINS=.*/PULSE_MINS=\"$NEW_MINS\"/" "$CONFIG"
            else
                echo "PULSE_MINS=\"$NEW_MINS\"" >> "$CONFIG"
            fi
            break 2
        else
            freeze 3
            continue
        fi
    done
    pause
}

do_uptime_pulse() {
    local mins=${1##*utpulse}
    case "$mins" in
        ""|*[!0-9]*) return 1 ;;
    esac
    [ "$mins" -le 1440 ] || return 1
    if [ -f "$CONFIG" ] && grep -q "^PULSE_MINS=" "$CONFIG"; then
        sed -i "s/^PULSE_MINS=.*/PULSE_MINS=\"$mins\"/" "$CONFIG"
    else
        echo "PULSE_MINS=\"$mins\"" >> "$CONFIG"
    fi
}

set_ip_padding() {
    while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printr "  IP Column Padding"                     "Current: ($PD_STAT)  "
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1 192.168.50.3                          ($PD3)"
        printm "  $N2 192.168.50.003                       ($PD2)"
        printm "  $N3 192.168.050.003                    ($PD1)"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) NEW_PAD="0" ;;
                2) NEW_PAD="1" ;;
                3) NEW_PAD="2" ;;
                *) freeze 2; continue ;;
            esac
            break
        done
        if grep -q "IPPAD=" "$CONFIG"; then
        sed -i "s/IPPAD=.*/IPPAD=\"$NEW_PAD\"/" "$CONFIG"
        else
            echo "IPPAD=\"$NEW_PAD\"" >> "$CONFIG"
        fi
    done
}

do_ippadding() {
    local num=${1##*ippadding}
    case $num in
        1) NEW_PAD="0" ;;
        2) NEW_PAD="1" ;;
        3) NEW_PAD="2" ;;
        *) return 1 ;;
    esac
    if grep -q "IPPAD=" "$CONFIG"; then
        sed -i "s/IPPAD=.*/IPPAD=\"$NEW_PAD\"/" "$CONFIG"
    else
        echo "IPPAD=\"$NEW_PAD\"" >> "$CONFIG"
    fi
}

do_host_color() {
    if grep -q "HOSTNAME_COLOR=" "$CONFIG"; then
        case "$HOSTNAME_COLOR" in 1) NEW_HC="0" ;; *) NEW_HC="1" ;; esac
        sed -i "s/HOSTNAME_COLOR=.*/HOSTNAME_COLOR=\"$NEW_HC\"/" "$CONFIG"
    else
        echo 'HOSTNAME_COLOR="1"' >> "$CONFIG"
    fi
}

do_tableheaders() {
    if grep -q "TABLE_HEADERS=" "$CONFIG"; then
        case "$TABLE_HEADERS" in 1) NEW_TH="0" ;; *) NEW_TH="1" ;; esac
        sed -i "s/TABLE_HEADERS=.*/TABLE_HEADERS=\"$NEW_TH\"/" "$CONFIG"
    else
        echo 'TABLE_HEADERS="0"' >> "$CONFIG"
    fi
}

#AG-2.9.4
do_radiotemps() {
    if grep -qE '^[[:space:]]*RADIO_TEMPS=' "$CONFIG"; then
        case "$RADIO_TEMPS" in 1) NEW_WF="0" ;; *) NEW_WF="1" ;; esac
        sed -i "s/^[[:space:]]*RADIO_TEMPS=.*/RADIO_TEMPS=\"$NEW_WF\"/" "$CONFIG"
        RADIO_TEMPS="$NEW_WF"
    else
        echo 'RADIO_TEMPS="0"' >> "$CONFIG"
        RADIO_TEMPS="0"
    fi
}

set_rssi_tooltip() {
	while true; do
		show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                Config RSSI Tooltip History"
		printb "╠═════════════════════════════════════════════════════════════╣"
		printm ""
		printm "  $N1 Toggle RSSI History: [$CH]"
		printm "  $N2 Set History Depth:   [$CE] entries"
		printm "  $N3 Toggle Timestamps:   [$TS]"
		printm ""
		printm "  $LS Save Changes & Exit"
		printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1)
                    case "$CUR_RS_HIST" in 1) CUR_RS_HIST="0" ;; *) CUR_RS_HIST="1" ;; esac
                    ;;
                2)
                    while true; do
                        printf "\n$NC Enter new depth (${B_COLOR}5-20$NC) [Current: $CE]: "
                        read -r new_depth
                        case "$new_depth" in *[!0-9]*|"") freeze 2; continue ;; esac
                        if [ "$new_depth" -ge 5 ] && [ "$new_depth" -le 20 ]; then
                            CUR_ENTRIES="$new_depth"
                            break 2
                        else
                            freeze 2
                            continue
                        fi
                    done
                    ;;
                3)
                    case "$CUR_DATE" in 1) CUR_DATE="0" ;; *) CUR_DATE="1" ;; esac
                    ;;
                s|S)
                    RS_HIST="$CUR_RS_HIST"
                    RS_HIST_ENTRIES="$CUR_ENTRIES"
                    RS_HIST_DATE="$CUR_DATE"
                    for var in RS_HIST RS_HIST_ENTRIES RS_HIST_DATE; do
                        eval "val=\$${var}"
                        if grep -q "^$var=" "$CONFIG"; then
                            sed -i "s|^$var=.*|$var=\"$val\"|" "$CONFIG"
                        else
                            echo "$var=\"$val\"" >> "$CONFIG"
                        fi
                    done
                    echo -e "\n$GR[+] Configuration saved.$NC"
                    pause
                    break 2
                    ;;
                *)
                    freeze 2
                    continue ;;
            esac
            break
        done
    done
    unset CUR_RS_HIST CUR_ENTRIES CUR_DATE
}

do_rssi_history() {
    if [ "$RS_HIST" = "1" ]; then
        RS_HIST="0"
    else
        RS_HIST="1"
    fi
    if grep -q "^RS_HIST=" "$CONFIG"; then
        sed -i "s|^RS_HIST=.*|RS_HIST=\"$RS_HIST\"|" "$CONFIG"
    else
        echo "RS_HIST=\"$RS_HIST\"" >> "$CONFIG"
    fi
}

do_showfirmware() {
    if grep -q "SHOW_FW=" "$CONFIG"; then
        case "$SHOW_FW" in 1) NEW_SF="0" ;; *) NEW_SF="1" ;; esac
        sed -i "s/SHOW_FW=.*/SHOW_FW=\"$NEW_SF\"/" "$CONFIG"
    else
        echo 'SHOW_FW="0"' >> "$CONFIG"
    fi
}

set_border_color() {
    echo -e "\n$B_COLOR Select Logo/Menu Border Color:"
    get_hex_to_ansi
    get_hex_ansi_selection
    B_COLOR="$selected_ansi"
    if [ -f "$CONFIG" ]; then sed -i '/^B_COLOR=/d' "$CONFIG"; fi
    echo "B_COLOR=\"$B_COLOR\"" >> "$CONFIG"
    printf "\n$B_COLOR[+] Logo/Menu Border Color changed.$NC"
    menu_time_color
    pause
}

set_github_branch() {
    while true; do
        get_github_source
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                      Set Github Branch"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printr "  Branch: [$BN]"                                    "$CURRENT  "
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1 main (JB1366)"
        printm "  $N2 Development (JB1366)"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1) NEW_BRANCH="0" ;;
                2) NEW_BRANCH="1" ;;
                *) freeze 2; continue ;;
            esac
            break
        done

        PREV_BRANCH="${BRANCH:-0}"
        BRANCH="$NEW_BRANCH"

        if grep -q "^BRANCH=" "$CONFIG"; then
            sed -i "s/^BRANCH=.*/BRANCH=\"$BRANCH\"/" "$CONFIG"
        else
            echo "BRANCH=\"$BRANCH\"" >> "$CONFIG"
        fi
        check_github
        printf "$NC\nPress $B_COLOR[Enter]$NC to switch to [$BN] branch & restart script..."
        read -r restart
        if do_update; then
            exec "$REPORT_SCRIPT" install "$@"
        else
            echo -e "\n$RD[!]Error: Branch update failed! Reverting to previous branch...$NC" >&2
            BRANCH="$PREV_BRANCH"
            if grep -q "^BRANCH=" "$CONFIG"; then
                sed -i "s/^BRANCH=.*/BRANCH=\"$BRANCH\"/" "$CONFIG"
            else
                echo "BRANCH=\"$BRANCH\"" >> "$CONFIG"
            fi
            get_github_source
            pause
        fi
    done
}

file_viewer() {
    local title="$1"
    local log_file="$2"
    local viewer="${3:-log2}"
    local total_width=63
    local decorated=" $title "
    local title_len=${#decorated}
    local pad_total=$(( total_width - title_len ))
    [ $pad_total -lt 0 ] && pad_total=0
    local left_pad=$(( pad_total / 2 ))
    local right_pad=$(( pad_total - left_pad ))
    local top_line=""
    local i=0
    while [ $i -lt $left_pad ]; do
        top_line="${top_line}═"
        i=$((i + 1))
    done
    top_line="${top_line}${decorated}"
    i=0
    while [ $i -lt $right_pad ]; do
        top_line="${top_line}═"
        i=$((i + 1))
    done
    local btm_line=""
    i=0
    while [ $i -lt $total_width ]; do
        btm_line="${btm_line}═"
        i=$((i + 1))
    done
    echo -e "\n$B_COLOR$top_line$NC\n"
    if [ -f "$log_file" ]; then LOG="$log_file"; $viewer; else not_found; fi
    echo -e "\n$B_COLOR$btm_line$NC"
}

go_developer() {
     while true; do
        show_header; get_usb
        printb "╔═════════════════════════════════════════════════════════════╗"
        printm "                      Developers Menu"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm ""
        printm "  $N1  Mount WR TAB  --> menu_wireless"
        printm "  $N2  Mount WR TAB  --> menu_addons"
        printm "  $N3  Mount WR Menu --> before $B_COLOR$INSERT_BEFORE$NC"
        printm "  $N4  Mount WR Menu before $B_COLOR<#ETAG#>$NC --> menuTree"
        printm "  $N5  Unmount/Remove WR TAB/Menu  --> $B_COLOR$INSTALLED_PAGE$NC"
        printm "  $N6  View menuTree - /tmp/menuTree.js"
        printb "╠═════════════════════════════════════════════════════════════╣"
        printm "  $N7  View CONFIG - webui-ssh.conf"
        printm "  $N8  View profile.add - /jffs/configs/profile.add"
        printm "  $N9  View services-start - /jffs/scripts/services-start"
        printm "  $N10 View service-event - /jffs/scripts/service-event"
        printm "  $N11 View firewall-start - /jffs/scripts/firewall-start"
        printm "  $N12 View iptables - iptables -L -v -n --line-numbers"
        printm "  $N13 View syslog - /jffs/syslog.log"
        printm "  $N14 View iocmon - $ROOT_PATH/iocmon.d/iocmon.log"
        printm "  $N15 View Cron Jobs - cru l(ist)"
        printm "  $N16 View WAN IP Change Log (Wicens)"
        printm ""
        printm "  $LQ  Power Exit from any Selection Prompt"
        printm "  $LZ  Return to 'Main Menu' from anywhere"
        printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1|2|3)
                    case "$choice" in
                        3)
                            INJECT="2"
                            MESSAGE="Menu injection before $B_COLOR$INSERT_BEFORE$NC applied."
                            ;;
                        2)
                            INJECT="1"
                            MESSAGE="TAB injection into $B_COLOR'menu_addons'$NC applied."
                            ;;
                        1)
                            INJECT=""
                            MESSAGE="TAB injection into $B_COLOR'menu_Wireless'$NC applied."
                            ;;
                    esac
                    if grep -q "INJECT=" "$CONFIG"; then
                        sed -i "s/INJECT=.*/INJECT=\"$INJECT\"/" "$CONFIG"
                    else
                        echo "INJECT=\"$INJECT\"" >> "$CONFIG"
                    fi
                    echo -e "\n$B_COLOR[!]$NC $MESSAGE"
                    mount_webpage
                    restart_httpd
                    pause
                    break
                    ;;
                4)
                    echo -e "\nCurrent Insert Before menuName: $B_COLOR$INSERT_BEFORE$NC"
                    printf "\nEnter menuName $B_COLOR<#ETAG#>$NC to insert WR Menu before [${B_COLOR}E=Exit$NC]: "
                    read -r choice
                    case "$choice" in e|E) break ;; q|Q) goodbye ;; z|Z) install_menu ;; esac
                    if [ -n "$choice" ]; then
                        INSERT_BEFORE="$choice"
                        echo -e "\nUpdated to: $B_COLOR$INSERT_BEFORE$NC"
                    else
                        echo -e "\nKept current value: $B_COLOR$INSERT_BEFORE$NC"
                    fi
                    if [ -f "$CONFIG" ]; then
                        if grep -q "^INSERT_BEFORE=" "$CONFIG"; then
                            sed -i "s|^INSERT_BEFORE=.*|INSERT_BEFORE=\"$INSERT_BEFORE\"|" "$CONFIG"
                        else
                            echo "INSERT_BEFORE=\"$INSERT_BEFORE\"" >> "$CONFIG"
                        fi
                    fi
                    ;;
                5)
                    if [ ! -f "$CONFIG" ] || ! grep -q "^INSTALLED_PAGE=" "$CONFIG"; then
                        echo -e "\n$YL[!] No page exists to unmount.$NC"
                        pause
                        break
                    fi
                    printf "\n$B_COLOR[!]$NC Unmounting $B_COLOR$INSTALLED_PAGE$NC..."
                    if mount | grep -q "menuTree.js"; then
                        umount -l "$SYSTEM_MENU" >/dev/null 2>&1
                        sed -i 'N; /menuName: "Wireless Report SSH"/ { N; N; N; N; N; N; d; }; P; D' "$TEMP_MENU" 2>/dev/null
                        sed -i '/tabName:[[:space:]]*"Wireless Report SSH"/d' "$TEMP_MENU" 2>/dev/null
                        mount --bind "$TEMP_MENU" "$SYSTEM_MENU"
                        sys_log "Unmounting Wireless Report SSH page."
                    fi
                    if [ -n "$INSTALLED_PAGE" ]; then
                        umount -l "/www/user/$INSTALLED_PAGE" >/dev/null 2>&1
                        rm -f /www/user/"${INSTALLED_PAGE}" >/dev/null 2>&1
                        rm -f "/www/user/${INSTALLED_PAGE%.asp}.title" >/dev/null 2>&1
                        rm -f "$WEB_PAGE" >/dev/null 2>&1
                        sed -i '/^INSTALLED_PAGE=/d' "$CONFIG" >/dev/null 2>&1
                    fi
                    INSTALLED_PAGE=""
                    restart_httpd
                    echo -e "\n\n$B_COLOR[!] Wireless Report SSH successfully removed."
                    sys_log "Wireless Report SSH successfully removed."
                    pause
                    break
                    ;;
                6)
                    file_viewer "menuTree.js" "$TEMP_MENU"
                    ;;
                7)
                    #AG-2.9.4
                    awk -F= '/^[A-Za-z_][A-Za-z0-9_]*=/ { val[$1]=$0; next } { print } END { for (k in val) print val[k] }' "$CONFIG" |
                    sort -o "${CONFIG}.tmp" && mv -f "${CONFIG}.tmp" "$CONFIG"
                    file_viewer "CONFIG" "$CONFIG"
                    ;;
                8)
                    file_viewer "profile.add" "$PROFILE_ADD"
                    ;;
                9)
                    file_viewer "services-start" "$SS_FILE"
                    ;;
                10)
                    file_viewer "service-event" "$SE_FILE"
                    ;;
                11)
                    file_viewer "firewall-start" "/jffs/scripts/firewall-start"
                    ;;
                12)
                    LOG="/tmp/iptables_view.log"
                    iptables -L -v -n --line-numbers > "$LOG" 2>&1
                    file_viewer "iptables" "$LOG"
                    rm -f "$LOG" 2>/dev/null
                    ;;
                13)
                    file_viewer "syslog.log" "/jffs/syslog.log" log_tail
                    ;;
                14)
                    file_viewer "iocmon.log" "$ROOT_PATH/iocmon.d/state/iocmon.log" log_tail
                    ;;
                15)
                    {
                        if [ -z "$(cru l)" ]; then
                            printf " (there are no cron jobs set at the moment)\n"
                        else
                            printf " .---------------- minute       (0 - 59)\n |  .------------- hour         (0 - 23)\n |  |  .---------- day of month (1 - 31)\n"
                            printf " |  |  |  .------- month        (1 - 12) OR Jan,Feb,mar ...\n |  |  |  |  .---- day of week  (0 - 6) Sunday = 0 or 7, OR Sun,mon,Tue ...\n"
                            printf " |  |  |  |  |\n *  *  *  *  *  command to be executed  #job_name#  ( * = every ... )\n\n"
                            cru l | sed 's/^/ /'
                        fi
                    } > /tmp/wireless_cron.txt
                    file_viewer "Cron Jobs" "/tmp/wireless_cron.txt"
                    rm -f /tmp/wireless_cron.txt 2>/dev/null
                    pause
                    break
                    ;;
                16)
                    TMP_LOG="/jffs/addons/wicens/wicens.log"
                    WAN_LOG="/tmp/wan_ip_changes.log"
                    if [ -f "$TMP_LOG" ]; then
                        grep -F "WAN IP has changed to" "$TMP_LOG" \
                            | sed -E 's/wicens\[[0-9]+\]:[[:space:]]*//; s/[[:alnum:]_-]+[[:space:]]*:[[:space:]]*(WAN IP has changed to )/\1/g' \
                            > "$WAN_LOG"
                        file_viewer "WAN IP Log" "$WAN_LOG"
                        rm -f "$WAN_LOG" 2>/dev/null
                    else
                        file_viewer "WAN IP Log" "$WAN_LOG"
                    fi
                    ;;
                *)
                    freeze 2
                    continue ;;
            esac
            pause
            break
        done
    done
}

set_ssh_config() {
	while true; do
        show_header
        printb "╔═════════════════════════════════════════════════════════════╗"
		printm "                       SSH Environment"
		printb "╠═════════════════════════════════════════════════════════════╣"
		printr "  SSH-Key: $KEY"                                 "Port: $PORT  "
		printb "╠═════════════════════════════════════════════════════════════╣"
		printm ""
		printm "  $N1  Generate RSA Keys & Provision AiMesh Nodes"
		printm "  $N2  Provision Main Router Only"
		printm "  $N3  Remove RSA Keys"
		printm "  $N4  View Authorized Keys"
		printm "  $N5  View Known Hosts"
		printm "  $N6  View SSH Error Log"
		printm "  $N7  Node Authentication"
		printm ""
        printb "╚═════════════════════════════════════════════════════════════╝"
        printf "%b" "$menu_buffer"
        while true; do
            selection
            case "$choice" in
                1)
                    get_ssh_keys
                    case "$install" in 1) return 0 ;; esac
                    exit 0
                    ;;
                2)
                    echo -e "\n$GR[+] Setting Up Router-Only...$NC"
                    sed -i '/^SSH_NODES=/d' "$CONFIG"
                    echo 'SSH_NODES=" "' >> "$CONFIG"
                    pause
                    return
                    ;;
                3|4|5|6|7)
                    froze || continue
                    case "$choice" in
                        3)
                            del_ssh_keys ;;
                        4)
                            custom_auth_keys() { tr '>' '\n' < "/root/.ssh/authorized_keys"; echo ""; }
                            file_viewer "Authorized Keys" "/root/.ssh/authorized_keys" custom_auth_keys
                            pause ;;
                        5)
                            file_viewer "Known Hosts" "/jffs/.ssh/known_hosts"
                            pause ;;
                        6)
                            file_viewer "SSH Error Log" "$ERROR_LOG"
                            if [ -f "$ERROR_LOG" ]; then
                                while true; do
                                    printf "\nRemove error log? (y/n): "
                                    read -r rm_log
                                    case "$rm_log" in
                                        y|Y)
                                            rm -f "$ERROR_LOG"
                                            echo -e "\n$GR[✓] Error log removed.$NC"
                                            pause
                                            break 2 ;;
                                        n|N)
                                            break 2 ;;
                                        *)
                                            freeze 2 ;;
                                    esac
                                done
                            fi
                            pause ;;
                        7)
                            node_auth ;;
                    esac
                    break ;;
                *)
                    freeze 2
                    continue ;;
            esac
        done
	done
}

get_ssh_keys() {
    if [ -f "$SSH_KEY" ]; then
        echo -e "\n$YL[!] RSA Keys already exist.$NC"
        pause
        break
    fi

    if [ -f "/jffs/.ssh/id_dropbear" ] && [ ! -f "/root/.ssh/id_dropbear" ]; then
		while true; do
            printf "$BL\n[i]$NC Stored RSA key detected in $BL/jffs/.ssh/$NC Proceed? (y/n): "
            read -r update
            case "$update" in y|Y) break ;; n|N) break 2 ;; *) freeze 2 ;; esac
        done
        echo -e "\n$GR[!] Linking and configuring...$NC\n"
        echo -e "\n$GR[+] Public key to enter in WebUI:$NC\n"
        if [ -f "/jffs/.ssh/id_dropbear" ]; then
            dropbearkey -y -f "/jffs/.ssh/id_dropbear" | grep "^ssh-rsa"
        elif [ -f "/jffs/.ssh/id_dropbear.pub" ]; then
            cat "/jffs/.ssh/id_dropbear.pub"
        elif [ -f "$SSH_KEY" ]; then
            dropbearkey -y -f "$SSH_KEY" | grep "^ssh-rsa"
        fi
	fi

    if [ ! -f "/jffs/.ssh/id_dropbear" ]; then
        while true; do
            printf "$NC\nDo you want to create RSA Keys (y/n): "
            read -r update
            case "$update" in y|Y) break ;; n|N) return 0 ;; *) freeze 2 ;; esac
        done
        echo -e "\n$GR[i] Creating RSA Key in /jffs/.ssh/$NC\n"
        mkdir -p /jffs/.ssh
        dropbearkey -t rsa -f /jffs/.ssh/id_dropbear
    fi

    rm -f /jffs/.ssh/known_hosts /root/.ssh/known_hosts >/dev/null 2>&1
    mkdir -p /root/.ssh
    cp /jffs/.ssh/id_dropbear /root/.ssh/id_dropbear
    echo -e "\n$BL[i] Copying /jffs/.ssh/id_dropbear to /root/.ssh/id_dropbear$NC\n"
    SSH_KEY="/root/.ssh/id_dropbear"

    if [ ! -f "$SS_FILE" ]; then echo "#!/bin/sh" > "$SS_FILE" && chmod 755 "$SS_FILE"; fi
    if ! grep -q "#_sshpairs" "$SS_FILE"; then
        echo -e "\n$GR[+] Adding RSA Key to services-start for persistence on reboots...$NC\n"
        echo "cp /jffs/.ssh/id_dropbear /tmp/home/root/.ssh/id_dropbear #_sshpairs persistence" >> "$SS_FILE"
    fi
    if ! grep -q "#_known_hosts" "$SS_FILE"; then
        echo -e "\n$GR[+] Adding known_hosts to services-start for persistence on reboots...$NC\n"
        echo "cp /jffs/.ssh/known_hosts /tmp/home/root/.ssh/known_hosts #_known_hosts persistence" >> "$SS_FILE"
    fi

    echo -e "$B_COLOR═══════════════════════════════════════════════════════════════$NC"
    echo -e "                     ACTION REQUIRED NOW"
    echo -e "$B_COLOR═══════════════════════════════════════════════════════════════$NC"
    echo -e ""
    echo -e "[*] STEP 1: To complete Key Generation, paste the displayed public key"
    echo -e "[*]         into WebUI > Administration > System > Authorized Keys"
    echo -e "[*] STEP 2: Click 'Apply' in the WebUI"
    echo -e "$YL"
    echo -e "[*] After clicking 'Apply' in WebUI, SSH session will end,"
    echo -e "    and you will still need to finish Step 3.$NC"
    echo -e ""
    echo -e "[*] STEP 3: Go to Asus WebGUI > AiMesh > System Settings > Press System Reboot"
    echo -e "$YL"
    echo -e "[*] After system reboot, reconnect via SSH/PuTTY, run:"
    echo -e "    /jffs/addons/wirelessreport-ssh/wirelessreport-ssh.sh install"
    echo -e "    then select Main Menu option #10, and node auth option #7"
    echo -e "    to authenticate the nodes.$NC\n\n"
    return 0
}

del_ssh_keys() {
	if [ -f "$SSH_KEY" ]; then
		echo -e "\n$YL[!] RSA Keys exist.$NC\n"
        KEY_NO=false
        while true; do
            if [ "$uninstall_script" = "1" ]; then
                printf "Uninstalling Wireless Report SSH, Do you want to delete RSA Keys? (y/n): "
                read -r delete
            else
                printf "Do you want to delete Keys? (y/n): "
                read -r delete
            fi
            case "$delete" in
                y|Y)
                    break ;;
                n|N)
                    if [ "$uninstall_script" = "1" ]; then
                        KEY_NO=true
                    fi
                    return 0 ;;
                *)
                    freeze ;;
            esac
        done
	else
		echo -e "\n$YL[!] No active RSA keys found to delete.$NC"
		if [ "$uninstall_script" = "1" ]; then
            return 0
        fi
        pause
        return 0
	fi

    echo -e "\n$GR[+] Public key to remove from WebUI:$NC\n"
	if [ -f "/jffs/.ssh/id_dropbear" ]; then
		dropbearkey -y -f "/jffs/.ssh/id_dropbear" | grep "^ssh-rsa"
	elif [ -f "/jffs/.ssh/id_dropbear.pub" ]; then
		cat "/jffs/.ssh/id_dropbear.pub"
	elif [ -f "$SSH_KEY" ]; then
		dropbearkey -y -f "$SSH_KEY" | grep "^ssh-rsa"
	fi

    echo -e "\n$GR[+] Purging RSA key footprint from environment...$NC"
    rm -f "/jffs/.ssh/id_dropbear" "/jffs/.ssh/id_dropbear.pub" "/root/.ssh/id_dropbear"
    if [ -f "$SS_FILE" ]; then sed -i '/#_sshpairs/d' "$SS_FILE"; fi
    echo -e "\n$GR[✓] RSA Keys removed successfully.$YL\n"
    ssh_init

	echo -e "[*] To complete removal, delete the public key displayed above"
    echo -e "[*] from WebUI > Administration > System > Authorized Keys"
    echo -e "[*] Click 'Apply' in the WebUI, then the SSH session will end.$NC\n\n"

    if [ "$uninstall_script" = "1" ]; then
        return 0
    else
        exit 0
    fi
}

node_auth() {
	if [ ! -s "$SSH_KEY" ]; then
        echo -e "\n$YL[!] RSA Keys not found.$NC"
        pause
        return 0
    fi

    echo -e "\n$GR[✓] RSA Key found at: $WH$SSH_KEY$NC\n"
    echo -e "$B_COLOR═══════════════════════════════════════════════════════════════"
    echo -e "$NC               Verifying Node Authentication                        "
    echo -e "$B_COLOR═══════════════════════════════════════════════════════════════"
    echo -e "                                                                       "
    #AG-2.9.4
    VALID_NODES=""
    any_success=0
    get_ssh_nodes
    if [ -z "$AIMESH_NODES" ]; then
        echo -e "$RD[!] No AiMesh Nodes detected in NVRAM.$NC"
        TOTAL_NODES=0; any_success=0
        ACTION_MSG="Force ROUTER-ONLY configuration"; KEY_LBL="r"
    else
        TOTAL_NODES=$(echo "$AIMESH_NODES" | grep -o "|" | wc -l)
		any_success=0; VALID_NODES=""; new_nodes=0
        for line in $AIMESH_NODES; do
			ROUTER="${line%%|*}"; IP="${line#*|}"
            case "$IP" in ""|"$ROUTER") continue ;; esac
			if [ -z "$ROUTER" ]; then ROUTER="Node_$IP"; fi

            printf "$NC[*] Testing $GR%-14s$NC (%s) " "$ROUTER" "$IP"

            SSH_ERR=$(/usr/bin/ssh -p "$SSH_PORT" -i "$SSH_KEY" -o StrictHostKeyChecking=no -o BatchMode=yes "${NODE_USER}@${IP}" "exit" 2>&1 >/dev/null)
            SSH_RC=$?
			if [ -n "$SSH_ERR" ]; then
                #AG-2.9.4
                echo "$SSH_ERR" | while read -r err_line; do ssh_error_log "$err_line"; done
            fi

            if [ "$SSH_RC" -eq 0 ]; then
				echo -e "$GR[✓] AUTHENTICATED$NC"
				any_success=$((any_success + 1))
				VALID_NODES="$VALID_NODES $ROUTER|$IP"
                #AG-2.9.4
                if ! awk -v ip="$IP" '$1 == ip || index($1, ip ",") == 1 || index($1, "[" ip "]") == 1 { found=1 } END { exit !found }' /jffs/.ssh/known_hosts 2>/dev/null; then
					echo -ne "    Capturing fingerprint & updating known_hosts "
					dbclient -y -p "$SSH_PORT" "$IP" "exit" > /dev/null 2>&1
                    #AG-2.9.4
                    if awk -v ip="$IP" '$1 == ip || index($1, ip ",") == 1 || index($1, "[" ip "]") == 1 { found=1 } END { exit !found }' /root/.ssh/known_hosts 2>/dev/null; then
                        awk -v ip="$IP" '$1 == ip || index($1, ip ",") == 1 || index($1, "[" ip "]") == 1' /root/.ssh/known_hosts >> /jffs/.ssh/known_hosts
						sort -u /jffs/.ssh/known_hosts -o /jffs/.ssh/known_hosts
						echo -e "$GR[✓] DONE$NC"
                        new_nodes=$((new_nodes + 1))
						TARGET_KEY=$(awk -v ip="$IP" '$1 ~ ip {print $2, $3}' /jffs/.ssh/known_hosts 2>/dev/null)
						if [ -n "$TARGET_KEY" ]; then
                            echo -e "    Node Host Key: $BL$TARGET_KEY$NC"
                        fi
					else
                        echo -e "$RD[✗] FAILED$NC"
                    fi
				fi
			else
				if echo "$SSH_ERR" | grep -q "No auth methods"; then
                    echo -e "$RD[✗] Failed: Invalid Username or SSH Key.$NC"
				elif
                    echo "$SSH_ERR" | grep -q "Connection refused"; then
                        echo -e "$RD[✗] Failed: SSH Connection refused.$NC"
				else
                    echo -e "$RD[✗] Failed: Unknown connection issue.$NC"
                fi
			fi
		done
    fi

    sed -i '/SSH_NODES=/d' "$CONFIG"
    if [ -z "$VALID_NODES" ]; then
        echo 'SSH_NODES=" "' >> "$CONFIG"
    else
        echo "SSH_NODES=\"$VALID_NODES\"" >> "$CONFIG"
    fi
    if [ "$any_success" -gt 0 ] && [ "$any_success" -eq "$TOTAL_NODES" ]; then
        echo -e "\n$GR[✓] All nodes ($any_success/$TOTAL_NODES) authenticated successfully!$NC"
        if [ "$new_nodes" -gt 0 ]; then
            [ "$new_nodes" -eq 1 ] && suffix="" || suffix="s"
            echo -e "\n$YL[!] $new_nodes new node$suffix successfully authenticated.$NC"
        fi
        pause
        return 0
    else
        if [ "$any_success" -gt 0 ]; then
            echo -e "\n$YL[!] Partial Success: Only $any_success of $TOTAL_NODES nodes authenticated.$NC"
            ACTION_MSG="Continue with current nodes only"
            KEY_LBL="$LC"
        else
            echo -e "\n$RD[!] CRITICAL: SSH authentication failed on all nodes.$NC"
            ACTION_MSG="Force ROUTER-ONLY configuration"
            KEY_LBL="$LR"
        fi
        echo -e "\n Choices:\n"
        echo -e "  $BL(Enter)$NC Retry authentication"
        echo -e "  $BL$KEY_LBL$NC     $ACTION_MSG"
        echo -e "  $LE     Exit to main menu\n"
        selection
        case "$choice" in
            [rR]|[cC])
                echo -e "\n\n$YL[!] $ACTION_MSG...$NC\n"
                if [ "$any_success" -eq 0 ]; then
                    sed -i '/SSH_NODES=/d' "$CONFIG"
                    echo 'SSH_NODES=" "' >> "$CONFIG"
                fi
                echo -e "$GR[✓] Environment configuration locked in.$NC"
                pause
                return 0
                ;;
            *)
                printf "\n$BL[i] Retrying authentication...$NC"; sleep 5
                echo -e ""
                node_auth
                return 0
                ;;
        esac
    fi
}

#AG-2.9.4
esc_sh() {
    printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g; s/\$/\\$/g; s/`/\\`/g'
}

freeze() { printf "\033[%dA\033[J" "${1:-1}"; }

goodbye() { clear; hasta_la_vista; exit 0; }

log2() { awk -v bc="$B_COLOR" -v nc="$NC" '{printf "%s[%02d]%s  %s\n", bc, NR, nc, $0}' "$LOG" | more; }

log_tail() { tail -n 200 "$LOG" | awk -v bc="$B_COLOR" -v nc="$NC" '{printf "%s[%02d]%s  %s\n", bc, NR, nc, $0}' | more; }

not_found() { echo -e "$YL[!] File not found.$NC"; }

pause() { printf "\nPress $B_COLOR[Enter]$NC to return..."; read -r discard; }

restart_httpd() { service restart_httpd >/dev/null 2>&1; killall -HUP httpd >/dev/null 2>&1; }

sys_log() { logger -p user.info -t "Wireless_Report_SSH" "$1"; }

selection() {
    local use_z=true use_e=true use_c=true
    if [ "$1" = "no-c" ]; then use_c=false; fi
    if [ "$1" = "no-e" ]; then use_e=false; fi
    if [ "$2" = "no-z" ]; then use_z=false; fi
    printf "$SELECTION"
    read -r choice
    case "$choice" in
        secret|SECRET) go_developer; break ;;
        dev|DEV) set_github_branch; break ;;
        e|E) if [ "$use_e" = false ]; then goodbye; elif [ "$use_c" = false ]; then break 3; else break 2; fi ;;
        q|Q) goodbye ;;
        z|Z) if [ "$use_z" = true ]; then install_menu; fi ;;
    esac
}

runtime_tracking() {
	if [ "$RTIME" = "1" ]; then
		read -r END_RUNTIME _ < /proc/uptime
		DIFF=$(awk "BEGIN {printf \"%.2f\", $END_RUNTIME - $START_RUNTIME}")
		RUNTIME="${DIFF}s"

        if [ ! -f "$RUNTIME_DB" ] || [ "$(wc -w < "$RUNTIME_DB")" -lt 4 ]; then
            echo "0 0 999.99 0.00" > "$RUNTIME_DB"
        fi

        read -r TOTAL_TIME COUNT MIN_TIME MAX_TIME < "$RUNTIME_DB"

        NEW_TOTAL=$(awk "BEGIN {printf \"%.2f\", $TOTAL_TIME + $DIFF}")
		NEW_COUNT=$((COUNT + 1))
		AVERAGE=$(awk "BEGIN {printf \"%.2f\", $NEW_TOTAL / $NEW_COUNT}")
		NEW_MIN=$(awk "BEGIN {printf \"%.2f\", ($DIFF < $MIN_TIME) ? $DIFF : $MIN_TIME}")
		NEW_MAX=$(awk "BEGIN {printf \"%.2f\", ($DIFF > $MAX_TIME) ? $DIFF : $MAX_TIME}")

        echo "$NEW_TOTAL $NEW_COUNT $NEW_MIN $NEW_MAX" > "$RUNTIME_DB"

        case "$RTIME_LOG" in
            1) sys_log "Report completed in $RUNTIME. AVG: ${AVERAGE}s (L: ${NEW_MIN}s/H: ${NEW_MAX}s) over $NEW_COUNT scans." ;;
        esac

        RUNTIME_CSS=".button-refresh:hover select, .button-refresh:hover .button-trigger { color: #0096ff !important; }
        .button-refresh, .button-refresh select, .button-refresh .button-trigger {
            position: relative;
            display: inline-block;
        }
        .button-refresh:before, .button-refresh .button-trigger:before, .button-refresh select:before {
            position: absolute;
            height: 28px;
            line-height: 28px;
            padding: 0 15px;
            background: $RT_TOOLTIP;
            color: white;
            font-size: 12px;
            font-weight: bold;
            border: 1.5px solid #0096ff;
            border-radius: 20px;
            box-shadow: 0 0 10px rgba(0,150,255,0.3);
            white-space: nowrap;
            opacity: 0;
            visibility: hidden;
            transition: all 0.3s ease;
            z-index: 100;
            pointer-events: none;
        }
        .button-refresh:after, .button-refresh .button-trigger:after, .button-refresh select:after {
            content: \"\";
            position: absolute;
            width: 4px;
            height: 4px;
            background: #0096ff;
            border-radius: 50%;
            opacity: 0;
            visibility: hidden;
            transition: all 0.3s ease;
            z-index: 101;
            pointer-events: none;
        }
        .button-refresh:before {
            content: attr(data-avg);
            left: -70px;
            bottom: 185%;
        }
        .button-refresh:after {
            left: 15px;
            bottom: 130%;
            box-shadow: -12px -12px 0 1.5px #0096ff;
        }
        .button-refresh .button-trigger:before, .button-refresh select:before {
            content: attr(data-hl);
            left: -70px;
            top: 185%;
        }
        .button-refresh .button-trigger:after, .button-refresh select:after {
            left: 11px;
            top: 130%;
            box-shadow: -12px 12px 0 1.5px #0096ff;
        }
        .button-refresh:has(.button-trigger:hover):before {
            opacity: 1;
            visibility: visible;
            bottom: 190%;
        }
        .button-refresh:has(.button-trigger:hover):after {
            opacity: 1;
            visibility: visible;
        }
        .button-refresh:has(.button-trigger:hover) .button-trigger:before, .button-refresh:has(select:hover) select:before {
            opacity: 1;
            visibility: visible;
            top: 190%;
        }
        .button-refresh:has(.button-trigger:hover) .button-trigger:after, .button-refresh:has(select:hover) select:after {
            opacity: 1;
            visibility: visible;
        }"
	else
		RUNTIME_CSS=".button-tables.button-trigger { color: #ffffff; }
        .button-refresh:hover select, .button-refresh:hover .button-trigger { color: #0096ff !important; }"
        RUNTIME=""
        rm -f "$RUNTIME_DB" 2>/dev/null
	fi
}

ssh_error_log() {
    if [ -n "$1" ]; then
        case "$1" in
            *Ignoring*|*skipping*) ;;
            *) echo "$(date '+%Y-%m-%d %H:%M:%S') $1" >> "$ERROR_LOG" ;;
        esac
    fi
}

get_theme() {
    case "$THEME" in
        "ASUS_WEBUI")
            RT_TOOLTIP="#3A4042"
            THEME_CSS=".top-header { background-color: #4D595D; }
            .update-box, .header-box { background: #3A4042; }
            .section-header { background: #4D595D; }
            .report-column { background: #3A4042; }
            table.report_table td { background: #1c232b; } /* Table Background */
            table.report_table tfoot td { background: #3A4042; }
            table.report_table thead th { background: #3A4042; } /* Column Headers */
            table.report_table th:hover { background: #77A5C6; }
            .separator-line { border: 0; border-top: 1px solid black; }
            #refresh-option:focus { background: #3A4042; }
            #themeSelect option, #webPadding option, #timeSelect option { background-color: #3A4042; }
            .rssi-tooltip { background: #1c232b; }
            .button-auto-refresh { background: #3A4042; }
            .button-tables { background: #3A4042; }
            .button-tables.active, .button-tables.active:hover { color: white !important; } /* EXTRA */"
            ;;
        "DARKMODE")
            RT_TOOLTIP="#000000"
            THEME_CSS=".top-header { background: transparent !important; }
            .update-box, .header-box { background: #000000; }
            .section-header { background: transparent !important; }
            .report-column { background: transparent !important; }
            table.report_table td { background: transparent !important; }
            table.report_table tfoot td { background: #171b1f; }
            table.report_table thead th { background: linear-gradient(to bottom, #0096ff, #0056b3); }
            table.report_table th:hover { background: #00e5ff; }
            .separator-line { border: 0; border-top: 1px solid #475a68; }
            #refresh-option:focus { background: #000; }
            .rssi-tooltip { background: #000; }
            .button-auto-refresh { background: transparent !important; }
            .button-tables { background: transparent !important; }"
            ;;
        "ORIGINAL"|*)
            RT_TOOLTIP="#000000"
            THEME_CSS=".top-header { background: transparent !important; }
            .update-box, .header-box { background: #000000; }
            .section-header { background: linear-gradient(to bottom, #171b1f, #354961); }
            .report-column { background: #1c232b; }
            table.report_table td { background: #1c232b; }
            table.report_table tfoot td { background: #171b1f; }
            table.report_table thead th { background: linear-gradient(to bottom, #0096ff, #0056b3); }
            table.report_table th:hover { background: #00e5ff; }
            .separator-line { border: 0; border-top: 1px solid #475a68; }
            #refresh-option:focus { background: #000; }
            .rssi-tooltip { background: #000; }
            .button-auto-refresh { background: transparent !important; }
            .button-tables { background: transparent !important; }"
            ;;
    esac
}

do_numbered_node() {
    NTOTAL="<span class='right-arrow'>—›</span> $NODE_TOTALS"
    case "$NUMBERED_NODE" in
        #AG-2.9.4
        0) TS=14; US=""; ROUTER_ONLY='style="display: none !important;"'; ALL_DEVICES="$MAIN_DEVICE_TOTAL"; return ;;
        1) TS=14; US=""; NTOTAL=""  ;;
        2) TS=14; US="" ;;
        3) TS=14; US="uptime-style" ;;
        4) TS=12.5; US="uptime-style" ;;
        *) TS=10; US="uptime-style" ;;
    esac

    ROUTER_ONLY=""
    ALL_DEVICES="<span class='stat-cool'>$ALL_DEVICES</span><span class='right-arrow'>—›</span>$MAIN_DEVICE_TOTAL$BULLET$NODE_TOTALS"
}

hasta_la_vista() {
echo -e "\n\n\n$B_COLOR" #═══════════════════════════════════════════════════════════════════════════════════════════════════════#
echo -e "                                                                                                                        "
echo -e "                                                                                                                        "
echo -e "             ██╗  ██╗ █████╗ ███████╗████████╗ █████╗      ██╗      █████╗      ██╗   ██╗██╗███████╗████████╗ █████╗    "
echo -e "    ██╗      ██║  ██║██╔══██╗██╔════╝╚══██╔══╝██╔══██╗     ██║     ██╔══██╗     ██║   ██║██║██╔════╝╚══██╔══╝██╔══██╗   "
echo -e "             ███████║███████║███████╗   ██║   ███████║     ██║     ███████║     ██║   ██║██║███████╗   ██║   ███████║   "
echo -e "    ██║      ██╔══██║██╔══██║╚════██║   ██║   ██╔══██║     ██║     ██╔══██║     ╚██╗ ██╔╝██║╚════██║   ██║   ██╔══██║   "
echo -e "    ██║      ██║  ██║██║  ██║███████║   ██║   ██║  ██║     ███████╗██║  ██║      ╚████╔╝ ██║███████║   ██║   ██║  ██║   "
echo -e "    ██║      ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝   ╚═╝   ╚═╝  ╚═╝     ╚══════╝╚═╝  ╚═╝       ╚═══╝  ╚═╝╚══════╝   ╚═╝   ╚═╝  ╚═╝   "
echo -e "    ╚═╝                                                                                                                 "
echo -e "                                                                                                                        "
echo -e "$NC\n\n\n" #════════════════════════════════════════════════════════════════════════════════════════════════════════════#
}

#════════════════════#
#  Report Functions  #
#════════════════════#
update_time() {
    REPORT_UNIT=${REPORT_UNIT:-USA}
    case "$REPORT_UNIT" in
        USA)   T_FMT="+%b-%-d %-H:%M:%S"; D_FMT="+%b-%-d %-H:%M"; TEMP_UNIT="F"; DN="USA"; TC="$GR" ;;
        INTL)  T_FMT="+%-d-%b %-H:%M:%S"; D_FMT="+%-d-%b %-H:%M"; TEMP_UNIT="C"; DN="INTL"; TC="$GR" ;;
        ISO)   T_FMT="+%Y-%m-%d %H:%M:%S"; D_FMT="+%Y-%m-%d %H:%M"; TEMP_UNIT="C"; DN="ISO"; TC="$GR" ;;
        ISO2)  T_FMT="+%Y-%m-%d %H:%M:%S"; D_FMT="+%Y-%m-%d %H:%M"; TEMP_UNIT="F"; DN="ISO"; TC="$GR" ;;
        USA1)  T_FMT="+%b-%-d %-I:%M:%S %p"; D_FMT="+%b-%-d %-I:%M %p"; TEMP_UNIT="F"; DN="USA"; TC="$BL" ;;
        INTL1) T_FMT="+%-d-%b %-I:%M:%S %p"; D_FMT="+%-d-%b %-I:%M %p"; TEMP_UNIT="C"; DN="INTL"; TC="$BL" ;;
        ISO1)  T_FMT="+%Y-%m-%d %-I:%M:%S %p"; D_FMT="+%Y-%m-%d %-I:%M %p"; TEMP_UNIT="C"; DN="ISO"; TC="$BL" ;;
        ISO3)  T_FMT="+%Y-%m-%d %-I:%M:%S %p"; D_FMT="+%Y-%m-%d %-I:%M %p"; TEMP_UNIT="F"; DN="ISO"; TC="$BL" ;;
    esac
    CUR_TIME=$(date "$T_FMT")
}

web_update_time() {
    DATE_USA="$(date +'%b-%-d %-H:%M:%S')"
    DATE_INTL="$(date +'%d-%b %-H:%M:%S')"
    DATE_ISO="$(date +'%Y-%m-%d %H:%M:%S')"
    DATE_ISO2="$(date +'%Y-%m-%d %H:%M:%S')"
    DATE_USA1="$(date +'%b-%-d %-I:%M:%S %p')"
    DATE_INTL1="$(date +'%d-%b %-I:%M:%S %p')"
    DATE_ISO1="$(date +'%Y-%m-%d %-I:%M:%S %p')"
    DATE_ISO3="$(date +'%Y-%m-%d %-I:%M:%S %p')"

    case "$REPORT_UNIT" in
        1|USA)   TM_STATUS="$DATE_USA °F" ;;
        2|INTL)  TM_STATUS="$DATE_INTL °C" ;;
        3|ISO)   TM_STATUS="$DATE_ISO °C" ;;
        4|ISO2)  TM_STATUS="$DATE_ISO2 °F" ;;
        5|USA1)  TM_STATUS="$DATE_USA1 °F" ;;
        6|INTL1) TM_STATUS="$DATE_INTL1 °C" ;;
        7|ISO1)  TM_STATUS="$DATE_ISO1 °C" ;;
        8|ISO3)  TM_STATUS="$DATE_ISO3 °F" ;;
        *)       TM_STATUS="Set Time/Date/Temp" ;;
    esac
}

get_temp_unit() {
    local t_unit=$1
    #AG-2.9.4
    case "$t_unit" in ""|*[!0-9.-]*|"."|"-") echo "--"; return ;; esac
    case "$TEMP_UNIT" in
        C)
            echo "${t_unit}°C"
            ;;
        *)
            #AG-2.9.4
            local f_temp
            f_temp=$(awk -v c="$t_unit" 'BEGIN { printf "%.0f", (c * 9 / 5) + 32 }')
            echo "${f_temp}°F"
            ;;
    esac
}

get_temp_class_cpu() {
    local temp=$1
	local val="${temp%%[^0-9]*}"
    case "$val" in ""|*[!0-9]*) echo "stat-cool"; return ;; esac

    if [ "$TEMP_UNIT" = "C" ]; then
        if [ "$val" -ge 90 ]; then echo "stat-hot"
        elif [ "$val" -ge 75 ]; then echo "stat-warm"
        else echo "stat-cool"; fi
    else
        if [ "$val" -ge 194 ]; then echo "stat-hot"
        elif [ "$val" -ge 167 ]; then echo "stat-warm"
        else echo "stat-cool"; fi
    fi
}

get_temp_class_radios() {
    local temp=$1
    local val="${temp%%[^0-9]*}"
    case "$val" in ""|*[!0-9]*) echo "stat-cool"; return ;; esac

    if [ "$TEMP_UNIT" = "C" ]; then
        if [ "$val" -ge 80 ]; then echo "stat-hot"
        elif [ "$val" -ge 70 ]; then echo "stat-warm"
        else echo "stat-cool"; fi
    else
        if [ "$val" -ge 176 ]; then echo "stat-hot"
        elif [ "$val" -ge 158 ]; then echo "stat-warm"
        else echo "stat-cool"; fi
    fi
}

get_load_class() {
    local load=$1
    case "$load" in ""|*[!0-9.]*) echo "stat-cool"; return ;; esac
    case "$load" in
        [4-9]*|[0-9][0-9]*) echo "stat-hot" ;;
        1.[5-9]*|[2-3].*)   echo "stat-warm" ;;
        *)                  echo "stat-cool" ;;
    esac
}

get_mac_address() {
	mac_midmac="${mac#??:}"
    mac_midmac="${mac_midmac%:??}"
	is_node_midmac=0; bh="no"

    case "$NODE_MIDMAC" in *"$mac_midmac"*) is_node_midmac=1 ;; esac

    if [ "$mac_midmac" = "$MAIN_MIDMAC" ] || [ "$is_node_midmac" -eq 1 ]; then
		    if [ "$BACKHAUL" != "1" ]; then return 1; fi
			bh="yes"
	fi

    case "$bh" in yes) mac_check="${CLEAN_IP}_${iface}_${mac}" ;; *) mac_check="$mac" ;; esac
    case " $SEEN_MACS " in *" $mac_check "*) return 1 ;; esac

    get_name "$mac"

    case "$bh" in yes) mac_final="${CLEAN_IP}_${iface}_${mac}" ;; *) mac_final="$mac" ;; esac
    case " $SEEN_MACS " in *" $mac_final "*) return 1 ;; esac

    SEEN_MACS="$SEEN_MACS $mac_final"
	return 0
}

get_name() {
    name=""; ip=""

    # YazDHCP
    if [ -f "$YAZ_CACHE" ] && entry=$(grep -m1 "^$mac|" "$YAZ_CACHE"); then name="${entry##*|}"

    # Custom Client List
    elif [ -f "$CUSTOM_CLIENTS_CACHE" ] && entry=$(grep -m1 "^$mac|" "$CUSTOM_CLIENTS_CACHE"); then name="${entry#*|}"

    # Networkmap Client / MLO
    elif [ -f /jffs/nmp_cl_json.js ] && entry=$(sed 's/},"/ \n"/g' /jffs/nmp_cl_json.js 2>/dev/null | grep -i "$mac" | head -n 1) && [ -n "$entry" ]; then
        local raw_parent=$(echo "$entry" | sed -n 's/.*"mlo_all_mac":"<\([^"]*\)".*/\1/p' | tr '[:lower:]' '[:upper:]')
        local parent_mac=$(echo "$raw_parent" | cut -d'<' -f1)
        if [ -n "$parent_mac" ] && [ "$parent_mac" != "$mac" ]; then mac="$parent_mac"; fi
        name=$(echo "$entry" | sed -n 's/.*"name":"\([^"]*\)".*/\1/p')

    # Wireless Backhaul
    elif temp="${mac#*:}"; mid_mac="${temp%:*}"; [ -n "$mid_mac" ] && [ -f "$DEVICE_LIST_CACHE" ] && node_match=$(grep -i -m1 "$mid_mac" "$DEVICE_LIST_CACHE"); then
        local node_alias=$(echo "$node_match" | cut -d'>' -f2)
        name=$(printf '%s' "${node_alias:-NODE}-BH" | awk '{print toupper($0)}')
        ip=$(awk -F'>' -v target="$node_alias" '$2 == target {print $3; exit}' "$DEVICE_LIST_CACHE")

    # Fallback
    else
        name="$mac"
    fi
}

get_ip() {
    if [ "$BACKHAUL_IP_MASK" = "yes" ] && [ "$bh" = "yes" ]; then ip=""
    elif line=$(grep -ihm 1 "^$mac|" "$ARP_CACHE"); then ip="${line#*|}"
    elif line=$(grep -ihm 1 "^$mac|" "$LEASES_CACHE"); then ip="${line#*|}"
    elif line=$(grep -ihm 1 "^$mac|" "$YAZ_CACHE" 2>/dev/null); then ip="${line#*|}"; ip="${ip%%|*}"
    elif line=$(grep -ihm 1 "^$mac|" "$DHCPSTATIC_CACHE" 2>/dev/null); then ip="${line#*|}"; fi

    # No IP - Assign IP - Backhaul
    case "$ip" in ""|*[!0-9.]*)
        local nn="00${NUMBERED_NODE:-0}"
        ip="192.168.000.${nn#${nn%???}}"
        ;;
    esac

    # IP Padding
    case "$IPPAD" in
        1)
            last_octet="00${ip##*.}"
            ip="${ip%.*}.${last_octet#${last_octet%???}}"
            ;;
        2)
            ip_base="${ip%.*.*}"
            ip_last_two="${ip#*.*.}"
            seg1="00${ip_last_two%.*}"; seg1="${seg1#${seg1%???}}"
            seg2="00${ip_last_two#*.}"; seg2="${seg2#${seg2%???}}"
            ip="${ip_base}.${seg1}.${seg2}"
            ;;
    esac

    # IP to Number
    local ip_val="$ip" o1 o2 o3 o4
    o1="${ip_val%%.*}"; local rest="${ip_val#*.}"
    o2="${rest%%.*}"; rest="${rest#*.}"
    o3="${rest%%.*}"; o4="${rest#*.}"

    case "$o1" in *[!0-9]*|"") ip_sort="000000000000"; return ;; esac
    case "$o2" in *[!0-9]*|"") ip_sort="000000000000"; return ;; esac
    case "$o3" in *[!0-9]*|"") ip_sort="000000000000"; return ;; esac
    case "$o4" in *[!0-9]*|"") ip_sort="000000000000"; return ;; esac

    o1="00${o1}"; o1="${o1#${o1%???}}"
    o2="00${o2}"; o2="${o2#${o2%???}}"
    o3="00${o3}"; o3="${o3#${o3%???}}"
    o4="00${o4}"; o4="${o4#${o4%???}}"

    ip_sort="${o1}${o2}${o3}${o4}"
}

check_fallback() {
    ssid="${ssid:-WIRELESS}"
    case "$rssi" in 0|1|""|"-"|*[!0-9-]*) rssi="--" ;; esac
}

get_rx_tx() {
    rx_disp="${rx:-1}"
    [ "$rx_disp" = "0" ] && rx_disp="1"

    tx_disp="${tx:-${max:-1}}"
    [ "$tx_disp" = "0" ] && tx_disp="1"

    if [ "$rx_disp" = "1" ] && [ "$tx_disp" = "1" ]; then
        rxtx="1 / 72"
    else
        rxtx="${rx_disp} / ${tx_disp}"
    fi
    if [ "$rx_disp" -gt "$tx_disp" ] 2>/dev/null; then
        T=$rx_disp; rx_disp=$tx_disp; tx_disp=$T
        rxtx="$rx_disp / $tx_disp"
    fi
    rxtx_val="000${tx_disp:-0}"
    rxtx_val="${rxtx_val#${rxtx_val%????}}"
}

get_rssi_trend() {
    local mac="$1"
    local current_rssi="$2"
    local rssi_name="${3:-""}"
    trend="<span class='rssi-trend-slot' data-mac='$mac'><span class='trend-box'>•</span></span>"
    RSSI_HIST_BUFFER="${RSSI_HIST_BUFFER}${mac}|${current_rssi}|${rssi_name}|${Label}${NL}"
}

get_band() {
    iface=$1; width=$2; model=$3
    Label=""; t_width=""; width="${width:-}"
    if [ -n "$width" ]; then t_width=" ($width)"; fi
    if [ "$model" != "$_BAND_MODEL_CACHE" ]; then
        _BAND_MODEL_CACHE="$model"
        _BAND_DEV_CACHE=$(printf '%s' "$model" | tr '[:lower:]' '[:upper:]')
    fi
    device="$_BAND_DEV_CACHE"
    case "$device" in
		# Quad-Band Mapping
		# Models: GT-BE98_PRO, BQ16, GT-BN98_PRO
        *BE98_PRO|*BQ16*|*BN98_PRO)
            case "$iface" in
                wl0*) Label="5G" ;;
                wl1*) Label="6G" ;;
                wl2*) Label="6G2" ;;
                wl3*) Label="2.4G" ;;
            esac
            ;;

        # Quad-Band Mapping
		# Models: GT-AXE16000, GT-BE25000, GT-BE98, GT-BN98
        *AXE16000*|*BE25000*|*BE98|*BN98)
            case "$iface" in
                wl0*) Label="5G" ;;
                wl1*) Label="5G2" ;;
                wl2*) Label="6G" ;;
                wl3*) Label="2.4G" ;;
            esac
            ;;

        # Tri-Band Mapping Specific
        # Models: ZENWIFI-BT8[MTK]
        *BT8*)
            case "$iface" in
                wl0*|ra[0-9]*)  Label="2.4G" ;;
                wl1*|rai[0-9]*) Label="5G" ;;
                wl2*|rax[0-9]*) Label="6G" ;;
            esac
            ;;

        # Tri-Band ZenWiFi-BT10 Specific
        *BT10*)
            case "$iface" in
                wl0*) Label="6G" ;;
                wl1*) Label="5G" ;;
                wl2*) Label="2.4G" ;;
            esac
            ;;

        # Tri-Band Mapping
        # Models: GT-AXE11000_PRO, GT-AX11000, GT6, RT-AX92U, XT8, XT9, ZENWIFI-XT12
        *AXE11000_PRO*|*AX11000*|*GT6*|*AX92U*|*XT8*|*XT9*|*XT12*)
            case "$iface" in
                wl0*) Label="2.4G" ;;
                wl1*) Label="5G" ;;
                wl2*) Label="5G2" ;;
            esac
            ;;

        # Tri-Band Mapping
        # Models: GT-AXE11000, RT-AXE7800, GS-BE12000, GS-BE18000, GT-BE19000
        #         RT-BE92U, RT-BE96U, RT-BE9700, BT6, ET8, ET9, ET12
        *AXE11000*|*AXE7800*|*BE12000*|*BE18000*|*BE19000*|*BE92U*|*BE96U*|*BE9700*|*BT6*|*ET8*|*ET9*|*ET12*)
            case "$iface" in
                wl0*) Label="2.4G" ;;
                wl1*) Label="5G" ;;
                wl2*) Label="6G" ;;
            esac
            ;;

        # Dual-Band Mapping Specific
		# Models: ZENWIFI-BD4[QCA]
        *BD4*)
            case "$iface" in
                wl0*|ath0*) Label="2.4G" ;;
                wl1*|ath1*) Label="5G" ;;
            esac
            ;;

        # Dual-Band Mapping Specific
        # Models: DSL-AX82U, RT-AX86U/S
        *AX82U*|*AX86U|*AX86S*)
            case "$iface" in
                wl0*|eth5*) Label="2.4G" ;;
                wl1*|eth6*) Label="5G" ;;
            esac
            ;;

        # Dual-Band Mapping
		# Models: RT-AX86U_PRO
        *)
            case "$iface" in
                wl0*|eth6*) Label="2.4G" ;;
                wl1*|eth7*) Label="5G" ;;
            esac
            ;;
    esac

    # Unsupported: TUF-AX4200(MTK), RT-AX1800S(MTK), ZENWIFI_XD4_PLUS(MTK)

	class="" sort="0"
    case "$Label" in
		2.4G*) class="band-24g"; sort="2.4" ;;
		5G*)   class="band-5g"; sort="5" ;;
		6G*)   class="band-6g"; sort="6" ;;
	esac

    case "$4" in band) echo "$Label"; return 0 ;; esac
}

get_qca_uptime() {
    [ "$uptime" = "UP_QCA" ] || return 0
    case "$iface" in *ath*) ;; *) return 0 ;; esac
    local now=$(date +%s); local clean_mac="$mac"
    local start_ts=$(jq -r --arg m "$clean_mac" '.[$m].start // 0' "/jffs/wlcnt.json" 2>/dev/null)
    if [ "${start_ts:-0}" -gt 0 ]; then
        diff=$((now - start_ts)); uptime=${diff#-}
    else
        uptime="0"
    fi
}

get_device_uptime() {
    local T="$1"
    uptime_class=""
    uptime_sort="0"
    uptime_text="---"

    if [ -z "$T" ] || case "$T" in *[!0-9]*) true ;; *) false ;; esac; then
        return
    fi

    uptime_sort="$T"
    local check_mins="${PULSE_MINS:-15}"
    local pulse_sec=$((check_mins * 60))
    if [ "$check_mins" -ne 0 ] && [ "$T" -lt "$pulse_sec" ]; then
        uptime_class="pulse-blue"
    fi

    local d=$((T / 86400))
    local rem=$((T % 86400))
    local h=$((rem / 3600))
    local m=$(((rem % 3600) / 60))

    [ "$d" -lt 10 ] && d="0$d"
    [ "$h" -lt 10 ] && h="0$h"
    [ "$m" -lt 10 ] && m="0$m"
    if [ "$d" -gt 0 ]; then
        uptime_text="${d}d ${h}h"
    else
        uptime_text="${h}h ${m}m"
    fi
}

get_bars_rssi_style() {
    case "$rssi" in
        ''|'--'|*[!0-9-]*)
            bars="<span class='rssi-na'>--</span>"
            rssi_style="color: #8e8e93; font-weight: normal;"
            return 0
            ;;
    esac
    if [ "$rssi" -ge -50 ]; then
        bars="<span class='rssi_bars rssi-excl'>||||</span>"
        rssi_style="color: #30d158; font-weight: bold;"
        T_EXCL=$((T_EXCL+1))
    elif [ "$rssi" -ge -60 ]; then
        bars="<span class='rssi_bars rssi-good'>|||</span>"
        rssi_style="color: #64d2ff; font-weight: bold;"
        T_GOOD=$((T_GOOD+1))
    elif [ "$rssi" -ge -70 ]; then
        bars="<span class='rssi_bars rssi-fair'>||</span>"
        rssi_style="color: #ffd60a; font-weight: bold;"
        T_FAIR=$((T_FAIR+1))
    else
        bars="<span class='rssi_bars rssi-poor'>|</span>"
        rssi_style="color: #ff453a; font-weight: bold;"
        T_POOR=$((T_POOR+1))
    fi
}

get_max_var_length() {
	if [ "${#name}" -gt 20 ]; then name="${name:0:20}"; fi
	if [ "${#mac}"  -gt 17 ]; then mac="${mac:0:17}"; fi
	if [ "${#ip}"   -gt 15 ]; then ip="${ip:0:15}"; fi
	if [ "${#ssid}" -gt 15 ]; then ssid="${ssid:0:15}"; fi
}

get_hostcolor_main() {
	case "$HOSTNAME_COLOR" in
        1)
            IP_COLOR=""
            MAC_COLOR="color: #64d2ff;"
            NAME_MAIN="<span style='color: $MAIN_COLOR;'>$name</span>"
            name="$NAME_MAIN"
            ;;
        *)
            IP_COLOR="color: #64d2ff;"
            MAC_COLOR=""
            ;;
    esac
}

get_hostcolor_node() {
    case "$HOSTNAME_COLOR" in
        1)
            NAME_NODE="<span style='color:$NODE_COLOR;'>$name</span>"
            NODE_NUMBER="<span class='hidden-node-number'>$NODE_SUPERSCRIPT</span>"
            ;;
        *)
            NAME_NODE="<span style='color:#ffffff;'>$name</span>"
            NODE_NUMBER="<span style='color:$NODE_COLOR;'>$NODE_SUPERSCRIPT</span>"
            ;;
    esac
	name="$NAME_NODE$NODE_NUMBER"
}

get_row() {
    ROW="<tr data-mac='$mac'>
		<td style='text-align:left;'>$name</td>
		<td>
			<span class='mac-val' data-sort='$mac'>$mac</span>
			<span class='ip-val' data-sort='$ip_sort'>$ip</span>
		</td>
		<td class='rssi-container' data-sort='$rssi'>
			$bars <span style='$rssi_style'>$rssi</span> $trend
		</td>
		<td style='$rssi_style' data-sort='$rxtx_val'>$rxtx</td>
		<td>
            <span class='ssid-val' data-sort='$ssid'>$ssid</span>
			<span class='iface-val' data-sort='$iface'>$iface</span>
		</td>
		<td data-sort='$sort'><span class='$class'>$Label$t_width</span></td>
		<td><span class='$uptime_class' data-sort='$uptime_sort'>$uptime_text</span></td>
	</tr>"
}

get_router_uptime() {
    local s="${1%.*}" d h m
    d=$((s / 86400))
    h=$((s % 86400 / 3600))
    m=$((s % 3600 / 60))
    if [ $d -gt 0 ]; then
        echo "${d}d ${h}h ${m}m"
    elif
        [ $h -gt 0 ]; then echo "${h}h ${m}m"
    else
        echo "${m}m"
    fi
}

parse_main_sta() {
    local iface="$1"
    read -r rssi rx tx max width uptime <<EOF
$({ wl -i "$iface" sta_info "$mac" 2>/dev/null; } | awk '
    /smoothed rssi:/      { split($0, a, ": "); rssi = a[2] }
    /rate of last rx pkt/ { rx = int($6 / 1000) }
    /rate of last tx pkt/ { split($0, a, ": "); split(a[2], b, " "); tx = int(b[1] / 1000) }
    /Max Rate =/          { max = $4 }
    /link bandwidth/      { for(i=1;i<=NF;i++) if($i=="bandwidth") { w=($(i+1)=="="?$(i+2):$(i+1)); gsub(/[^0-9]/,"",w); width=w } }
    /in network/          { for(i=1;i<=NF;i++) if($i=="network") uptime=$(i+1) }
    END                   { if (rssi != "") print rssi, (rx?rx:0), (tx?tx:0), (max?max:0), (width?width:"-"), (uptime?uptime:0) }
')
EOF
}

parse_node_out() {
    N_TEMP_RAW="" N_LOAD="" N_UPTIME_RAW="" N_UPTIME=""
    N_FIRMVER="" N_BUILDNO="" N_EXTENDNO="" NODE_DATA_LINES=""
    while IFS='|' read -r key f2 f3 f4 rest; do
        case "$key" in
            "DATA")
                NODE_DATA_LINES="${NODE_DATA_LINES}${key}|${f2}|${f3}|${f4}|${rest}${NL}" ;;
            "TEMP")
                N_TEMP_RAW="$f2" ;;
            "LOAD")
                N_LOAD="$f2" ;;
            "UPTIME")
                N_UPTIME_RAW="$f2" ;;
            "firmver")
                N_FIRMVER="$f2" ;;
            "buildno")
                N_BUILDNO="$f2" ;;
            "extendno")
                N_EXTENDNO="$f2" ;;
            "RADIOTEMP")
                N_ROUTER="$f2"
                N_IFACE="$f3"
                N_CVAL="$f4"
                N_BAND_LABEL="$(get_band "$N_IFACE" "" "$N_ROUTER" "band")"
                if [ -n "$N_BAND_LABEL" ]; then
                    N_UNIT=$(get_temp_unit "$N_CVAL")
                    N_CLASS=$(get_temp_class_radios "$N_UNIT")
                    N_HTML="<span class='${N_CLASS}'>${N_UNIT}</span>"
                    case "$N_BAND_LABEL" in
                        2.4G) N_VAR_SAFE="2_4G" ;;
                        *)    N_VAR_SAFE="$N_BAND_LABEL" ;;
                    esac
                    eval "n_${N_VAR_SAFE}=\"\$N_HTML\""

                    case " $NODE_ACTIVE_BANDS " in
                        *" $N_BAND_LABEL "*) ;;
                        *) NODE_ACTIVE_BANDS="${NODE_ACTIVE_BANDS}${NODE_ACTIVE_BANDS:+ }$N_BAND_LABEL" ;;
                    esac
                fi
                ;;
        esac
    done <<EOF
$1
EOF
    if [ "${#N_TEMP_RAW}" -gt 3 ]; then N_TEMP_RAW=$((N_TEMP_RAW / 1000)); fi
    N_EXTENDNO="${N_EXTENDNO%%-*}"
}

parse_node_data() {
    IFS='|' read -r _ mac rssi tx rx max ssid iface width uptime _ <<ROW
$1
ROW
}

get_main_radios() {
    if [ "$RADIO_TEMPS" = "1" ]; then
        for iface in $(nvram get wl_ifnames); do
            RAW_TEMP="$(wl -i "$iface" phy_tempsense 2>/dev/null)"
            if [ -n "$RAW_TEMP" ] && echo "$RAW_TEMP" | grep -qE "^[0-9]"; then
                BAND_LABEL="$(get_band "$iface" "" "$ROUTER" "band")"
                if [ -n "$BAND_LABEL" ] && [ "$BAND_LABEL" != "" ]; then
                    case "$SEEN_BANDS" in
                        *"|$BAND_LABEL|"*) ;;
                        *)
                            SEEN_BANDS="${SEEN_BANDS}|$BAND_LABEL|"

                            case " $MAIN_ACTIVE_BANDS " in
                                *" $BAND_LABEL "*) ;;
                                *) MAIN_ACTIVE_BANDS="${MAIN_ACTIVE_BANDS}${MAIN_ACTIVE_BANDS:+ }$BAND_LABEL" ;;
                            esac

                            C_VAL=$(echo "$RAW_TEMP" | awk -F' ' '{printf "%.0f\n", $1/2+20}')
                            T_UNIT=$(get_temp_unit "$C_VAL")
                            T_CLASS=$(get_temp_class_radios "$T_UNIT")
                            R_HTML="<span class='${T_CLASS}'>${T_UNIT}</span>"
                            VAR_SAFE_LABEL=$(echo "$BAND_LABEL" | tr '.-' '__')
                            eval "CURR_VAL=\$MAIN_BAND_${VAR_SAFE_LABEL}"
                            if [ -n "$CURR_VAL" ]; then
                                eval "MAIN_BAND_${VAR_SAFE_LABEL}=\"\$CURR_VAL\${BULLET}\$R_HTML\""
                            else
                                eval "MAIN_BAND_${VAR_SAFE_LABEL}=\"\$R_HTML\""
                            fi
                            ;;
                    esac
                fi
            fi
        done
        SORTED_BANDS=""
        for band in 2.4G 5G 5G2 6G 6G2; do
            case " $MAIN_ACTIVE_BANDS " in
                *" $band "*) SORTED_BANDS="${SORTED_BANDS}${SORTED_BANDS:+ }$band" ;;
            esac
        done
        [ -n "$SORTED_BANDS" ] && MAIN_ACTIVE_BANDS="$SORTED_BANDS"
    fi
}

clear_node_radio_vars() {
    if [ "$RADIO_TEMPS" = "1" ]; then
        for band_key in $NODE_ACTIVE_BANDS; do
            var_safe_key=$(echo "$band_key" | tr '.-' '__')
            eval "n_${var_safe_key}=''"
        done
    fi
}

get_node_radios() {
    if [ "$RADIO_TEMPS" = "1" ]; then
        for band_key in 2.4G 5G 5G2 6G 6G2; do
            var_safe_key=$(echo "$band_key" | tr '.-' '__')
            eval "val=\$n_${var_safe_key}"
            [ -n "$val" ] && eval "BAND_HAS_CONTENT_${var_safe_key}=1"
            eval "is_init=\$NODE_BAND_INIT_${var_safe_key}"
            is_init=${is_init:-0}
            display_val="${val:-<span style='color: #0096ff;'>--</span>}"
            if [ "$is_init" -eq 0 ]; then
                eval "NODE_BAND_${var_safe_key}=\"${display_val}\""
                eval "NODE_BAND_INIT_${var_safe_key}=1"
            else
                eval "curr_acc=\$NODE_BAND_${var_safe_key}"
                eval "NODE_BAND_${var_safe_key}=\"${curr_acc}${BULLET}${display_val}\""
            fi
        done
    fi
}

get_main_radio_row() {
    if [ "$RADIO_TEMPS" = "1" ]; then
        MAIN_RADIO_ROW=""
        for band_key in $MAIN_ACTIVE_BANDS; do
            var_safe_key=$(echo "$band_key" | tr '.-' '__')
            eval "band_html=\$MAIN_BAND_${var_safe_key}"
            if [ -n "$band_html" ]; then
                if [ -n "$MAIN_RADIO_ROW" ]; then
                    MAIN_RADIO_ROW="${MAIN_RADIO_ROW}&nbsp;&nbsp;"
                fi
                MAIN_RADIO_ROW="${MAIN_RADIO_ROW}<span>${band_key}: ${band_html}</span>"
            fi
        done
        [ -z "$MAIN_RADIO_ROW" ] && MAIN_RADIO_ROW="<span>No Radio Temp Data</span>"
    fi
}

get_node_radio_row() {
    if [ "$RADIO_TEMPS" = "1" ]; then
        NODE_RADIO_ROW=""
        for band_key in $NODE_ACTIVE_BANDS; do
            var_safe_key=$(echo "$band_key" | tr '.-' '__')
            eval "has_content=\${BAND_HAS_CONTENT_${var_safe_key:-0}:-0}"
            [ "$has_content" -ne 1 ] && continue
            eval "band_accumulated=\$NODE_BAND_${var_safe_key}"
            if [ -n "$band_accumulated" ]; then
                #AG-2.9.4
                display_key="$band_key"
                item_html="<span>${display_key}: ${band_accumulated}</span>"
                case "$NODE_RADIO_ROW" in
                    *"$display_key:"*) ;;
                    *) NODE_RADIO_ROW="${NODE_RADIO_ROW}${NODE_RADIO_ROW:+&nbsp;}${item_html}" ;;
                esac
            fi
        done
        [ -z "$NODE_RADIO_ROW" ] && NODE_RADIO_ROW="<span>No Radio Temp Data</span>"
    fi
}

get_all_radio_row() {
    if [ "$RADIO_TEMPS" = "1" ]; then
        ALL_RADIO_ROW=""
        target_break="6G"
        case " $MAIN_ACTIVE_BANDS $NODE_ACTIVE_BANDS " in *" 5G2 "*) target_break="5G2" ;; esac
        for band_key in 2.4G 5G 5G2 6G 6G2; do
            case " $MAIN_ACTIVE_BANDS $NODE_ACTIVE_BANDS " in
                *" $band_key "*)
                    var_safe_key=$(echo "$band_key" | tr '.-' '__')
                    eval "main_val=\$MAIN_BAND_${var_safe_key}"
                    eval "node_val=\$NODE_BAND_${var_safe_key}"
                    [ "$main_val" = "<span>--</span>" ] && main_val=""
                    [ "$node_val" = "<span>--</span>" ] && node_val=""
                    node_val=$(echo "$node_val" | sed 's|<span>--</span>|<span style="color: #0096ff;">--</span>|g')

                    combined=""
                    if [ -n "$main_val" ] && [ -n "$node_val" ]; then
                        combined="${main_val}${BULLET}${node_val}"
                    elif [ -n "$main_val" ]; then
                        combined="$main_val"
                    elif [ -n "$node_val" ]; then
                        combined="<span style='color: #0096ff;'>--</span>${BULLET}${node_val}"
                    fi

                    case "$combined" in
                        *°*)
                            #AG-2.9.4
                            display_key="$band_key"
                            item_html="<span>${display_key}: ${combined}</span>"
                            if [ "$NUMBERED_NODE" -ge 3 ] && [ "$band_key" = "$target_break" ] && [ -n "$ALL_RADIO_ROW" ]; then
                            ALL_RADIO_ROW="${ALL_RADIO_ROW}<div class=\"radio-temp-spacer\"></div>"
                        fi
                            case "$ALL_RADIO_ROW" in
                                *"$display_key:"*) ;;
                                *) ALL_RADIO_ROW="${ALL_RADIO_ROW}${ALL_RADIO_ROW:+&nbsp;}${item_html}" ;;
                            esac
                            ;;
                    esac
                    ;;
            esac
        done
    fi
    [ -z "$ALL_RADIO_ROW" ] && ALL_RADIO_ROW="<span>No Radio Temp Data</span>"
}

main_init() {
    menu_time_color
    check_github force
    do_sig_verify_header
}

do_button_labels() {
    local GRE="<span style='color: #30d158;'>" RED="<span style='color: #ff453a;'>"
    local SP="</span>" ON="${GRE}On$SP" OFF="${RED}Off$SP"
    UT_LABEL="Uptime Pulse $GRE${PULSE_MINS:-15}m$SP"

    local GREEN="<span style='color: #30d158; margin-left: 6px;'>"
    WIDE="Wide$GREEN⤢$SP" FULL="Full$GREEN⛶$SP"
    POPOUT="Popout View$GREEN◫$SP" GEAR="$GRE⚙$SP"

    case "$BACKHAUL" in 1) BH_LABEL="Backhaul $ON" ;; *) BH_LABEL="Backhaul $OFF" ;; esac
    case "$HOSTNAME_COLOR" in 1) HN_LABEL="Hostname ${GRE}Colored$SP" ;; *) HN_LABEL="Hostname ${RED}Numbered$SP" ;; esac
    case "$IPPAD" in 2) IP_STATUS="Last 2 Octets" ;; 1) IP_STATUS="Last Octet" ;; *) IP_STATUS="Disabled" ;; esac
    case "$RADIO_TEMPS" in 1) RT_LABEL="Radio Temps $ON" ;; *) RT_LABEL="Radio Temps $OFF" ;; esac
    case "$RTIME" in 1) RN_LABEL="Runtime $ON" ;; *) RN_LABEL="Runtime $OFF" ;; esac
    case "$RS_HIST" in 1) RS_LABEL="RSSI Tooltips $ON" ;; *) RS_LABEL="RSSI Tooltips $OFF" ;; esac
    case "$SHOW_FW" in 1) FW_LABEL="Firmware $ON" ;; *) FW_LABEL="Firmware $OFF" ;; esac
    case "$TABLE_HEADERS" in 1) TH_LABEL="Table Headers $ON" ;; *) TH_LABEL="Table Headers $OFF" ;; esac
    case "$THEME" in ORIGINAL) TH_STATUS="Original" ;; DARKMODE) TH_STATUS="Darkmode" ;; ASUS_WEBUI) TH_STATUS="AsusUI" ;; *) TH_STATUS="Original" ;; esac
    case "$RADIO_TEMPS" in 1) RADIO_ON="" ;; *) RADIO_ON='style="display:none !important;"' ;; esac
    case "$SHOW_FW" in 1) FW_ON="" ;; *) FW_ON='style="display:none !important;"' ;; esac
}

get_main_fw
ssh_init
device_default_colors

BACKHAUL=${BACKHAUL:-0}
HOSTNAME_COLOR=${HOSTNAME_COLOR:-0}
INSERT_BEFORE="${INSERT_BEFORE:-<#AiProtection_title#>}"
IPPAD=${IPPAD:-1}
LAST_CHECK="${LAST_CHECK:-INITIALIZING}"
LAST_UPDATE="${LAST_UPDATE:-INITIALIZING}"
PULSE_MINS=${PULSE_MINS:-15}
RADIO_TEMPS=${RADIO_TEMPS:-1}
RS_HIST=${RS_HIST:-0}
RS_HIST_ENTRIES=${RS_HIST_ENTRIES:-5}
RS_HIST_DATE=${RS_HIST_DATE:-1}
RTIME=${RTIME:-1}
RTIME_LOG=${RTIME_LOG:-1}
SHOW_FW=${SHOW_FW:-1}
TABLE_HEADERS=${TABLE_HEADERS:-1}
THEME=${THEME:-ORIGINAL}

run_report() {
#═════════════════#
#  Node Scan(s)   #
#═════════════════#
read -r START_RUNTIME _ < /proc/uptime

NODE_DATA="/tmp/node_data"
rm -rf "$NODE_DATA" 2>/dev/null
mkdir -p "$NODE_DATA"

for line in $SSH_NODES; do
	ROUTER="${line%%|*}"
    IP="${line#*|}"
    CLEAN_IP="${IP//./_}"
    case "$IP" in ""|"$ROUTER") continue ;; esac
	(
		/usr/bin/ssh -p "$SSH_PORT" -i "$SSH_KEY" -o StrictHostKeyChecking=no -o BatchMode=yes "${NODE_USER}@${IP}" "
			NODE_COUNT=0
			if ifconfig -a | grep -qE '^ath[0-9]'; then
                HW_ENGINE=\"QCA\"
                ALL_IFACES=\$(ifconfig -a | grep -oE \"(ath|wl)[0-9]*(\.[0-9]+)?\")
            elif [ -f \"/usr/sbin/wl\" ] || [ -f \"/usr/bin/wl\" ]; then
                HW_ENGINE=\"BRCM\"
                ALL_IFACES=\$(ifconfig -a | grep -oE \"(wl|eth5|eth6|eth7)[0-9]*(\.[0-9]+)?\")
            elif [ -d \"/sys/module/mt_wifi\" ] || [ -d \"/sys/module/mt79xx\" ] || [ -f \"/usr/sbin/cfg_client\" ] || ifconfig -a | grep -qE \"(ra|rai|rax)[0-9]\"; then
                HW_ENGINE=\"MTK\"
                ALL_IFACES=\$(ifconfig -a | grep -oE \"(ra|rai|rax)[0-9]*(\.[0-9]+)?\")
            fi
            ALL_IFACES=\$(echo \"\$ALL_IFACES\" | tr ' ' '\n' | sort -u | tr '\n' ' ')
            for iface in \$ALL_IFACES; do
                case \"\$iface\" in wl0.0|wl1.0|wl2.0|wl3.0) continue ;; esac
                SN=\$(nvram get \"\${iface}_ssid\")
                if [ -z \"\$SN\" ] || [ \${#SN} -ge 30 ]; then
                    idx=\${iface#*.}
                    if [ \"\$idx\" != \"\$iface\" ]; then
                        SN=\$(nvram get \"gnp_name_\$idx\")
                    fi
                    if [ -z \"\$SN\" ] || [ \${#SN} -ge 30 ]; then
                        case \"\$iface\" in
                            eth5|eth6) SN=\$(nvram get wl0_ssid) ;;
                            eth7|eth8) SN=\$(nvram get wl1_ssid) ;;
                            eth9)      SN=\$(nvram get wl2_ssid) ;;
                            *)         SN=\$(nvram get \"\${iface%.*}_ssid\") ;;
                        esac
                    fi
                fi
                [ -z \"\$SN\" ] && SN=\$(nvram get wl0_ssid)
                [ \${#SN} -ge 30 ] && SN=\"\"
				case \"\$HW_ENGINE\" in
					BRCM)
                        {
                            for mac in \$(wl -i \"\$iface\" assoclist 2>/dev/null | awk '{print \$2}'); do
                                echo \"__MAC__ \$mac\"
                                wl -i \"\$iface\" sta_info \"\$mac\" 2>/dev/null
                            done
                        } | awk -v iface=\"\$iface\" -v sn=\"\$SN\" '
                            function flush_sta() {
                                if (mac != \"\") {
                                    w = w ? w : \"20\"
                                    rxd = (rx_raw == 0) ? \"1\" : sprintf(\"%.0f\", rx_raw)
                                    txd = (tx_raw == 0) ? \"1\" : sprintf(\"%.0f\", tx_raw)
                                    printf \"DATA|%s|%s|%s|%s|%s|%s|%s|%s|%s|\\n\", mac, rssi, txd, rxd, max, sn, iface, w, up
                                }
                            }
                            /^__MAC__ / { flush_sta(); mac=\$2; rssi=\"\"; tx_raw=0; rx_raw=0; max=\"\"; w=\"\"; up=0; next }
                            /smoothed rssi:/ { split(\$0, a, \": \"); rssi = a[2] }
                            /rate of last tx pkt/ { split(\$0, a, \": \"); tx_raw = a[2] / 1000 }
                            /rate of last rx pkt/ { rx_raw = \$6 / 1000 }
                            /Max Rate =/ { max = \$4 }
                            /bandwidth/ && !w { gsub(/[^0-9]/, \"\", \$0); if (\$0 != \"\") w = \$0 }
                            /in network/ { up = \$3 }
                            END { flush_sta() }'
                        ;;
					QCA)
						SN=\$(iw dev \"\$iface\" info 2>/dev/null | awk '/ssid/ {print \$2; exit}')
						[ -z \"\$SN\" ] && SN=\$(nvram get \"\${iface}_ssid\")
						W=\"20\"; case \"\$iface\" in *ath1*) W=\"80\" ;; esac
						wlanconfig \"\$iface\" list 2>/dev/null | awk -v sn=\"\$SN\" -v iface=\"\$iface\" -v w=\"\$W\" '
							NR>1 && \$1 ~ /:/ {
								tx=\$5; rx=\$6; gsub(/[^0-9]/, \"\", tx); gsub(/[^0-9]/, \"\", rx)
								printf \"DATA|%s|%s|%s|%s|MAX_QCA|%s|%s|%s|UP_QCA|\\n\", \$1, \$7, tx, rx, sn, iface, w
							}'
						;;
                    MTK)
						IFACE_INFO=\$(iw dev \"\$iface\" info 2>/dev/null)
						LIVE_CHAN=\$(echo \"\$IFACE_INFO\" | grep \"channel\" | grep -oE '[0-9]+' | head -n1)
						BASE_IFACE=\$(echo \"\$iface\" | sed 's/[0-9]*\$/0/')
						if [ \"\$BASE_IFACE\" = \"\$(nvram get wl2_ifname)\" ]; then PREFIX=\"wl2\"
						elif [ \"\$BASE_IFACE\" = \"\$(nvram get wl1_ifname)\" ]; then PREFIX=\"wl1\"
						else PREFIX=\"wl0\"; fi
						DRIVER_SSID=\$(echo \"\$IFACE_INFO\" | grep \"ssid\" | sed 's/^[[:space:]]*ssid //')
						if [ -n \"\$DRIVER_SSID\" ] && ! echo \"\$DRIVER_SSID\" | grep -qE \"^[0-9A-Fa-f]{32}\$\"; then
							DISPLAY_SSID=\"\$DRIVER_SSID\"
						else
							VAP_NUM=\$(echo \"\$iface\" | sed 's/[^0-9]//g')
							if [ -n \"\$VAP_NUM\" ] && [ \"\$VAP_NUM\" -gt 0 ] && [ \"\$iface\" != \"rax0\" ] && [ \"\$iface\" != \"rai0\" ] && [ \"\$iface\" != \"ra0\" ]; then
								DISPLAY_SSID=\$(nvram get \"\${PREFIX}.\${VAP_NUM}_ssid\")
							else
								DISPLAY_SSID=\$(nvram get \"\${PREFIX}_ssid\")
							fi
						fi
						W=\"20\"
						if echo \"\$IFACE_INFO\" | grep -q \"6GHz\" || echo \"\$IFACE_INFO\" | grep -q \"width:\"; then
							echo \"\$IFACE_INFO\" | grep -q \"320 MHz\" && W=\"320\"
							echo \"\$IFACE_INFO\" | grep -q \"160 MHz\" && W=\"160\"
							echo \"\$IFACE_INFO\" | grep -q \"80 MHz\" && W=\"80\"
						elif [ -n \"\$LIVE_CHAN\" ] && [ \"\$(echo \"\$LIVE_CHAN\" | tr -d ',')\" -gt 14 ]; then
							W=\"80\"; echo \"\$IFACE_INFO\" | grep -q \"160\" && W=\"160\"
						fi
						RAW_STAS=\$(iw dev \"\$iface\" station dump 2>/dev/null)
						if [ -n \"\$RAW_STAS\" ]; then
							echo \"\$RAW_STAS\" | awk -v def_w=\"\$W\" -v sn=\"\$DISPLAY_SSID\" -v iface=\"\$iface\" '
								function flush_mtk() {
									if (mac != \"\") printf \"DATA|%s|%s|%d|%d|MAX_MTK|%s|%s|%s|%s|\\n\", mac, rssi, int(tx), int(rx), sn, iface, c_width, uptime
								}
								/^Station/ { flush_mtk(); mac=toupper(\$2); rssi=\"\"; tx=0; rx=0; uptime=\"0\"; c_width=def_w }
								/signal:/ && !/last ack/ { gsub(/[^0-9-]/, \"\", \$2); rssi=\$2 }
								/tx bitrate:/ { tx=\$3; if (\$0 ~ /[0-9]+MHz/) { match(\$0, /[0-9]+MHz/); str=substr(\$0, RSTART, RLENGTH); gsub(/[^0-9]/, \"\", str); c_width=str } else c_width=\"20\" }
								/rx bitrate:/ { rx=\$3 }
								/connected time:/ { s=\$3; gsub(/[^0-9]/, \"\", s); uptime=s }
								END { flush_mtk() }'
						fi
						;;
				esac
			done
            echo \"TEMP|\$(cat /sys/class/thermal/thermal_zone0/temp 2>/dev/null)\"
            echo \"LOAD|\$(cut -d' ' -f1 /proc/loadavg)\"
            echo \"UPTIME|\$(cut -d. -f1 /proc/uptime)\"
            echo \"firmver|\$(nvram get firmver | tr -d '.')\"
            echo \"buildno|\$(nvram get buildno)\"
            echo \"extendno|\$(nvram get extendno)\"
            if [ \"$RADIO_TEMPS\" = \"1\" ]; then
                NODE_ROUTER=\$(nvram get productid 2>/dev/null)
                for iface in \$ALL_IFACES; do
                    case \"\$iface\" in
                        *.*) continue ;;
                    esac
                    raw_t=\$(wl -i \"\$iface\" phy_tempsense 2>/dev/null)
                    if [ -n \"\$raw_t\" ]; then
                        raw_num=\"\${raw_t%% *}\"
                        case \"\$raw_num\" in
                            *[!0-9]*|'') ;;
                            *)
                                C_VAL=\$(( ((raw_num + 1) / 2) + 20 ))
                                echo \"RADIOTEMP|\$NODE_ROUTER|\$iface|\$C_VAL\"
                                ;;
                        esac
                    fi
                done
            fi
		" 2>/dev/null > "$NODE_DATA/${CLEAN_IP}.out"
	) &
done

#═════════════════════════════#
#  Main Scan/Device Assembly  #
#═════════════════════════════#
update_time

MAIN_ROWS=""; NODE_ROWS=""; ALL_ROWS=""
SEEN_MACS=""; SEEN_BANDS=""; RSSI_HIST_BUFFER=""
NL=$'\n'; MAIN_DEVICE_TOTAL=0
T_EXCL=0; T_GOOD=0; T_FAIR=0; T_POOR=0

YAZDHCP="/jffs/addons/YazDHCP.d/DHCP_clients"
if [ -f "$YAZDHCP" ]; then
    awk -F',' 'NR>1 {print toupper($1) "|" $2 "|" $3}' "$YAZDHCP" > "$YAZ_CACHE"
#AG-2.9.4
else
    rm -f "$YAZ_CACHE"
fi

awk '$0 ~ /0x2/ {print toupper($4)"|"$1}' /proc/net/arp > "$ARP_CACHE"

awk '{print toupper($2)"|"$3}' /var/lib/misc/dnsmasq*.leases > "$LEASES_CACHE" 2>/dev/null || > "$LEASES_CACHE"

nvram get dhcp_staticlist |
sed 's/>>/  /g; s/[<>]/ /g' |
awk '{print toupper($1)"|"$2}' > "$DHCPSTATIC_CACHE" 2>/dev/null || > "$DHCPSTATIC_CACHE"

nvram get asus_device_list |
sed 's/</\n/g' > "$DEVICE_LIST_CACHE" 2>/dev/null || > "$DEVICE_LIST_CACHE"

nvram get custom_clientlist |
sed 's/</\n/g' |
awk -F'>' '{if($2!="") print toupper($2)"|"$1}' > "$CUSTOM_CLIENTS_CACHE" 2>/dev/null || > "$CUSTOM_CLIENTS_CACHE"

MAIN_MIDMAC=$(nvram get lan_hwaddr |
cut -c 4-14 |
tr '[:lower:]' '[:upper:]')

NODE_MIDMAC=$(nvram get cfg_relist |
grep -oE '([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}' |
cut -c 4-14 | sort -u |
tr '[:lower:]' '[:upper:]')

ROUTER=$(nvram get productid)
MAIN_NAME="${MAIN_NICK:-${ROUTER:-"Main Router"}}"
if [ "${#MAIN_NAME}" -gt 25 ]; then MAIN_NAME="${MAIN_NAME:0:25}"; fi
case "$MAIN_COLOR" in "") MAIN_COLOR="#0096ff" ;; esac

read -r M_TP < /sys/class/thermal/thermal_zone0/temp 2>/dev/null
read -r M_LOAD _ < /proc/loadavg
read -r M_UP _ < /proc/uptime; M_UP=${M_UP%.*}

M_TEMP=$(get_temp_unit $(( ${M_TP:-0} / 1000 )))
MC_TEMP=$(get_temp_class_cpu "$M_TEMP")
MC_LOAD=$(get_load_class "$M_LOAD")
M_UPTIME=$(get_router_uptime "$M_UP")
MB_TIME=$(( $(date +%s) - ${M_UP:-0} ))
M_BOOT=$(date -d @$MB_TIME "$D_FMT")
M_FWVERSION="$fwVersion"

get_main_radios

WL_IFNAMES=$(printf "%s\n" $(nvram get wl_ifnames) $(ifconfig -a |
grep -oE "wl[0-9]+\.[0-9]+" |
grep -vE "\.(1[1-9]|[2-9][0-9])$") |
sort -u)

MAIN_IFACES=""
for iface in $WL_IFNAMES; do
    if wl -i "$iface" bss 2>/dev/null | grep -q "up"; then
        MAIN_IFACES="$MAIN_IFACES $iface"
    fi
done

for iface in $MAIN_IFACES; do
	case "$iface" in lo|eth0|eth1|eth2|eth3) continue ;; esac

    ssid=$(nvram get "${iface}_ssid")
    if [ -z "$ssid" ]; then
        idx="${iface#*.}"
        [ "$idx" != "$iface" ] && ssid=$(nvram get "gnp_name_$idx")
        [ -z "$ssid" ] && ssid=$(nvram get "${iface%.*}_ssid")
    fi
    if [ "${#ssid}" -ge 30 ]; then
        case "$ssid" in
            *[!0-9a-fA-F]*) ;;
            *) ssid="" ;;
        esac
    fi

    MAC_LIST=$(wl -i "$iface" assoclist 2>/dev/null)
    MAC_LIST=${MAC_LIST//assoclist /}

	for mac in $MAC_LIST; do
		case "$mac" in ""|"mac") continue ;; esac
		get_mac_address || continue
		get_ip
        parse_main_sta "$iface"
		get_rx_tx
		check_fallback
        get_device_uptime "$uptime"
		get_bars_rssi_style
		get_max_var_length
		get_hostcolor_main
        get_band "$iface" "$width" "$ROUTER"
        get_rssi_trend "$mac" "$rssi" "$MAIN_NAME"
		get_row
		MAIN_ROWS="${MAIN_ROWS}${ROW}${NL}"
		MAIN_DEVICE_TOTAL=$((MAIN_DEVICE_TOTAL + 1))
	done
done

MAIN_NAME="<span class='router-style'>$MAIN_NAME</span>"
MAIN_TEMP="<span class='${MC_TEMP}'>${M_TEMP}</span>"
MAIN_LOAD="<span class='${MC_LOAD}'>${M_LOAD}</span>"
MAIN_UPTIME="<span class='main-color'>${M_UPTIME}</span>"
MAIN_BOOTTIME="<span class='main-color'>${M_BOOT}</span>"
MAIN_FWVERSION="<span class='main-color'>${M_FWVERSION}</span>"
get_main_radio_row

wait

#════════════════════════#
#  Node Device Assembly  #
#════════════════════════#
BULLET=" <span style='color:white; font-size: 14px;'>•</span> "
BULLET_LG=" <span style='color:white; font-size: 20px;'>•</span> "
NODE_NAMES=""; NODE_TEMPS=""; NODE_LOADS=""; NODE_BOOTTIMES=""
NODE_TOTALS=""; NODE_FWVERSIONS=""; NODE_UPTIMES=""
COLOR_INDEX=0; NUMBERED_NODE=0; NODE_DEVICE_TOTAL=0
NOW_EPOCH=$(date +%s)

for line in $SSH_NODES; do
	NODE_OUT=""
    ROUTER="${line%%|*}"
    IP="${line#*|}"
    CLEAN_IP="${IP//./_}"
    case "$IP" in ""|"$ROUTER") continue ;; esac
	eval CUSTOM_NICK=\$NODE_NICK_$CLEAN_IP

    NODE_NAME="${CUSTOM_NICK:-${ROUTER:-$IP}}"
    if [ "${#NODE_NAME}" -gt 25 ]; then NODE_NAME="${NODE_NAME:0:25}"; fi

    if [ -f "$NODE_DATA/${CLEAN_IP}.out" ]; then
        NODE_OUT=$(cat "$NODE_DATA/${CLEAN_IP}.out")
    fi

    if [ -n "$NODE_OUT" ]; then
        clear_node_radio_vars

        NUMBERED_NODE=$((NUMBERED_NODE + 1))
		COLOR_INDEX=$((COLOR_INDEX + 1))
        NODE_COLOR=$(echo $NODE_COLORS | cut -d' ' -f$((COLOR_INDEX)))
        NODE_SUPERSCRIPT="<sup>$NUMBERED_NODE</sup>"
        NODE_NUMBER="<span style='color:$NODE_COLOR;'>$NODE_SUPERSCRIPT</span>"
        case "$HOSTNAME_COLOR" in 1) NODENAME_SS="" ;; *) NODENAME_SS="$NODE_SUPERSCRIPT" ;; esac

        NODE_BRAND="<span class='router-style' style='color:$NODE_COLOR;'>${NODE_NAME}$NODENAME_SS</span>"
        case "$NODE_NAMES" in
            "") NODE_NAMES="$NODE_BRAND" ;;
            *)  NODE_NAMES="$NODE_NAMES$BULLET_LG$NODE_BRAND" ;;
        esac

        parse_node_out "$NODE_OUT"

        N_TEMP=$(get_temp_unit "$N_TEMP_RAW")
		NC_TEMP=$(get_temp_class_cpu "$N_TEMP")
        NC_LOAD=$(get_load_class "$N_LOAD")
        N_UPTIME=$(get_router_uptime "$N_UPTIME_RAW")
		N_BOOT=$(date -d @$(( NOW_EPOCH - ${N_UPTIME_RAW:-0} )) "$D_FMT")
        N_FWVERSION="${N_FIRMVER}.${N_BUILDNO}_${N_EXTENDNO}"

        get_node_radios

        NODE_DEVICES=0
        while read -r ssh_node_data; do
			case "$ssh_node_data" in "") continue ;; esac
			parse_node_data "$ssh_node_data"
            get_mac_address || continue
			get_ip
            get_rx_tx
			check_fallback
            get_qca_uptime
			get_device_uptime "$uptime"
			get_bars_rssi_style
			get_max_var_length
			get_hostcolor_node
            get_band "$iface" "$width" "$ROUTER"
            get_rssi_trend "$mac" "$rssi" "$NODE_NAME"
            get_row
            NODE_ROWS="${NODE_ROWS}${ROW}${NL}"
            NODE_DEVICES=$((NODE_DEVICES + 1))
			NODE_DEVICE_TOTAL=$((NODE_DEVICE_TOTAL + 1))
        done <<EOF
$NODE_DATA_LINES
EOF
        NODE_TEMPS="${NODE_TEMPS}${NODE_TEMPS:+$BULLET}<span class='${NC_TEMP}'>$N_TEMP</span>"
		NODE_LOADS="${NODE_LOADS}${NODE_LOADS:+$BULLET}<span class='${NC_LOAD}'>$N_LOAD</span>"
        NODE_UPTIMES="${NODE_UPTIMES}${NODE_UPTIMES:+$BULLET}<span style='color:$NODE_COLOR;'>$N_UPTIME</span>"
		NODE_BOOTTIMES="${NODE_BOOTTIMES}${NODE_BOOTTIMES:+$BULLET}<span style='color:$NODE_COLOR;'>$N_BOOT</span>"
        NODE_TOTALS="${NODE_TOTALS}${NODE_TOTALS:+$BULLET}<span style='color:$NODE_COLOR;'>$NODE_DEVICES</span>"
        NODE_FWVERSIONS="${NODE_FWVERSIONS}${NODE_FWVERSIONS:+$BULLET}<span style='color:$NODE_COLOR;'>$N_FWVERSION</span>"
    fi
done
#AG-2.9.4
get_node_radio_row

#════════════════════════#
#  All Devices Assembly  #
#════════════════════════#
ALL_ROWS="${MAIN_ROWS}${NODE_ROWS}"
ALL_TEMP="$MAIN_TEMP$BULLET$NODE_TEMPS"
ALL_LOAD="$MAIN_LOAD$BULLET$NODE_LOADS"
ALL_UPTIME="$MAIN_UPTIME$BULLET$NODE_UPTIMES"
ALL_BOOTTIME="$MAIN_BOOTTIME$BULLET$NODE_BOOTTIMES"
ALL_FWVERSION="$MAIN_FWVERSION$BULLET$NODE_FWVERSIONS"
ALL_NAMES="$MAIN_NAME$BULLET_LG$NODE_NAMES"
ALL_DEVICES="$((MAIN_DEVICE_TOTAL + NODE_DEVICE_TOTAL))"
GRAND_TOTAL_DEVICES="<span class='count-highlight'>$ALL_DEVICES</span>"
MAIN_DEVICE_TOTAL="<span class='main-color'>${MAIN_DEVICE_TOTAL}</span>"
NODE_DEVICE_TOTAL="<span class='stat-cool'>${NODE_DEVICE_TOTAL}</span>"
get_all_radio_row

check_github
get_theme
runtime_tracking
do_numbered_node
check_version update_box
web_update_time
do_button_labels
do_sig_verify_header

SCAN_ID="$(date +%s)-$$"
JS_HIST_BUFFER=$(printf "%s" "$RSSI_HIST_BUFFER" |
sed 's/\\/\\\\/g; s/"/\\"/g; s/</\\u003c/g; s/>/\\u003e/g' |
awk '{printf "%s\\n", $0}')

#═════════════════#
#  Generate HTML  #
#═════════════════#
/usr/bin/printf '\xEF\xBB\xBF' > "$WEB_PAGE"
cat <<HTML >> "$WEB_PAGE"
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8" />
<title>Wireless Report $SCRIPT_VERSION$VERSION_HASH</title>
<link rel="shortcut icon" href="images/favicon.png">
<link rel="icon" href="images/favicon.png">
<link rel="stylesheet" href="index_style.css" />
<link rel="stylesheet" href="form_style.css" />
<link rel="stylesheet" href="usp_style.css" />
<link rel="stylesheet" href="other.css" />
<script src="/js/jquery.js"></script>
<script src="/state.js"></script>
<script src="/general.js"></script>
<script src="/popup.js"></script>
<script src="/help.js"></script>
<script src="/validator.js"></script>
<style>
    #wifiReportContainer {
        color: #f2f2f7;
        font-size: 12px;
        font-family: Arial, sans-serif;
        width: 97% !important;
        margin: 0 !important;
        padding: 0 !important;
        position: relative;
        cursor: pointer !important;
        -webkit-tap-highlight-color: transparent !important;
    }

    #wifiReportContainer:fullscreen {
        width: 100%;
        height: 100%;
        overflow: auto;
        padding: 12px;
        box-sizing: border-box;
    }

    #wifiReportContainer:-webkit-full-screen {
        width: 100%;
        height: 100%;
        overflow: auto;
        padding: 12px;
        box-sizing: border-box;
    }

    .button-tables.active {
        background: #0a84ff;
        color: white;
    }

    .grid-container {
        display: flex;
        flex-direction: column;
        gap: 15px;
        align-items: center;
        width: 100%;
    }

    .top-header {
        width: 100%;
        padding: 1px;
        border-radius: 8px;
        margin-bottom: 2px;
        text-align: center;
    }

    .update-title {
        font-weight: bold;
    }

    .update-title2 {
        font-weight: bold;
        animation: pulse-twice 1.2s ease-in-out 2;
    }

    @keyframes pulse-twice {
        0%, 100% {
            color: #0096ff;
            text-shadow: 0 0 0px transparent;
        }
        50% {
            color: #66c2ff;
            text-shadow: 0 0 8px #0096ff;
        }
    }

   .header-title.wr-cyber-header {
        display: inline-flex;
        flex-direction: column;
        align-items: center;
        text-align: center;
        color: #0096ff;
        margin: 0;
        font-size: 24px;
        font-weight: bold;
        position: static;
    }

    .wr-cyber-text {
        font-family: 'Arial Black', 'Bahnschrift', 'DIN Alternate', 'Segoe UI', sans-serif;
        font-size: 24px;
        font-weight: 900;
        font-style: italic;
        letter-spacing: 1.5px;
        text-transform: uppercase;
        background: linear-gradient(180deg, #60b8ff 0%, #0096ff 55%, #0066cc 100%);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
        -webkit-text-fill-color: transparent;
        filter: drop-shadow(0 0 8px rgba(0, 150, 255, 0.4));
        line-height: 1.08;
    }

    .wr-cyber-text::after {
        content: "";
        display: block;
        width: 100%;
        height: 3px;
        margin-top: 5px;
        border-radius: 999px;
        background: linear-gradient(
            90deg,
            #004c99 0%,
            #0096ff 25%,
            #bae6fd 50%,
            #0096ff 75%,
            #004c99 100%
        );
        background-size: 220% 100%;
        box-shadow: 0 0 10px rgba(0, 150, 255, 0.75);
        animation: wr-neon-sweep 3s ease-in-out infinite alternate;
    }

    @keyframes wr-neon-sweep {
        0% {
            background-position: 0% 50%;
        }
        100% {
            background-position: 100% 50%;
        }
    }

    .header-wrap {
        text-align: center;
        width: 100%;
        margin: 10px 0;
    }

    .header-box {
        visibility: hidden;
        width: max-content;
        min-width: 120px;
        background: rgba(0, 0, 0, 0.9);
        color: white;
        text-align: center;
        border: 1px solid #0096ff;
        border-radius: 6px;
        padding: 8px;
        position: absolute;
        z-index: 999;
        bottom: 135%;
        left: 50%;
        transform: translateX(-50%);
        opacity: 0;
        transition: opacity 0.6s cubic-bezier(0.4, 0, 0.2, 1), bottom 0.6s cubic-bezier(0.4, 0, 0.2, 1);
        font-size: 0.85rem;
        font-weight: bold;
        box-shadow: 0 4px 12px #000;
        pointer-events: none;
        line-height: 1.4;
    }

    .header-tooltip {
        position: relative;
        display: inline-block;
    }

    .header-tooltip:hover .header-box {
        visibility: visible;
        opacity: 1;
        bottom: 145%;
    }

    .live-time {
        text-align: center;
        color: #f2f2f7;
        margin-top: 6px;
	    margin-bottom: 8px;
        font-size: 13px;
        font-weight: bold;
    }

    .total-count {
        text-align: center;
        color: #f2f2f7;
        margin-top: 10px;
        margin-bottom: 12px;
        font-size: 16px;
        font-weight: bold;
    }

    .count-highlight {
        background: #0096ff;
        color: #000;
        padding: 1px 6px;
        border-radius: 3px;
        margin-left: 4px;
        font-weight: 900;
    }

    .update-box {
        visibility: hidden;
        width: max-content;
        min-width: 120px;
        color: white;
        text-align: center;
        border: 1px solid #0096ff;
        border-radius: 6px;
        padding: 8px;
        position: absolute;
        z-index: 999;
        bottom: 135%;
        left: 50%;
        transform: translateX(-50%);
        opacity: 0;
        transition: opacity 0.6s cubic-bezier(0.4, 0, 0.2, 1), bottom 0.6s cubic-bezier(0.4, 0, 0.2, 1);
        font-size: 0.85rem;
        font-weight: bold;
        box-shadow: 0 4px 12px #000;
        pointer-events: none;
        line-height: 1.4;
    }

    .update-tooltip {
        position: relative;
        display: inline-block;
    }

    .update-tooltip:hover .update-box {
        visibility: visible;
        opacity: 1;
        bottom: 145%;
    }

    .section-header {
        color: #ffffff;
        font-size: 13px;
        font-weight: bold;
        letter-spacing: 0.5px;
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #475a68;
    }

    .report-column {
        width: 100%;
        border-radius: 8px;
        border: 1px solid #475a68;
        overflow: hidden;
        display: flex;
        flex-direction: column;
    }

    .rssi-quality-bar {
        display: flex;
        justify-content: center;
        gap: 12px;
        align-items: center;
        width: 100%;
        margin: -5px auto;
        padding: 0;
        background: transparent;
        border: none;
        height: auto;
    }

    .rssi-quality-box {
        display: inline-block;
        height: 28px;
        line-height: 26px;
        text-align: center;
        padding: 0 12px;
        border-radius: 4px;
        background: rgba(0, 0, 0, 0.4);
        border: 1px solid #475a68;
        font-weight: bold;
        box-sizing: border-box;
        transition: all 0.2s ease;
    }

    .rssi_bars {
        font-family: monospace;
        font-weight: 900;
        width: 40px;
        display: inline-block;
        text-align: right;
        margin-right: 5px;
    }

    .rssi-font {
        color: #000;
        padding: 1px 5px;
        border-radius: 3px;
        margin-left: 4px;
    }

    .rssi-na {
        color: #8e8e93;
    }

    .rssi-excl {
        color: #30d158;
    }

    .rssi-good {
        color: #64d2ff;
    }

    .rssi-fair {
        color: #ffd60a;
    }

    .rssi-poor {
        color: #ff453a;
    }

    .rssi-container {
        position: relative;
        vertical-align: middle;
    }

    .rssi-tooltip {
        visibility: hidden;
        position: fixed;
        z-index: 99999;
        color: #fff;
        padding: 10px;
        border-radius: 8px;
        border: 1px solid #0096ff;
        opacity: 0;
        transition: opacity .3s;
        font: 1.1em monospace;
        white-space: pre;
        width: max-content;
        pointer-events: none;
        text-align: left !important;
    }

    .rssi-container:hover .rssi-tooltip {
        visibility: visible;
        opacity: 1;
    }

    .button-refresh {
        display: inline-flex;
        align-items: center;
        height: 26px;
        line-height: 24px;
        text-align: center;
        padding: 0 5px;
        border-radius: 4px;
        border: 1px solid #475a68;
        font-weight: bold;
        transition: all 0.2s ease;
    }

    .button-refresh:hover {
        border-color: #0096ff;
        box-shadow: 0 0 10px rgba(0, 150, 255, 0.4);
    }

    .right-arrow {
        color: #ffffff;
        font-size: 0.9em;
        margin: 0 4px;
        animation: right-arrow-glow 3s infinite ease-in-out;
    }

    @keyframes right-arrow-glow {
        0%, 100% {
            color: rgba(255, 255, 255, 0.2);
        }
        50% {
            color: #ffffff;
            text-shadow: 0 0 8px rgba(255, 255, 255, 0.8);
        }
    }

    .refresh-pulse {
        animation: refresh-pulse-blue 1.5s infinite ease-in-out !important;
        pointer-events: none;
    }

    @keyframes refresh-pulse-blue {
        0%, 100% {
            color: #0044cc;
            text-shadow: 0 0 2px #0044cc;
        }
        50% {
            color: #0096ff;
            text-shadow: 0 0 10px #0096ff;
        }
    }

    .pulse-blue {
        color: #00e5ff !important;
        font-weight: bold;
        animation: pulse-blue-glow 2s infinite;
    }

    @keyframes pulse-blue-glow {
        0%, 100% {
            opacity: 1;
        }
        50% {
            opacity: 0.5;
        }
    }

    .new-device-row {
        background-color: rgba(0, 229, 255, 0.1) !important;
        animation: pulse-blue-glow 2s infinite;
    }

    .button-auto-refresh {
        display: inline-flex;
        align-items: center;
        padding: 0 5px;
        height: 28px;
        border: 0;
        margin-left: -4px;
        border-top-left-radius: 0 !important;
        border-bottom-left-radius: 0 !important;
        border-top-right-radius: 4px;
        border-bottom-right-radius: 4px;
        color: #0096ff;
        font-size: 12px;
        font-weight: bold;
        cursor: pointer !important;
    }

    .button-auto-refresh > span {
        color: #0096ff;
        font-weight: bold;
        pointer-events: none;
        user-select: none;
    }

    .button-auto-refresh:hover,
    .button-auto-refresh.active {
        border-color: #0096ff;
        box-shadow: 0 0 25px rgba(0, 150, 255, 0.6);
        color: #0096ff;
        position: relative;
        z-index: 5;
    }

    .button-auto-refresh.active {
        background: rgba(0, 150, 255, 0.15);
    }

    .button-tables.button-trigger {
        color: #0096ff;
        border: none;
        border-top-right-radius: 0;
        border-bottom-right-radius: 0;
        height: 100%;
        line-height: inherit;
        padding: 0 5px;
    }

    .button-tables.button-trigger span {
        color: white;
    }

    .button-tables {
        border: 1px solid #475a68;
        color: white;
        padding: 0 10px;
        font-size: 12px;
        border-radius: 4px;
        font-weight: bold;
        height: 28px;
        cursor: pointer !important;
        line-height: 26px;
        transition: all 0.2s ease;
        box-sizing: border-box;
    }

    .button-tables:hover,
    .button-tables.active {
        color: #0096ff;
        border-color: #0096ff;
        box-shadow: 0 0 25px rgba(0, 150, 255, 0.6);
        position: relative;
        z-index: 5;
    }

    .button-tables.active {
        background: rgba(0, 150, 255, 0.15);
    }

    #themeSelect option,
    #webPadding option,
    #timeSelect option {
        background-color: #000000;
        color: white;
        font-weight: bold;
    }

    #themeSelect:focus,
    #webPadding:focus,
    #timeSelect:focus {
        outline: none;
        box-shadow: none;
    }

    #timeSelect option:disabled {
        color: #0096ff !important;
        font-weight: bold;
    }

    .top-buttons {
        display: flex;
        flex-direction: row;
        flex-wrap: wrap;
        justify-content: center;
        align-items: center;
        gap: 8px;
        width: 100%;
        margin-bottom: 12px;
    }

    .top-buttons > :not(#secondaryButtonRow) {
        display: inline-flex;
    }

    #secondaryButtonRow {
        flex-basis: 100%;
        width: 100%;
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 10px;
    }

    .top-buttons-secondary {
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 10px;
        margin-top: 2px;
        margin-bottom: 8px;
        border-top: none;
        padding-top: 0;
    }

    .top-buttons-secondary .button-row {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        align-items: center;
        gap: 8px;
    }

    /* Active toggle state for both Options buttons */
    #btnOptionsToggle.active {
        background-color: #0055ff;
        border-color: #3377ff;
    }

    ${RUNTIME_CSS}

    #refresh-option {
        color: #ffffff;
        background: transparent;
        border: none;
        outline: none;
        font-weight: bold;
        cursor: pointer;
        padding: 0;
        margin: 0;
        font-family: inherit;
        font-size: inherit;
    }

    #refresh-option option {
        font-weight: bold;
    }

    #refresh-option:focus {
        outline: none;
        border: none;
    }

    #refresh-countdown {
        color: #0096ff;
        font-weight: bold;
    }

    ${THEME_CSS}

    .report_table tbody tr:hover td {
        background-color: rgba(0, 123, 255, 0.15) !important;
    }

    table.report_table {
        width: 100%;
        border-collapse: collapse;
    }

    table.report_table .mac-val {
        $MAC_COLOR
    }

    table.report_table .ip-val {
        $IP_COLOR
    }

    table.report_table.show-ip .mac-val {
        display: none !important;
    }

    table.report_table.show-ip .ip-val {
        display: inline !important;
    }

    table.report_table.show-mac .mac-val {
        display: inline !important;
    }

    table.report_table.show-mac .ip-val {
        display: none !important;
    }

    table.report_table.show-iface .ssid-val {
        display: none !important;
    }

    table.report_table.show-iface .iface-val {
        display: inline !important;
        color: #64d2ff;
    }

    table.report_table td {
        padding: 6px;
        border-bottom: 1px solid #3d454b;
        vertical-align: middle;
        text-align: center;
    }

    table.report_table tfoot td {
        border-top: 1px solid #475a68;
        padding: 12px 10px !important;
        font-weight: bold;
        color: #fff;
    }

    table.report_table thead th {
        position: sticky;
        top: 0;
        z-index: 10;
        color: #fff;
        padding: 8px;
        text-align: center;
        border-right: 1px solid rgba(255, 255, 255, 0.1);
    }

    table.report_table th:hover {
        color: #000;
        text-shadow: 0 0 10px rgba(0, 229, 255, 0.8);
    }

    table.report_table td:nth-child(7) {
        font-weight: normal;
    }

    .mac-val,
    .ssid-val {
        display: inline;
    }

    .ip-val,
    .iface-val {
        display: none;
    }

    tfoot td {
        text-align: center;
    }

    tfoot td > span:not(:last-child) {
        margin-right: 6px;
    }

    #splitView {
        display: flex;
        flex-direction: column;
        gap: 15px;
        width: 100%;
    }

    #allCol {
        display: none;
        width: 100%;
        align-self: flex-start;
    }

    .router-style {
        color: $MAIN_COLOR;
        font-size: 20px;
        font-weight: bold;
        display: inline-block;
        margin-bottom: 4px;
    }

    @keyframes routerPulse {
        0%, 100% {
            opacity: 1;
        }
        50% {
            opacity: 0.4;
        }
    }

    .router-style.pulse-active {
        animation: routerPulse 1.5s infinite ease-in-out;
    }

    .temp-load-row {
        display: block;
        font-size: 14px;
        color: #f2f2f7;
        margin-top: 11px;
        font-weight: bold;
        white-space: normal;
        width: 100%;
        overflow: visible !important;
    }

    .temp-load-row > span:not(:last-child) {
        margin-right: 1px;
    }

    .radio-temp-row {
        display: block;
        font-size: 14px;
        color: #f2f2f7;
        margin-top: 2px;
        font-weight: bold;
        white-space: normal;
        width: 100%;
        overflow: visible !important;
    }

    .radio-temp-spacer {
        display: block;
        height: 2px;
    }

    .uptime-row {
        text-align: center;
        justify-content: center;
        font-size: 14px;
    }

    .uptime-row .fw-line {
        display: block;
        margin-top: 4px;
    }

    .temp-style {
        text-align: center;
        justify-content: flex-start;
        font-size: ${TS}px;
    }

    .uptime-style {
        text-align: center;
        padding-top: 4px;
        padding-bottom: 4px;
    }

    .uptime-style > span {
        display: block;
        line-height: 1.2;
    }

    .uptime-style > span + span {
        margin-top: 2px;
    }

    .stat-cool {
        color: #0096ff !important;
        font-weight: bold;
    }

    .stat-warm {
        color: #ffa500 !important;
        font-weight: bold;
    }

    .stat-hot {
        color: #ff453a !important;
        font-weight: bold;
    }

    .main-color {
        color: $MAIN_COLOR !important;
        font-weight: bold;
    }

    .band-24g {
        color: #0096ff !important;
        font-weight: bold;
    }

    .band-5g {
        color: #30d158 !important;
        font-weight: bold;
    }

    .band-6g {
        color: #bf40bf !important;
        font-weight: bold;
    }

    .hidden-node-number {
        position: absolute;
        width: 0;
        height: 0;
        overflow: hidden;
        opacity: 0;
        pointer-events: none;
    }

    .separator-line {
        margin: 8px -12px;
        width: calc(100% + 24px);
        display: block;
    }

    sup {
        font-size: 0.6em;
        margin-left: 2px;
    }

    .sup-header {
        font-size: 14px;
        font-weight: bold;
        margin-left: 2px;
    }

    .footer-link {
        color: #b0b0b0;
        text-decoration: none;
        transition: color 0.2s ease, text-shadow 0.2s ease;
    }

    .footer-link:hover,
    .footer-link:focus,
    .footer-link:active {
        color: #3377ff;
        text-shadow: 0 0 5px rgba(51, 119, 255, 0.4);
    }

    body.wr-wide-mode {
        overflow: hidden !important;
    }

    body.wr-wide-mode #wifiReportContainer {
        position: fixed !important;
        inset: 0 !important;
        z-index: 9000 !important;
        width: 100vw !important;
        height: 100vh !important;
        max-width: none !important;
        margin: 0 !important;
        padding: 4px 18px 24px 18px !important;
        box-sizing: border-box !important;
        overflow: auto !important;
        background: rgba(0, 0, 0, 0.98);
    }

    body.wr-wide-mode #wifiReportContainer .grid-container,
    body.wr-wide-mode #wifiReportContainer #splitView,
    body.wr-wide-mode #wifiReportContainer #allCol {
        width: 100% !important;
        max-width: none !important;
    }

    body.wr-wide-mode #wifiReportContainer table.report_table {
        min-width: 900px;
    }

    body.wr-wide-mode #wifiReportContainer table.report_table tbody td {
        font-size: 13px;
    }

    body.wr-wide-mode #wifiReportContainer table.report_table thead th {
        font-size: 13px;
    }

    body.wr-wide-mode #wifiReportContainer .router-style {
        font-size: 22px;
    }

    body.wr-wide-mode #btnWide {
        color: #0096ff;
        border-color: #0096ff;
        box-shadow: 0 0 25px rgba(0, 150, 255, 0.6);
        background: rgba(0, 150, 255, 0.15);
    }

    body.wr-wide-mode table.report_table th:nth-child(1) { min-width: 100px; }
    body.wr-wide-mode table.report_table th:nth-child(2) { min-width: 100px; }
    body.wr-wide-mode table.report_table th:nth-child(3) { min-width: 75px; }
    body.wr-wide-mode table.report_table th:nth-child(4) { min-width: 75px; }
    body.wr-wide-mode table.report_table th:nth-child(5) { min-width: 75px; }
    body.wr-wide-mode table.report_table th:nth-child(6) { min-width: 75px; }
    body.wr-wide-mode table.report_table th:nth-child(7) { min-width: 75px; }

    .popout-overlay {
        display: none;
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.4);
        z-index: 9999;
        align-items: center;
        justify-content: center;
        backdrop-filter: blur(8px);
    }

    .popout-content {
        background: rgba(0, 0, 0, 0.2);
        width: 95%;
        max-width: 1450px;
        margin: auto;
        padding: 15px;
        border-radius: 15px;
        border: 1px solid rgba(0, 150, 255, 0.4);
        position: relative;
        max-height: 95vh;
        overflow-y: auto;
        box-shadow: 0 0 40px rgba(0, 0, 0, 0.6);
        backdrop-filter: blur(20px);
        overflow-x: hidden !important;
    }

    .popout-close-x {
        position: absolute;
        top: 10px;
        right: 20px;
        color: #fff;
        font-size: 30px;
        font-weight: bold;
    }

    .popout-grid {
        display: flex;
        width: 100%;
        gap: 5px;
        margin-top: 5px;
        align-items: flex-start;
        justify-content: center;
    }

    .popout-grid .report-column {
        flex: 1;
        max-width: 49.5%;
        overflow-x: auto !important;
        -webkit-overflow-scrolling: touch;
    }

    #popoutModal .separator-line {
        margin: 8px -12px;
        display: block;
        width: calc(100% + 24px);
    }

    #popoutModal table.report_table tbody td {
        white-space: nowrap;
        height: 25px !important;
        line-height: 25px !important;
        padding: 0 4px !important;
    }

    #popoutModal table.report_table tbody td:not([style*="font-weight: bold"]) {
        font-size: 12px !important;
        font-weight: normal !important;
    }

    #popoutModal table.report_table tbody td[style*="font-weight: bold"] {
        font-size: 12px !important;
    }

    #popoutModal table.report_table tbody td:nth-child(7) {
        font-weight: normal !important;
    }

    #popoutModal table.report_table thead th {
        font-size: 12px !important;
        font-weight: bold !important;
        white-space: nowrap;
        vertical-align: middle !important;
        height: 32px !important;
        padding: 0 4px !important;
    }

    #popoutModal .report-column .section-header .temp-load-row {
        margin-top: -2px !important;
        margin-bottom: -2px !important;
        display: block !important;
    }

    #popoutModal .report-column .section-header .temp-load-row span {
        font-size: 14px !important;
        font-weight: bold !important;
    }

    #popoutModal .report-column div:last-child,
    #popoutModal .table-footer,
    #popoutModal tfoot td {
        font-size: 14px !important;
        font-weight: bold !important;
        line-height: normal !important;
        padding-top: 12px !important;
        padding-bottom: 14px !important;
        background: transparent !important;
        white-space: nowrap !important;
    }

    #popoutModal .rssi-container {
        position: relative !important;
    }

    #popoutModal .rssi-tooltip {
        position: absolute !important;
        bottom: 100% !important;
        left: 50% !important;
        top: auto !important;
        right: auto !important;
        transform: translateX(-50%) !important;
        margin-bottom: 6px !important;
        z-index: 999999 !important;
    }

    #popoutModal,
    #popoutModal * {
        cursor: pointer !important;
        -webkit-tap-highlight-color: transparent !important;
    }

    #popoutModal #popMainTable,
    #popoutModal #popNodeTable {
        min-width: 0 !important;
        width: 100% !important;
        table-layout: fixed !important;
    }

    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(1) { width: 25% !important; } /* HOSTNAME */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(2) { width: 18% !important; } /* IP ADDRESS */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(3) { width: 12% !important; } /* RSSI */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(4) { width: 12% !important; } /* RX/TX */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(5) { width: 13% !important; } /* SSID */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(6) { width: 10% !important; } /* BAND */
    #popoutModal :is(#popMainTable, #popNodeTable) :is(th, td):nth-child(7) { width: 10% !important; } /* Uptime */

    @media (min-width: 992px) {
        #popoutModal .separator-line {
            min-width: 600px;
        }
        #popoutModal table.report_table {
            min-width: 600px !important;
        }
        @media (orientation: landscape) {
            .popout-grid .report-column::-webkit-scrollbar {
                display: none !important;
                width: 0 !important;
                height: 0 !important;
            }
            .popout-grid .report-column {
                -ms-overflow-style: none;
                scrollbar-width: none;
            }
        }
        @media (orientation: portrait) {
            #popoutModal table.report_table {
                width: max-content !important;
            }
            .popout-grid .report-column {
                scrollbar-width: auto !important;
                -ms-overflow-style: auto !important;
            }
        }
    }

    @media (max-width: 991px) {
        .popout-grid .report-column {
            display: block !important;
        }
        #popoutModal table.report_table {
            min-width: 100% !important;
            width: max-content !important;
            display: block !important;
        }
        #popoutModal .separator-line {
            min-width: max-content !important;
            width: calc(100% + 24px) !important;
            display: inline-block !important;
        }
    }
</style>
</head>
<body onload="initial();">
    <div id="TopBanner"></div>
    <div id="Loading" class="popup_bg"></div>
    <table class="content" align="center" cellpadding="0" cellspacing="0">
        <tr>
            <td width="17">&nbsp;</td>
            <td valign="top" width="202"><div id="mainMenu"></div><div id="subMenu"></div></td>
            <td valign="top">
                <div id="tabMenu" class="submenuBlock"></div>
                <div id="wifiReportContainer">
                    <div class="top-header">
                        <div class="header-wrap">
                            <div class="header-tooltip">
                                <h1 class="header-title wr-cyber-header">
                                    <span class="wr-cyber-text">WIRELESS REPORT SSH</span>
                                </h1>
                                <span class="header-box">$HEADER_VERIFY</span>
                            </div>
                        </div>
                        <span id="liveClock" class="live-time"></span>
                        <div class="total-count">Total Wireless Devices: $GRAND_TOTAL_DEVICES</div>
                        <div class="top-buttons">
                            <div class="button-refresh">
                                <button class="button-trigger button-tables" onclick="triggerRefresh()">Refresh
                                <span> ${RUNTIME}</span></button>
                                <div class="button-auto-refresh">
                                    <span>Auto:</span>
                                    <select id="refresh-option">
                                        <option value="0">Off</option>
                                        <option value="30">30s</option>
                                        <option value="60">1m</option>
                                        <option value="120">2m</option>
                                        <option value="300">5m</option>
                                        <option value="600">10m</option>
                                        <option value="1200">20m</option>
                                        <option value="1800">30m</option>
                                    </select>
                                    <span id="refresh-countdown"></span>
                                </div>
                            </div>
                            <button id="btnSplit" class="button-tables active" onclick="switchTab('split')" $ROUTER_ONLY>Split View</button>
                            <button id="btnAll" class="button-tables" onclick="switchTab('all')" $ROUTER_ONLY>All View</button>
                            <button id="btnWide" class="button-tables" onclick="toggleWideView()">$WIDE</button>
                            <button id="btnFull" class="button-tables" onclick="toggleFullView()">$FULL</button>
                            <div class="update-tooltip">
                                <button id="wrUpdateBtn" class="button-tables $UPDATE_TITLE" onclick="triggerUpdate(this)">Check for Update</button>
                                <span class="update-box">$HOVER_TEXT</span>
                            </div>
                            <button id="btnOptionsToggle" class="button-tables" onclick="toggleSecondaryRow()">$GEAR</button>
                            </div>
                            <div id="secondaryButtonRow" class="top-buttons-secondary" style="display: none;">
                                <div class="button-row">
                                    <button class="button-tables" onclick="runtimeTracking(this)">$RN_LABEL</button>
                                    <button class="button-tables" onclick="wirelessBackhaul(this)">$BH_LABEL</button>
                                    <button class="button-tables" onclick="rssiHistory(this)">$RS_LABEL</button>
                                    <button class="button-tables" onclick="uptimePulse(this)">$UT_LABEL</button>
                                    <button class="button-tables" onclick="openPopout()" $ROUTER_ONLY>$POPOUT</button>
                                </div>

                                <div class="button-row">
                                    <button class="button-tables" onclick="hostColor(this)">$HN_LABEL</button>
                                    <button class="button-tables" onclick="showFirmware(this)">$FW_LABEL</button>
                                    <button class="button-tables" onclick="radioTemps(this)">$RT_LABEL</button>
                                    <button class="button-tables" onclick="tableHeaders(this)">$TH_LABEL</button>
                                </div>

                                <div class="button-row">
                                    <select id="webPadding" onchange="ipPadding()" class="button-tables" data-status="$IP_STATUS">
                                        <option selected disabled hidden>IP Padding</option>
                                        <option value="1">Disabled</option>
                                        <option value="2">Last Octet</option>
                                        <option value="3">Last 2 Octets</option>
                                    </select>
                                    <select id="timeSelect" onchange="timeDate()" class="button-tables" data-status="$TM_STATUS">
                                        <option selected disabled hidden>Set Date/Time/Temp</option>
                                        <option disabled>───── Military ─────</option>
                                        <option value="1">$DATE_USA °F</option>
                                        <option value="2">$DATE_INTL °C</option>
                                        <option value="3">$DATE_ISO °C</option>
                                        <option value="4">$DATE_ISO2 °F</option>
                                        <option disabled>─── 12HR AM/PM ───</option>
                                        <option value="5">$DATE_USA1 °F</option>
                                        <option value="6">$DATE_INTL1 °C</option>
                                        <option value="7">$DATE_ISO1 °C</option>
                                        <option value="8">$DATE_ISO3 °F</option>
                                    </select>
                                    <select id="themeSelect" onchange="webThemes()" class="button-tables" data-status="$TH_STATUS">
                                        <option selected disabled hidden>Themes</option>
                                        <option value="1">Original</option>
                                        <option value="2">Darkmode</option>
                                        <option value="3">AsusUI</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    <div class="grid-container">
                        <div id="splitView">
                            <div id="mainCol" class="report-column">
                                <div class="section-header">
                                    <span>$MAIN_NAME</span><br>
                                    <span>Updated: $CUR_TIME</span>
                                    <hr class="separator-line">
                                    <div class="temp-load-row">
                                        <span>CPU: $MAIN_TEMP</span>
                                        <span>Load: $MAIN_LOAD</span>
                                        <span>Devices: $MAIN_DEVICE_TOTAL</span>
                                    </div>
                                    <div class="radio-temp-row" $RADIO_ON>
                                        <span>$MAIN_RADIO_ROW</span>
                                    </div>
                                </div>
                                <table id="mainTable" class="report_table">
                                    <thead><tr>
                                        <th onclick="sortTable(0, 'mainTable')">HOSTNAME</th>
                                        <th onclick="toggleCols('mainTable', 'show-ip', this, 'MAC ADDRESS', 'IP ADDRESS')">IP ADDRESS</th>
                                        <th onclick="sortTable(2, 'mainTable')">RSSI</th>
                                        <th onclick="sortTable(3, 'mainTable')">RX/TX</th>
                                        <th onclick="toggleCols('mainTable', 'show-iface', this, 'SSID', 'IFACE')">SSID</th>
                                        <th onclick="sortTable(5, 'mainTable')">BAND</th>
                                        <th onclick="sortTable(6, 'mainTable')">UPTIME</th>
                                    </tr></thead>
                                    <tbody>$MAIN_ROWS</tbody>
                                    <tfoot>
                                        <tr>
                                            <td colspan="7" class="uptime-row">
                                                <span>Uptime: $MAIN_UPTIME</span>
                                                <span>Reboot: $MAIN_BOOTTIME</span>
                                                <span $FW_ON>FW: $MAIN_FWVERSION</span>
                                            </td>
                                        </tr>
                                    </tfoot>
                                </table>
                            </div>
                            <div class="rssi-quality-bar">
                                <div class='rssi-quality-box rssi-excl'>Excellent: <span style='background:#30d158;' class='rssi-font'>$T_EXCL</span></div>
                                <div class='rssi-quality-box rssi-good'>Good: <span style='background:#64d2ff;' class='rssi-font'>$T_GOOD</span></div>
                                <div class='rssi-quality-box rssi-fair'>Fair: <span style='background:#ffd60a;' class='rssi-font'>$T_FAIR</span></div>
                                <div class='rssi-quality-box rssi-poor'>Poor: <span style='background:#ff453a;' class='rssi-font'>$T_POOR</span></div>
                            </div>
                            <div id="nodeCol" class="report-column" $ROUTER_ONLY>
                                <div class="section-header">
                                    <span>$NODE_NAMES</span><br>
                                    <span>Updated: $CUR_TIME</span>
                                    <hr class="separator-line">
                                    <div class="temp-load-row">
                                        <span>CPU: $NODE_TEMPS</span>
                                        <span>Load: $NODE_LOADS</span>
                                        <span>Devices: $NODE_DEVICE_TOTAL $NTOTAL</span>
                                    </div>
                                    <div class="radio-temp-row" $RADIO_ON>
                                        <span>$NODE_RADIO_ROW</span>
                                    </div>
                                </div>
                                <table id="nodeTable" class="report_table">
                                    <thead><tr>
                                        <th onclick="sortTable(0, 'nodeTable')">HOSTNAME</th>
                                        <th onclick="toggleCols('nodeTable', 'show-ip', this, 'MAC ADDRESS', 'IP ADDRESS')">IP ADDRESS</th>
                                        <th onclick="sortTable(2, 'nodeTable')">RSSI</th>
                                        <th onclick="sortTable(3, 'nodeTable')">RX/TX</th>
                                        <th onclick="toggleCols('nodeTable', 'show-iface', this, 'SSID', 'IFACE')">SSID</th>
                                        <th onclick="sortTable(5, 'nodeTable')">BAND</th>
                                        <th onclick="sortTable(6, 'nodeTable')">UPTIME</th>
                                    </tr></thead>
                                    <tbody>$NODE_ROWS</tbody>
                                    <tfoot>
                                        <tr>
                                            <td colspan="7" class="uptime-row ${US}">
                                                <span>Uptime: $NODE_UPTIMES</span>
                                                <span>Reboot: $NODE_BOOTTIMES</span>
                                                <div class="fw-line" $FW_ON>FW: $NODE_FWVERSIONS</div>
                                            </td>
                                        </tr>
                                    </tfoot>
                                </table>
                            </div>
                            <div style="display: flex; justify-content: center; gap: clamp(24px, 12vw, 200px); flex-wrap: wrap; font-size: 12px; align-items: center; margin-top: -8px;">
                                <a href="https://github.com/JB1366/WirelessReportSSH" target="_blank" rel="noopener noreferrer" class="footer-link">Github Repository</a>
                                <a href="https://www.paypal.com/paypalme/JB1366" target="_blank" rel="noopener noreferrer" class="footer-link">Support Wireless Report</a>
                                <a href="https://www.snbforums.com/threads/97849/latest" target="_blank" rel="noopener noreferrer" class="footer-link">Wireless Report Forum</a>
                            </div>
                        </div>
                        <div id="allCol" class="report-column" $ROUTER_ONLY>
                            <div class="section-header">
                                <span>$ALL_NAMES</span><br>
                                <span>Updated: $CUR_TIME</span>
                                <hr class="separator-line">
                                <div class="temp-load-row temp-style">
                                    <span>CPU: $ALL_TEMP</span>
                                    <span>Load: $ALL_LOAD</span>
                                    <span>Devices: $ALL_DEVICES</span>
                                </div>
                                <div class="radio-temp-row temp-style" $RADIO_ON>
                                    <span>$ALL_RADIO_ROW</span>
                                </div>
                            </div>
                            <table id="allTable" class="report_table">
                                <thead><tr>
                                    <th onclick="sortTable(0, 'allTable')">HOSTNAME</th>
                                    <th onclick="toggleCols('allTable', 'show-ip', this, 'MAC ADDRESS', 'IP ADDRESS')">IP ADDRESS</th>
                                    <th onclick="sortTable(2, 'allTable')">RSSI</th>
                                    <th onclick="sortTable(3, 'allTable')">RX/TX</th>
                                    <th onclick="toggleCols('allTable', 'show-iface', this, 'SSID', 'IFACE')">SSID</th>
                                    <th onclick="sortTable(5, 'allTable')">BAND</th>
                                    <th onclick="sortTable(6, 'allTable')">UPTIME</th>
                                </tr></thead>
                                <tbody>$ALL_ROWS</tbody>
                                <tfoot>
                                    <tr>
                                        <td colspan="7" class="uptime-row ${US}">
                                            <span>Uptime: $ALL_UPTIME</span>
                                            <span>Reboot: $ALL_BOOTTIME</span>
                                            <div class="fw-line" $FW_ON>FW: $ALL_FWVERSION</div>
                                        </td>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>
                        <div id="allDevicesQualityBar" class="rssi-quality-bar" $ROUTER_ONLY>
                            <div class='rssi-quality-box rssi-excl'>Excellent: <span style='background:#30d158;' class='rssi-font'>$T_EXCL</span></div>
                            <div class='rssi-quality-box rssi-good'>Good: <span style='background:#64d2ff;' class='rssi-font'>$T_GOOD</span></div>
                            <div class='rssi-quality-box rssi-fair'>Fair: <span style='background:#ffd60a;' class='rssi-font'>$T_FAIR</span></div>
                            <div class='rssi-quality-box rssi-poor'>Poor: <span style='background:#ff453a;' class='rssi-font'>$T_POOR</span></div>
                        </div>
                    </div>
                </div>
            </td>
        </tr>
    </table>
    <div id="footer"></div>
    <div id="popoutModal" class="popout-overlay" onclick="closePopout()">
        <div class="popout-content" onclick="event.stopPropagation()">
            <div style="height: 40px; position: relative;">
                <span class="popout-close-x" onclick="closePopout()">&times;</span>
            </div>
            <div id="popoutBody" class="popout-grid"></div>
        </div>
    </div>
<script>
var WR_CONFIG = {
    curTime: "${CUR_TIME}",
    liveClockshowDay: Number("${SHOW_DAY:-1}") || 0,
    rssiHist: Number("${RS_HIST:-0}") || 0,
    rssiHistDate: Number("${RS_HIST_DATE:-1}") || 0,
    rssiHistEntries: Number("${RS_HIST_ENTRIES:-5}") || 5,
    rssiBuffer: "${JS_HIST_BUFFER}",
    runTime: Number("${RTIME:-1}") || 0,
    scanId: "${SCAN_ID}",
    scanTime: parseFloat("${DIFF:-5.00}") || 5.0,
    tableHeaders: Number("${TABLE_HEADERS:-1}") || 0,
    updateState: String("${STATE:-UP_TO_DATE}")
};

function initRssiHistory() {
    var STORAGE_KEY = 'ssh_rssiHistory_v1';
    var store;
    try {
        store = JSON.parse(localStorage.getItem(STORAGE_KEY) || '{}');
    } catch (e) {
        store = {};
    }

    if (store.rssiHist !== WR_CONFIG.rssiHist || store.rssiHistDate !== WR_CONFIG.rssiHistDate || !store.data) {
        store = {
            rssiHist: WR_CONFIG.rssiHist,
            rssiHistDate: WR_CONFIG.rssiHistDate,
            lastScanId: null,
            data: {}
        };
    }

    function escHtml(s) {
        return String(s).replace(/[&<>"']/g, function(c) {
            return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
        });
    }

    function rssiStyle(val) {
        var n = parseInt(val, 10);
        if (val === '' || val === '--' || isNaN(n) || !/^-?\d+$/.test(val)) {
            return 'color: #8e8e93; font-weight: normal;';
        }
        if (n >= -50) return 'color: #30d158; font-weight: bold;';
        if (n >= -60) return 'color: #64d2ff; font-weight: bold;';
        if (n >= -70) return 'color: #ffd60a; font-weight: bold;';
        return 'color: #ff453a; font-weight: bold;';
    }

    function trendIcon(cur, prev) {
        if (prev === '' || prev === undefined || prev === '--' || cur === '--') {
            return "<span class='trend-box'>•</span>";
        }
        if (WR_CONFIG.rssiHist !== 1 && prev === '0') {
            return "<span class='trend-box'>•</span>";
        }
        var c = parseInt(cur, 10), p = parseInt(prev, 10);
        if (isNaN(c) || isNaN(p)) return "<span class='trend-box'>•</span>";
        if (c > p) return "<span class='trend-box trend-up rssi-excl'>↑</span>";
        if (c < p) return "<span class='trend-box trend-down rssi-poor'>↓</span>";
        return "<span class='trend-box'>•</span>";
    }

    var isNewScan = (store.lastScanId !== WR_CONFIG.scanId);
    var prevByMac = {};

    if (WR_CONFIG.rssiBuffer) {
        var lines = WR_CONFIG.rssiBuffer.trim().split('\n');
        lines.forEach(function(line) {
            if (!line) return;
            var parts = line.split('|');
            if (parts.length < 4) return;
            var mac = parts[0];
            var curRssi = parts[1];
            var band = parts[parts.length - 1];
            var name = parts.slice(2, -1).join('|');

            if (WR_CONFIG.rssiHist === 1) {
                var list = Array.isArray(store.data[mac]) ? store.data[mac] : [];
                var prevEntry = list.length ? list[list.length - 1] : null;
                prevByMac[mac] = prevEntry ? prevEntry.rssi : '';

                if (isNewScan) {
                    var entry = { rssi: curRssi, name: name, band: band };
                    if (WR_CONFIG.rssiHistDate === 1) entry.time = WR_CONFIG.curTime;
                    list.push(entry);
                    if (list.length > WR_CONFIG.rssiHistEntries) {
                        list = list.slice(list.length - WR_CONFIG.rssiHistEntries);
                    }
                    store.data[mac] = list;
                } else if (list.length >= 2) {
                    prevByMac[mac] = list[list.length - 2].rssi;
                }
            } else {
                var existing = (store.data[mac] && typeof store.data[mac] === 'object') ? store.data[mac] : null;
                if (isNewScan) {
                    var prevVal = existing ? (existing.cur || '') : '';
                    store.data[mac] = { cur: curRssi, prev: prevVal };
                }
            }
        });
    }

    if (isNewScan) {
        store.lastScanId = WR_CONFIG.scanId;
        try {
            localStorage.setItem(STORAGE_KEY, JSON.stringify(store));
        } catch (e) {
            console.warn('Failed to save RSSI history to localStorage:', e);
        }
    }

    document.querySelectorAll('.rssi-trend-slot').forEach(function(slot) {
        var mac = slot.getAttribute('data-mac');
        if (!mac) return;
        if (WR_CONFIG.rssiHist === 1) {
            var list = Array.isArray(store.data[mac]) ? store.data[mac] : [];
            if (!list.length) return;
            var latest = list[list.length - 1];
            var icon = trendIcon(latest.rssi, prevByMac[mac]);
            var tooltipHtml = list.map(function(item) {
                var t = (WR_CONFIG.rssiHistDate === 1 && item.time) ? ' ' + escHtml(item.time) : '';
                return "<span style='" + rssiStyle(item.rssi) + "'>" +
                    escHtml(item.rssi) + " [" + escHtml(item.name) + "] [" + escHtml(item.band) + "]" + t +
                    "</span>";
            }).join('<br>');
            slot.innerHTML = icon + "<span class='rssi-tooltip'>" + tooltipHtml + "</span>";
        } else {
            var rec = store.data[mac];
            if (!rec || typeof rec !== 'object') return;
            slot.innerHTML = trendIcon(rec.cur, rec.prev);
        }
    });
}

function initKnownMacs() {
    var STORAGE_KEY = 'ssh_knownMacs_v1';
    var store;
    try {
        store = JSON.parse(localStorage.getItem(STORAGE_KEY) || '{}');
    } catch (e) {
        store = {};
    }
    if (!store.macs || typeof store.macs !== 'object') {
        store = { lastScanId: null, newInScan: [], macs: {} };
    }
    var isNewScan = (store.lastScanId !== WR_CONFIG.scanId);
    var newSet = {};

    if (isNewScan) {
        var newList = [];
        document.querySelectorAll('tr[data-mac]').forEach(function(tr) {
            var mac = (tr.getAttribute('data-mac') || '').toUpperCase();
            if (!mac) return;
            if (!store.macs[mac] && !newSet[mac]) {
                newSet[mac] = true;
                newList.push(mac);
            }
            store.macs[mac] = 1;
        });
        store.newInScan = newList;
        store.lastScanId = WR_CONFIG.scanId;
        try {
            localStorage.setItem(STORAGE_KEY, JSON.stringify(store));
        } catch (e) {
            console.warn('Failed to save known MACs to localStorage:', e);
        }
    } else if (Array.isArray(store.newInScan)) {
        store.newInScan.forEach(function(mac) {
            newSet[String(mac).toUpperCase()] = true;
        });
    }

    document.querySelectorAll('tr[data-mac]').forEach(function(tr) {
        var mac = (tr.getAttribute('data-mac') || '').toUpperCase();
        if (mac && newSet[mac]) {
            tr.classList.add('new-device-row');
        }
    });
}

function initRuntimeStats() {
    var STORAGE_KEY = 'ssh_runtimeStats_v1';
    if (!WR_CONFIG.runTime) {
        try { localStorage.removeItem(STORAGE_KEY); } catch (e) {}
        return;
    }

    var stats;
    try {
        stats = JSON.parse(localStorage.getItem(STORAGE_KEY) || '{}');
    } catch (e) {
        stats = {};
    }

    if (typeof stats.total !== 'number' || typeof stats.count !== 'number' || stats.count < 0) {
        stats = { total: 0, count: 0, min: 999.99, max: 0.00, lastScanId: null };
    }

    if (stats.lastScanId !== WR_CONFIG.scanId) {
        var diff = WR_CONFIG.scanTime;
        stats.total = Number((stats.total + diff).toFixed(2));
        stats.count += 1;
        stats.min = (stats.count === 1) ? diff : Math.min(stats.min, diff);
        stats.max = (stats.count === 1) ? diff : Math.max(stats.max, diff);
        stats.lastScanId = WR_CONFIG.scanId;
        try {
            localStorage.setItem(STORAGE_KEY, JSON.stringify(stats));
        } catch (e) {
            console.warn('Failed to save runtime stats to localStorage:', e);
        }
    }

    if (stats.count > 0) {
        var avg = (stats.total / stats.count).toFixed(2);
        var minStr = Number(stats.min).toFixed(2);
        var maxStr = Number(stats.max).toFixed(2);
        var avgText = 'Avg: ' + avg + 's over ' + stats.count + ' scans';
        var hlText = 'High: ' + maxStr + 's   Low: ' + minStr + 's';
        var refreshBox = document.querySelector('.button-refresh');
        var triggerBtn = document.querySelector('.button-trigger');
        var refreshSel = document.getElementById('refresh-option');
        if (refreshBox) refreshBox.setAttribute('data-avg', avgText);
        if (triggerBtn) triggerBtn.setAttribute('data-hl', hlText);
        if (refreshSel) refreshSel.setAttribute('data-hl', hlText);
    }
}

function initial() {
    show_menu();
    initRssiHistory();
    initKnownMacs();
    initRuntimeStats();
    var savedView = localStorage.getItem('ssh_wifiReportView') || 'split';
    switchTab(savedView);
    if (localStorage.getItem('ssh_wifiReportPopoutOpen') === 'true') {
        openPopout();
    }
    var savedRate = localStorage.getItem('ssh_wifiReportAutoRefresh') || "0";
    document.getElementById('refresh-option').value = savedRate;
    initAutoRefresh(parseInt(savedRate));
    var ids = ['allTable', 'mainTable', 'nodeTable', 'popMainTable', 'popNodeTable'];
    ids.forEach(function(id) {
        var tableObj = document.getElementById(id);
        if (tableObj && tableObj.rows && tableObj.rows.length > 1) {
            var ipState = localStorage.getItem('ssh_toggle_' + id + '_show-ip');
            var ipHeader = tableObj.querySelector('thead th:nth-child(2)');
            if (ipState === "true") {
                tableObj.classList.add('show-ip');
                if (ipHeader) ipHeader.innerHTML = "IP ADDRESS ⇅";
            } else {
                tableObj.classList.remove('show-ip');
                if (ipHeader) ipHeader.innerHTML = "MAC ADDRESS ⇅";
            }
            var ifaceState = localStorage.getItem('ssh_toggle_' + id + '_show-iface');
            var ifaceHeader = tableObj.querySelector('thead th:nth-child(5)');
            if (ifaceState === "true") {
                tableObj.classList.add('show-iface');
                if (ifaceHeader) ifaceHeader.innerHTML = "IFACE ⇅";
            } else {
                tableObj.classList.remove('show-iface');
                if (ifaceHeader) ifaceHeader.innerHTML = "SSID ⇅";
            }
            var savedCol = localStorage.getItem('ssh_savedSortCol_' + id);
            var savedDir = localStorage.getItem('ssh_savedSortDir_' + id);
            if (savedCol !== null) {
                try {
                    sortTable(parseInt(savedCol), id, true, (savedDir === 'desc'));
                } catch (e) {
                    console.error("Sort failed for " + id, e);
                }
            } else {
                try {
                    sortTable(2, id, false, true);
                } catch (e) {
                    console.error("Default sort failed for " + id, e);
                }
            }
        }
    });
}

var WR_ROUTER_CLOCK = null;
function wrMonotonicTime() {
    return (window.performance && performance.now) ? performance.now() : Date.now();
}

function wrParseRouterClock(value) {
    var match = String(value || '').match(/(?:^|\s)(\d{1,2})\s+(Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)\s+(\d{4})\s+(\d{2}):(\d{2}):(\d{2})\s+([+-])(\d{2})(\d{2})(?=\s|\(|$)/i);
    if (!match) return null;
    var month = ['jan','feb','mar','apr','may','jun','jul','aug','sep','oct','nov','dec'].indexOf(match[2].toLowerCase());
    var day = Number(match[1]), year = Number(match[3]);
    var hour = Number(match[4]), minute = Number(match[5]), second = Number(match[6]);
    var zoneHour = Number(match[8]), zoneMinute = Number(match[9]);
    if (month < 0 || year < 1970 || hour > 23 || minute > 59 || second > 59 ||
        zoneHour > 14 || zoneMinute > 59 || (zoneHour === 14 && zoneMinute !== 0)) return null;
    var calendar = new Date(Date.UTC(year, month, day, hour, minute, second));
    if (calendar.getUTCFullYear() !== year || calendar.getUTCMonth() !== month ||
        calendar.getUTCDate() !== day) return null;
    var offsetMinutes = (zoneHour * 60 + zoneMinute) * (match[7] === '-' ? -1 : 1);
    return { epochMs: calendar.getTime() - offsetMinutes * 60000, offsetMinutes: offsetMinutes };
}

function wrSetRouterClock(value, receivedMark) {
    var parsed = wrParseRouterClock(value);
    if (!parsed) return false;
    WR_ROUTER_CLOCK = {
        epochMs: parsed.epochMs,
        offsetMinutes: parsed.offsetMinutes,
        receivedMark: receivedMark === undefined ? wrMonotonicTime() : receivedMark
    };
    updateLiveClock();
    return true;
}

function wrCurrentRouterTime() {
    if (!WR_ROUTER_CLOCK) return null;
    return new Date(WR_ROUTER_CLOCK.epochMs + wrMonotonicTime() - WR_ROUTER_CLOCK.receivedMark);
}

function wrDateParts(date) {
    if (!date || !Number.isFinite(date.getTime()) || !WR_ROUTER_CLOCK) return null;
    var d = new Date(date.getTime() + WR_ROUTER_CLOCK.offsetMinutes * 60000);
    return {
        year: d.getUTCFullYear(), month: d.getUTCMonth(), day: d.getUTCDate(),
        weekDay: d.getUTCDay(), hours: d.getUTCHours(),
        minutes: d.getUTCMinutes(), seconds: d.getUTCSeconds()
    };
}

const T_FMT = "${T_FMT#+}";
function formatWithTFMT(fmt, routerDate) {
    const parts = wrDateParts(routerDate);
    if (!parts) return 'Router time unavailable';
    const days   = ["Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"];
    const months = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
    const map = {
        "%Y":  parts.year,
        "%m":  String(parts.month + 1).padStart(2, "0"),
        "%b":  months[parts.month],
        "%d":  String(parts.day).padStart(2, "0"),
        "%-d": parts.day,
        "%H":  String(parts.hours).padStart(2, "0"),
        "%-H": parts.hours,
        "%I":  String(((parts.hours + 11) % 12) + 1).padStart(2, "0"),
        "%-I": ((parts.hours + 11) % 12) + 1,
        "%M":  String(parts.minutes).padStart(2, "0"),
        "%S":  String(parts.seconds).padStart(2, "0"),
        "%p":  parts.hours >= 12 ? "PM" : "AM"
    };
    let timeStr = fmt.replace(/%-d|%-H|%-I|%Y|%m|%b|%d|%H|%I|%M|%S|%p/g, m => map[m]);
    if (WR_CONFIG.liveClockshowDay === 1) {
        timeStr = days[parts.weekDay] + ", " + timeStr;
    }
    return timeStr;
}

function updateLiveClock() {
    const el = document.getElementById('liveClock');
    if (!el) return;
    const now = wrCurrentRouterTime();
    if (!now) {
        el.textContent = 'Router time unavailable';
        return;
    }
    el.textContent = formatWithTFMT(T_FMT, now);
}

wrSetRouterClock("$(date "+%a, %d %b %Y %H:%M:%S %z")");
setInterval(updateLiveClock, 1000);

function loadTableHeaders() {
    if (WR_CONFIG.tableHeaders !== 1) {
        return;
    }
    var totalCountEl = document.querySelector('.total-count');
    if (totalCountEl) {
        totalCountEl.innerHTML = 'Total Wireless Devices: <span class="count-highlight" style="color: #000000;">0</span>';
    }
    var mainHeaderSpan = document.querySelector('#mainCol .section-header span');
    if (mainHeaderSpan) {
        mainHeaderSpan.className = "router-style pulse-active";
        mainHeaderSpan.innerText = "Loading Main Router Devices...";
    }
    var nodeHeaderSpan = document.querySelector('#nodeCol .section-header span');
    if (nodeHeaderSpan) {
        nodeHeaderSpan.className = "router-style pulse-active";
        nodeHeaderSpan.innerText = "Loading AiMesh Node Devices...";
    }
    var allHeaderSpan = document.querySelector('#allCol .section-header span');
    if (allHeaderSpan) {
        allHeaderSpan.className = "router-style pulse-active";
        allHeaderSpan.innerText = "Loading All Devices...";
    }
    var timestampSpans = document.querySelectorAll('.section-header span:nth-child(3), .section-header span:last-child');
    timestampSpans.forEach(function(span) {
        if (span.innerText.includes("Updated:")) {
            span.style.color = "#888888";
            span.innerText = "Updated: --";
        }
    });
    var columns = ['#mainCol', '#nodeCol', '#allCol'];
    columns.forEach(function(colId) {
        var row = document.querySelector(colId + ' .temp-load-row');
        if (row) {
            row.style.color = "#888888";
            var spans = row.querySelectorAll(':scope > span');
            if (spans[0]) spans[0].innerText = "CPU: --";
            if (spans[1]) spans[1].innerText = "Load: --";
            if (spans[2]) spans[2].innerText = "Devices: 0";
        }
        document.querySelectorAll(colId + ' .radio-temp-row').forEach(function(r) {
            r.style.color = "#888888";
            r.innerHTML = "2.4G: <span>--</span> 5G: <span>--</span> 6G: <span>--</span>";
        });
        var footerItems = document.querySelectorAll(colId + ' tfoot span, ' + colId + ' tfoot .fw-line');
        footerItems.forEach(function(el) {
            var text = el.textContent.trim();
            if (text.startsWith("Uptime")) {
                el.style.color = "#888888";
                el.innerText = "Uptime: --";
            } else if (text.startsWith("Reboot")) {
                el.style.color = "#888888";
                el.innerText = "Reboot: --";
            } else if (text.startsWith("FW")) {
                el.style.color = "#888888";
                el.innerText = "FW: --";
            }
        });
    });
    var tableIds = ['mainTable', 'nodeTable', 'allTable'];
    tableIds.forEach(function(id) {
        var table = document.getElementById(id);
        if (table && table.tBodies[0]) {
            table.tBodies[0].innerHTML = '';
        }
    });
    var rssiSpans = document.querySelectorAll('.rssi-quality-bar .rssi-font');
    rssiSpans.forEach(function(span) {
        span.style.color = "#000000";
        span.innerText = "0";
    });
}

var timeLeft = 0; var refreshTimer = null; var isRefreshing = false;
function triggerRefresh() {
    if (isRefreshing) return;
    isRefreshing = true;
    if (typeof loadTableHeaders === "function") {
        loadTableHeaders();
    }
    var btn = document.querySelector('.button-trigger');
    if (btn) {
        btn.innerText = "Refreshing...";
        btn.classList.add('refresh-pulse');
    }
    var expires = new Date(Date.now() + 30000).toUTCString();
    document.cookie = "report_done=true; expires=" + expires + "; path=/";

    applyService('start_report_refresh');

    var scanTime = WR_CONFIG.scanTime;
    var delay = Math.max(2500, Math.ceil((scanTime * 1000) + 1500));
    setTimeout(function() {
        window.location.reload();
    }, delay);
}

document.addEventListener('DOMContentLoaded', function() {
    // Right-click listener for resetting stats
    if (!WR_CONFIG.runTime) return;
    var triggerBtn = document.querySelector('.button-trigger');
    if (triggerBtn) {
        triggerBtn.addEventListener('contextmenu', function(e) {
            e.preventDefault();
            if (confirm("Are you sure you want to reset stats?")) {
                try { localStorage.removeItem('ssh_runtimeStats_v1'); } catch (err) {}
                triggerBtn.innerText = "Resetting...";
                triggerBtn.classList.add('refresh-pulse');
                var expires = new Date(Date.now() + 30000).toUTCString();
                document.cookie = "report_done=true; expires=" + expires + "; path=/";

                applyService('start_report_resetstats')

                .then(function() {
                    setTimeout(function() {
                        window.location.reload();
                    }, 3000);
                });
            }
        });
    }
});

window.addEventListener('load', function() {
    if (document.cookie.indexOf("report_done=true") === -1) {
        setTimeout(function() {
            triggerRefresh();
        }, 250);
    } else {
        console.log("Cookie found: Skipping auto-refresh to prevent loop.");
    }
});

function initAutoRefresh(seconds) {
    clearInterval(refreshTimer);
    if (seconds > 0) {
        timeLeft = seconds;
        refreshTimer = setInterval(function() {
            timeLeft--;
            if (timeLeft <= 0) {
                triggerRefresh();
                clearInterval(refreshTimer);
            }
            document.getElementById('refresh-countdown').innerHTML = "&nbsp;" + timeLeft + "s";
        }, 1000);
    } else {
        document.getElementById('refresh-countdown').innerHTML = "";
    }
}

window.addEventListener('DOMContentLoaded', function() {
    const selectEl = document.getElementById('refresh-option');
    if (selectEl) {
        selectEl.addEventListener('change', function() {
            localStorage.setItem('ssh_wifiReportAutoRefresh', this.value);
            initAutoRefresh(parseInt(this.value));
        });
    }
});

document.addEventListener('mouseover', function(e) {
    // Only needed for button hover
    // Handle <select>
    const sel = e.target.closest('select[data-status]');
    if (sel && !sel.dataset.hovering) {
        const placeholder = sel.options[0];
        if (placeholder) {
            sel.dataset.originalText = placeholder.text;
            placeholder.text = sel.dataset.status;
            sel.dataset.hovering = "1";
        }
        return;
    }

    // Handle <button>
    const btn = e.target.closest('button[data-status]');
    if (btn && !btn.dataset.hovering) {
        btn.dataset.originalText = btn.innerText;
        btn.innerText = btn.dataset.status;
        btn.dataset.hovering = "1";
    }
});

document.addEventListener('mouseout', function(e) {
    // Handle <select>
    const sel = e.target.closest('select[data-status]');
    if (sel && sel.dataset.hovering && !sel.contains(e.relatedTarget)) {
        const placeholder = sel.options[0];
        if (placeholder && sel.dataset.originalText) {
            placeholder.text = sel.dataset.originalText;
        }
        delete sel.dataset.hovering;
        return;
    }

    // Handle <button>
    const btn = e.target.closest('button[data-status]');
    if (btn && btn.dataset.hovering && !btn.contains(e.relatedTarget)) {
        if (btn.dataset.originalText) {
            btn.innerText = btn.dataset.originalText;
        }
        delete btn.dataset.hovering;
    }
});

var optionsTimeout = null;
function toggleSecondaryRow() {
    var secondaryRow = document.getElementById('secondaryButtonRow');
    var optionsBtn = document.getElementById('btnOptionsToggle');
    if (optionsTimeout) {
        clearTimeout(optionsTimeout);
        optionsTimeout = null;
    }
    if (secondaryRow.style.display === "none" || secondaryRow.style.display === "") {
        secondaryRow.style.display = "flex";
        optionsBtn.classList.add('active');
        optionsTimeout = setTimeout(function() {
            secondaryRow.style.display = "none";
            optionsBtn.classList.remove('active');
            optionsTimeout = null;
        }, 30000);
    } else {
        secondaryRow.style.display = "none";
        optionsBtn.classList.remove('active');
    }
}

function applyService(service) {
    // applyService('start_report_service')
    const currentPage = window.location.pathname.replace(/^\//, '');
    const body = 'action_mode=apply&rc_service=' + service +
                 '&current_page=' + encodeURIComponent(currentPage) +
                 '&next_page=' + encodeURIComponent(currentPage);
    return fetch('/apply.cgi', {
        method: 'POST',
        body: body
    });
}

function applyInitialUpdateButtonState() {
    var btn = document.getElementById("wrUpdateBtn");
    if (btn && typeof syncUpdateButton === "function") {
        syncUpdateButton(btn);
    }
}

if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", applyInitialUpdateButtonState);
} else {
    applyInitialUpdateButtonState();
}

function getUpdateButtonLabel() {
    var state = (window.WR_CONFIG && WR_CONFIG.updateState) || "";
    return (state === "OUTDATED" || state === "HASH_DIFF")
        ? "Click to Update"
        : "Check for Update";
}

function syncUpdateButton(btn) {
    if (!btn) {
        return;
    }
    btn.innerText = getUpdateButtonLabel();
}

function triggerUpdate(btn, actionText) {
    if (window._serviceBusy) {
        return;
    }
    var state = (window.WR_CONFIG && WR_CONFIG.updateState) || "";
    var isUpdateAction = (state === "OUTDATED" || state === "HASH_DIFF");
    var serviceName = isUpdateAction ? "start_report_update" : "start_report_webcheck";
    if (isUpdateAction && !window.confirm("Do you want to update to the latest version?")) {
        return;
    }
    window._serviceBusy = true;
    if (btn) {
        btn.innerText = actionText || (isUpdateAction ? "Updating..." : "Checking...");
        btn.classList.add("refresh-pulse");
    }

    applyService(serviceName)
        .then(function() {
            var waitMs = isUpdateAction ? 5000 : 3000;
            setTimeout(function() {
                if (btn) {
                    btn.innerText = isUpdateAction ? "Updated" : "Up to Date";
                    setTimeout(function() {
                        btn.classList.remove("refresh-pulse");
                        syncUpdateButton(btn);
                        window._serviceBusy = false;
                    }, 5000);
                } else {
                    window._serviceBusy = false;
                }
                if (typeof triggerRefresh === "function") {
                    triggerRefresh();
                } else {
                    window.location.reload();
                }
            }, waitMs);
        })
        .catch(function() {
            window._serviceBusy = false;
            if (btn) {
                btn.classList.remove("refresh-pulse");
                syncUpdateButton(btn);
            }
        });
}

function ipPadding() {
    const selectElem = document.getElementById('webPadding');
    if (!selectElem) return;
    const choice = selectElem.value;
    if (choice !== "1" && choice !== "2" && choice !== "3") return;
    selectElem.classList.add('refresh-pulse');

    applyService('start_report_ippadding' + choice)

    .then(function() {
        setTimeout(function() {
            if (typeof triggerRefresh === 'function') {
                triggerRefresh();
            } else {
                window.location.reload();
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("IP Padding failed:", err);
        selectElem.classList.remove('refresh-pulse');
    });
}

function webThemes() {
    const selectElem = document.getElementById('themeSelect');
    if (!selectElem) return;
    const choice = selectElem.value;
    if (choice !== '1' && choice !== '2' && choice !== '3') return;
    selectElem.classList.add('refresh-pulse');

    applyService('start_report_theme' + choice)

    .then(function () {
        setTimeout(function () {
            if (typeof triggerRefresh === 'function') {
                triggerRefresh();
            } else {
                window.location.reload();
            }
        }, 1000);
    })
    .catch(function (err) {
        console.error('Web Themes failed:', err);
        selectElem.classList.remove('refresh-pulse');
    });
}

function rssiHistory(btn) {
    if (btn) {
        btn.innerText = "Toggling On/Off";
        btn.classList.add('refresh-pulse');
    }

    applyService('start_report_rssihistory')

    .then(function() {
        setTimeout(function() {
            if (typeof triggerRefresh === 'function') {
                triggerRefresh();
            } else {
                window.location.reload();
            }
            if (btn) {
                btn.innerText = "Toggling On/Off";
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("RSSI tooltips failed:", err);
        if (btn) {
            btn.innerText = "RSSI Tooltips";
            btn.classList.remove('refresh-pulse');
        }
    });
}

function runtimeTracking(btn) {
    if (btn) {
        btn.innerText = "Toggling On/Off";
        btn.classList.add('refresh-pulse');
    }

    applyService('start_report_runtimetracking')

    .then(function() {
        setTimeout(function() {
            if (typeof triggerRefresh === 'function') {
                triggerRefresh();
            } else {
                window.location.reload();
            }
            if (btn) {
                btn.innerText = "Toggling On/Off";
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("Runtime tracking failed:", err);
        if (btn) {
            btn.innerText = "Runtime Tracking";
            btn.classList.remove('refresh-pulse');
        }
    });
}

function hostColor(btn) {
    if (btn) {
        btn.innerText = "Colored⇄Numbered";
        btn.classList.add('refresh-pulse');
    }

    applyService('start_report_hostcolor')

    .then(function() {
        setTimeout(function() {
            if (typeof triggerRefresh === 'function') {
                triggerRefresh();
            } else {
                window.location.reload();
            }
            if (btn) {
                btn.innerText = "Colored⇄Numbered";
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("Hostname coloring failed:", err);
        if (btn) {
            btn.innerText = "Hostname";
            btn.classList.remove('refresh-pulse');
        }
    });
}

function timeDate() {
    const selectElem = document.getElementById('timeSelect');
    if (!selectElem) return;
    const choice = selectElem.value;
    if (choice < "1" || choice > "8") return;
    selectElem.classList.add('refresh-pulse');

    applyService('start_report_timedate' + choice)

    .then(function() {
        setTimeout(function() {
            if (typeof triggerRefresh === 'function') {
                triggerRefresh();
            } else {
                window.location.reload();
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("Set Time/Date/Temp failed:", err);
        selectElem.classList.remove('refresh-pulse');
    });
}

function wirelessBackhaul(btn) {
    if (btn) {
        btn.innerText = "Toggling On/Off";
        btn.classList.add('refresh-pulse');
    }

    applyService('start_report_wirelessbackhaul')

    .then(function() {
        setTimeout(function() {
            if (typeof triggerRefresh === 'function') {
                triggerRefresh();
            } else {
                window.location.reload();
            }
            if (btn) {
                btn.innerText = "Toggling On/Off";
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("Backhaul failed:", err);
        if (btn) {
            btn.innerText = "Backhaul";
            btn.classList.remove('refresh-pulse');
        }
    });
}

function tableHeaders(btn) {
    if (btn) {
        btn.innerText = "Show⇄Hide";
        btn.classList.add('refresh-pulse');
    }

    applyService('start_report_tableheaders')

    .then(function() {
        setTimeout(function() {
            if (typeof triggerRefresh === 'function') {
                triggerRefresh();
            } else {
                window.location.reload();
            }
            if (btn) {
                btn.innerText = "Show⇄Hide";
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("Table Headers:", err);
        if (btn) {
            btn.innerText = "Table Headers";
            btn.classList.remove('refresh-pulse');
        }
    });
}

function radioTemps(btn) {
    if (btn) {
        btn.innerText = "Show⇄Hide";
        btn.classList.add('refresh-pulse');
    }

    applyService('start_report_radiotemps')

    .then(function() {
        setTimeout(function() {
            if (typeof triggerRefresh === 'function') {
                triggerRefresh();
            } else {
                window.location.reload();
            }
            if (btn) {
                btn.innerText = "Show⇄Hide";
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("Radio Temps:", err);
        if (btn) {
            btn.innerText = "Radio Temps";
            btn.classList.remove('refresh-pulse');
        }
    });
}

function showFirmware(btn) {
    if (btn) {
        btn.innerText = "Show⇄Hide";
        btn.classList.add('refresh-pulse');
    }

    applyService('start_report_showfirmware')

    .then(function() {
        setTimeout(function() {
            if (typeof triggerRefresh === 'function') {
                triggerRefresh();
            } else {
                window.location.reload();
            }
            if (btn) {
                btn.innerText = "Show⇄Hide";
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("Firmware failed:", err);
        if (btn) {
            btn.innerText = "Firmware";
            btn.classList.remove('refresh-pulse');
        }
    });
}

function uptimePulse(btn) {
    const rawInput = window.prompt("Enter uptime pulse interval in minutes (0 - 1440):");
    if (rawInput === null) return;
    const trimmed = rawInput.trim();
    if (!/^\d+$/.test(trimmed)) {
        window.alert("Please enter a whole number between 0 and 1440.");
        return;
    }
    const minutes = Number(trimmed);
    if (minutes < 0 || minutes > 1440) {
        window.alert("Value must be between 0 and 1440 minutes.");
        return;
    }
    if (btn) btn.classList.add('refresh-pulse');

    applyService('start_report_utpulse' + minutes)

    .then(function() {
        setTimeout(function() {
            if (typeof triggerRefresh === 'function') {
                triggerRefresh();
            } else {
                window.location.reload();
            }
        }, 1000);
    })
    .catch(function(err) {
        console.error("Uptime Pulse failed:", err);
        if (btn) btn.classList.remove('refresh-pulse');
    });
}

function switchTab(view) {
    localStorage.setItem('ssh_wifiReportView', view);
    var split = document.getElementById('splitView');
    var all = document.getElementById('allCol');
    var btnSplit = document.getElementById('btnSplit');
    var btnAll = document.getElementById('btnAll');
	var allBar = document.getElementById('allDevicesQualityBar');
    if(view === 'all') {
        if (split) split.style.display = 'none';
        if (all) all.style.display = 'flex';
		if (allBar) allBar.style.display = 'flex';
        if (btnAll) btnAll.classList.add('active');
        if (btnSplit) btnSplit.classList.remove('active');
    } else {
        if (split) split.style.display = 'flex';
        if (all) all.style.display = 'none';
		if (allBar) allBar.style.display = 'none';
        if (btnSplit) btnSplit.classList.add('active');
        if (btnAll) btnAll.classList.remove('active');
    }
}

function toggleCols(tId, cls, header, labelA, labelB) {
    var table = document.getElementById(tId);
    if(!table) return;
    var isActive = table.classList.toggle(cls);
    header.innerHTML = (isActive ? labelB : labelA) + " ⇅";
    localStorage.setItem('ssh_toggle_' + tId + '_' + cls, isActive ? "true" : "false");
    var colIdx = (cls === 'show-ip') ? 1 : 4;
    sortTable(colIdx, tId, true);
}

function sortTable(n, tId, keepDir, forceDesc) {
    var table = document.getElementById(tId);
    if (!table) return;
    var tbody = table.tBodies[0];
    var rows = Array.prototype.slice.call(tbody.rows);
    if (!rows.length) return;
    var dir = table.getAttribute("data-dir-" + n) || "asc";
    if (forceDesc) {
        dir = "desc";
    } else if (!keepDir) {
        dir = (dir === "asc") ? "desc" : "asc";
    }
    table.setAttribute("data-dir-" + n, dir);
    localStorage.setItem('ssh_savedSortCol_' + tId, n);
    localStorage.setItem('ssh_savedSortDir_' + tId, dir);
    if (window.event && window.event.type === 'contextmenu' && n === 0) {
        localStorage.setItem('ssh_savedSortNodeMode_' + tId, 'true');
    } else if (window.event && window.event.type === 'click') {
        localStorage.removeItem('ssh_savedSortNodeMode_' + tId);
    }

    var headers = table.querySelectorAll('th');
    headers.forEach(function(h, idx) {
        var txt = h.innerText.toUpperCase();
        if (idx === 1) {
            h.innerHTML = table.classList.contains('show-ip') ? "IP ADDRESS ⇵" : "MAC ADDRESS ⇵";
        } else if (txt.includes("RSSI")) {
            h.innerHTML = "RSSI<span class='sup-header'>ᵈᴮᵐ</span>";
        } else if (txt.includes("RX/TX")) {
            h.innerHTML = "RX/TX<span class='sup-header'>ᵐᵇᵖˢ</span>";
        } else if (txt.includes("BAND")) {
            h.innerHTML = "BAND<span class='sup-header'>ᵐʰᶻ</span>";
        } else if (idx === 4) {
            h.innerHTML = table.classList.contains('show-iface') ? "IFACE ⇵" : "SSID ⇵";
        }
    });

    rows.sort(function(a, b) {
        var valA, valB;
        var cellA = a.cells[n];
        var cellB = b.cells[n];

        if (n === 0) {
			var getNodeNum = function(cell) {
				var match = cell.innerHTML.match(/<sup>(\d+)<\/sup>/);
				return match ? parseInt(match[1]) : 0;
			};
			var getCleanTxt = function(cell) {
				return cell.innerText.trim();
			};
			var isRightClick = (window.event && window.event.type === 'contextmenu');
			var isNodeModeSaved = (localStorage.getItem('ssh_savedSortNodeMode_' + tId) === 'true');
			if (isRightClick || isNodeModeSaved) {
				var nodeA = getNodeNum(cellA);
				var nodeB = getNodeNum(cellB);
				if (nodeA !== nodeB) {
					return dir === "asc" ? nodeA - nodeB : nodeB - nodeA;
				}
			}
			var txtA = getCleanTxt(cellA);
			var txtB = getCleanTxt(cellB);
			return dir === "asc" ? txtA.localeCompare(txtB) : txtB.localeCompare(txtA);
		}

        if (n === 1) {
            var sel = table.classList.contains('show-ip') ? '.ip-val' : '.mac-val';
            valA = cellA.querySelector(sel).getAttribute('data-sort');
            valB = cellB.querySelector(sel).getAttribute('data-sort');
            if (sel === '.mac-val') {
                return dir === "asc" ? valA.localeCompare(valB) : valB.localeCompare(valA);
            }

        } else if (n === 3) {
            // Custom RX/TX parsing for column 3: extracts both numbers (e.g., "52 / 65" -> RX: 52, TX: 65)
            var parseRxTx = function(cell) {
                var txt = cell.innerText.trim();
                var match = txt.match(/(\d+)\s*\/\s*(\d+)/);
                if (match) {
                    return {
                        rx: parseInt(match[1], 10),
                        tx: parseInt(match[2], 10)
                    };
                }
                var spanA = cell.querySelector('span[data-sort]');
                var val = spanA ? parseInt(spanA.getAttribute('data-sort'), 10) : 0;
                return { rx: val, tx: val };
            };

            var valA = parseRxTx(cellA);
            var valB = parseRxTx(cellB);

            // Primary sort by TX, secondary tie-breaker sort by RX
            if (valA.tx !== valB.tx) {
                return dir === "asc" ? valA.tx - valB.tx : valB.tx - valA.tx;
            }
            return dir === "asc" ? valA.rx - valB.rx : valB.rx - valA.rx;

        } else if (n === 4) {
            var sel = table.classList.contains('show-iface') ? '.iface-val' : '.ssid-val';
            valA = cellA.querySelector(sel).innerText.trim().toLowerCase();
            valB = cellB.querySelector(sel).innerText.trim().toLowerCase();

        } else if (n === 5) {
            // Custom Band & Width parsing for column 5
            var parseBand = function(cell) {
                var txt = cell.innerText.trim().toLowerCase();
                // Extract band prefix weight (2.4g -> 2.4, 5g -> 5, 6g -> 6)
                var bandVal = 0;
                if (txt.includes('2.4')) bandVal = 2.4;
                else if (txt.includes('5')) bandVal = 5.0;
                else if (txt.includes('6')) bandVal = 6.0;

                // Extract channel width inside parentheses if present (e.g., (160) -> 160)
                var widthVal = 0;
                var match = txt.match(/\((\d+)\)/);
                if (match) {
                    widthVal = parseInt(match[1], 10);
                }
                // Return a combined sortable number: Band * 1000 + Width (e.g., 5000 + 160 = 5160)
                return (bandVal * 1000) + widthVal;
            };
            var scoreA = parseBand(cellA);
            var scoreB = parseBand(cellB);
            return dir === "asc" ? scoreA - scoreB : scoreB - scoreA;

        } else if (n === 6) {
            var spanA = cellA.querySelector('span[data-sort]');
            valA = spanA ? parseInt(spanA.getAttribute('data-sort'), 10) : 0;
            var spanB = cellB.querySelector('span[data-sort]');
            valB = spanB ? parseInt(spanB.getAttribute('data-sort'), 10) : 0;
        } else if (cellA.hasAttribute('data-sort')) {
            valA = cellA.getAttribute('data-sort');
            valB = cellB.getAttribute('data-sort');
        } else {
            valA = cellA.innerText.trim();
            valB = cellB.innerText.trim();
        }
        var numA = parseFloat(valA);
        var numB = parseFloat(valB);
        if (!isNaN(numA) && !isNaN(numB)) {
            return dir === "asc" ? numA - numB : numB - numA;
        }
        return dir === "asc" ? valA.localeCompare(valB) : valB.localeCompare(valA);
    });

    rows.forEach(function(r) {
        tbody.appendChild(r);
    });
}

function openPopout() {
    localStorage.setItem('ssh_wifiReportPopoutOpen', 'true');
    var body = document.getElementById('popoutBody'); body.innerHTML = "";
    var mCol = document.getElementById('mainCol');
    var nCol = document.getElementById('nodeCol');
    if (!mCol || !nCol) return;
    mCol = mCol.cloneNode(true);
    nCol = nCol.cloneNode(true);
    mCol.removeAttribute('id');
    nCol.removeAttribute('id');

    [mCol, nCol].forEach(col => {
        let radioRow = col.querySelector('.radio-temp-row');
        if (radioRow) {
            radioRow.style.marginTop = "-4px";
            radioRow.style.marginBottom = "-16px";
            radioRow.style.paddingTop = "0px";
            radioRow.style.paddingBottom = "0px";
        }
    });

    mCol.querySelector('table').id = "popMainTable";
    nCol.querySelector('table').id = "popNodeTable";
    mCol.querySelectorAll('th').forEach(function(th, i) {
        if(i===1) th.onclick = function() { toggleCols('popMainTable', 'show-ip', this, 'MAC ADDRESS', 'IP ADDRESS'); };
        else if(i===4) th.onclick = function() { toggleCols('popMainTable', 'show-iface', this, 'SSID', 'IFACE'); };
        else th.onclick = function() { sortTable(i, 'popMainTable'); };
    });

    nCol.querySelectorAll('th').forEach(function(th, i) {
        if(i===1) th.onclick = function() { toggleCols('popNodeTable', 'show-ip', this, 'MAC ADDRESS', 'IP ADDRESS'); };
        else if(i===4) th.onclick = function() { toggleCols('popNodeTable', 'show-iface', this, 'SSID', 'IFACE'); };
        else th.onclick = function() { sortTable(i, 'popNodeTable'); };
    });

    var mainWrapper = document.createElement('div');
    Object.assign(mainWrapper.style, { display: "flex", flexDirection: "column", flex: "1", maxWidth: "49.5%" });
    Object.assign(mCol.style, { maxWidth: "100%", width: "100%" });
    mainWrapper.appendChild(mCol);
    var originalBar = document.querySelector('.rssi-quality-bar');
    if (originalBar) {
        var popoutBar = originalBar.cloneNode(true);
        popoutBar.id = "popoutQualityBar";
        Object.assign(popoutBar.style, { display: "flex", justifyContent: "center", margin: "15px auto 0 auto", width: "100%" });
        mainWrapper.appendChild(popoutBar);
    }
    body.appendChild(mainWrapper);
    body.appendChild(nCol);
    document.getElementById('popoutModal').style.display = 'flex';
}

function closePopout() {
    document.getElementById('popoutModal').style.display = 'none';
    localStorage.setItem('ssh_wifiReportPopoutOpen', 'false');
}

function toggleFullView(forceState) {
    var container = document.getElementById('wifiReportContainer');
    if (!container) return;

    var active = document.fullscreenElement === container;
    var next = (typeof forceState === 'boolean') ? forceState : !active;

    if (next) {
        if (document.body.classList.contains('wr-wide-mode')) {
            toggleWideView(false);
        }

        if (container.requestFullscreen) {
            container.requestFullscreen().catch(function(err) {
                console.warn('Fullscreen failed:', err);
            });
        } else if (container.webkitRequestFullscreen) { // Safari
            container.webkitRequestFullscreen();
        }
    } else if (document.fullscreenElement) {
        document.exitFullscreen();
    }

    setFullButtonState(next);
}

function setFullButtonState(isFull) {
    var btn = document.getElementById('btnFull');
    if (!btn) return;
    var label = isFull ? 'Exit' : 'Full';
    btn.innerHTML = label + ' <span style="color:#30d158; margin-left: 6px;">⛶</span>';
    btn.classList.toggle('active', isFull);
}

// #AG-2.9.4
['fullscreenchange', 'webkitfullscreenchange'].forEach(function(evtName) {
    document.addEventListener(evtName, function() {
        var container = document.getElementById('wifiReportContainer');
        var fsEl = document.fullscreenElement || document.webkitFullscreenElement;
        setFullButtonState(fsEl === container);
    });
});

function toggleWideView(forceState) {
    var active = document.body.classList.contains('wr-wide-mode');
    var next = (typeof forceState === 'boolean') ? forceState : !active;

    if (next) {
        // Exit true fullscreen if currently active before enabling Wide mode
        var container = document.getElementById('wifiReportContainer');
        if (document.fullscreenElement) {
            document.exitFullscreen();
        } else if (document.webkitFullscreenElement) { // Safari
            document.webkitExitFullscreen();
        }
        setFullButtonState(false);
    }

    document.body.classList.toggle('wr-wide-mode', next);
    setWideButtonState(next);

    var reportContainer = document.getElementById('wifiReportContainer');
    if (next && reportContainer) reportContainer.scrollTop = 0;
}

function setWideButtonState(isWide) {
    var btn = document.getElementById('btnWide');
    if (!btn) return;
    var label = isWide ? 'Exit' : 'Wide';
    var glyph = isWide ? '⤡' : '⤢';
    btn.innerHTML = label + ' <span style="color:#30d158; margin-left: 6px;">' + glyph + '</span>';
    btn.classList.toggle('active', isWide);
}

document.addEventListener('contextmenu', function(e) {
    var h = e.target.closest('th');
    if (h && Array.prototype.indexOf.call(h.parentNode.children, h) === 0) {
        var table = h.closest('table');
        if (!table) return;
        if (table.closest('#mainCol')) {
            return;
        }
        e.preventDefault();
        sortTable(0, table.id, false, false);
    }
});

['mouseover', 'mousemove', 'mouseout'].forEach(eventType => {
    document.addEventListener(eventType, function(e) {
        const container = e.target.closest('.rssi-container');
        if (!container) return;
        const tooltip = container.querySelector('.rssi-tooltip');
        if (!tooltip) return;
        switch (e.type) {
            case 'mouseover':
                tooltip.style.visibility = 'visible';
                tooltip.style.opacity = '1';
                break;
            case 'mousemove':
                tooltip.style.left = (e.clientX + 15) + 'px';
                tooltip.style.top = (e.clientY - tooltip.offsetHeight - 15) + 'px';
                break;
            case 'mouseout':
                tooltip.style.visibility = 'hidden';
                tooltip.style.opacity = '0';
                break;
        }
    });
});
</script>
</body>
</html>
HTML

rm -f /jffs/addons/wirelessreport-ssh/*.sig* 2>/dev/null
rm -rf "$ARP_CACHE" "$YAZ_CACHE" "$CUSTOM_CLIENTS_CACHE" "$NODE_DATA" 2>/dev/null
rm -rf "$DEVICE_LIST_CACHE" "$DHCPSTATIC_CACHE" "$LEASES_CACHE" 2>/dev/null
}

case "$1" in
    amtmupdate)
		shift
        ScriptUpdateFromAMTM "$@"
        exit "$?"
        ;;
    install)
        main_init
        install_menu
        ;;
    mount)
        mount_webpage
        ;;
    *hostcolor)
        do_host_color
        ;;
    *ippadding*)
        do_ippadding "$1"
        ;;
    *radiotemps)
        do_radiotemps
        ;;
    *resetstats)
        rm -f "$RUNTIME_DB" 2>/dev/null
        run_report
        ;;
    *rssihistory)
        do_rssi_history
        ;;
    *runtimetracking)
        do_runtime_tracking
        do_runtime_logcheck
        ;;
    *showfirmware)
        do_showfirmware
        ;;
    *tableheaders)
        do_tableheaders
        ;;
    *timedate*)
        do_timedate "$1"
        ;;
    *theme*)
        do_change_theme "$1"
        ;;
    *update)
        check_github force
        if do_update; then webui_update; fi
        ;;
    *utpulse*)
        do_uptime_pulse "$1"
        ;;
    *webcheck)
        check_github force
        last_check
        ;;
    *wirelessbackhaul)
        do_backhaul
        ;;
    *)
		run_report
        ;;
esac
#Signature: sigmon/1 project=WirelessReportSSH file=wirelessreport-ssh.sh version=2.9.5 sig=ecdsa-p521-sha512 key=sha256:684b7b8e1c0b01784cc323603e4ee0e7422b83d77f8ba48d0333723a2eaea4ab pq=ML-DSA-87 pqkey=sha256:cd19d37c928f379c31423555b3c9796c69bc952e6841a720f4467515381fa8a4
#Signed: 2027-01-02 01:44:00 UTC (v2.9.5)
#-----BEGIN ML-DSA-87 SIGNATURE-----
#ixJiL4XpCxM0jwlJ8oDoml3a5wXP9UC8f2RAoogK7dumCEMmBqn/z/FaPBsZuskh
#hnm1ueZ0nkP/NVzLCMJ92ok4uVp0864Yy9wXl4g6LjsgRMT49S2ni/5AwXyYDa9Z
#yND0JcqIuJIs52uzByImTFfAYVEH+D2lbzY+X7znCkSG/oP0M8vXtY48sp8ktBPf
#yGFxh+5tHwn1KB4P4KZyrgfkjWF8oukdHCaCs6jGmwCQrSv78QYhlddvguVgm7MC
#LhjEx3xYlVVmnShTPAAzLIkIvV9MvfdfEfsTTUZFd+8WctegFYqle7jeHz5aBfmV
#grrf0uNm5wWGLYxZTE6bQqpq6ocT6g8OsBYXwZvcduFAbxmoKN+dzCfUOxQfUW5H
#0i/OuMWS6s5DejWXttZ1DFreNw/rPC+NT2wZfxy1020c1vcNr4U8uMm5YSwyCTZO
#bhe23m980sxxbzgauj96MAaaXSnjFMJ/I48WH+cj+ETtutHj8Xci92gy3xhHe3Aa
#6miEI6QU7+Rg/z6sLplKmj6Cm6VZrwo+ZefcrK6y6bxQwDtZFnOZQtRGqI5FV+6d
#rwDDVkI3FOupmvzHik1kdKlgsxvvZwUxDPg7nPJOJQTCZCdgDRyy1BNjuR1fgujQ
#Sxe+gf81Sj8n9ohVbWJdfGdRkxV/yWpMPDcZR/48hDgCCp0lxuqJj6SsYnVwyRLS
#jlrQvGzZ/HQ7wp8YunjP1FCngOAJwka6zSeU/gLa28Sp+UIq4Ro7Jb1p149uuep4
#QTqjHQlxFbt/DlNpaOd7GP5RF0HRJyrXioxa4fKfk7pqGksAA4JkAHk7PzpVjfbJ
#xV0+6yqjLhXS4aAuqsk/KisfhxrUo7PqBVp6bXeNavyp0DLCPZX6zJ8saITZIz0B
#/nfXrxsaTLsOdnCFRvjgm7L8+lNKP/ebl4dcp5RC48rV/ykwFFlP69o1+PQTLdGo
#RbZOAIMZHXzpVcdwMhIFeZvF9qhctUaC2x73peb+ERGqMI1oE8c7H5T7NqucHQt2
#6Nq7I82J+twsUSdNJiwy8Q9KmfrcfRV0N8qSYh+KI9VxFuEmPon67JplrwYkp3S8
#oXry5PHd5H4WbAr/wxPb2h/5+l7GLdPjPQpQasGrY4wCQaFuXqIMk3wd7Fskaj8q
#reM66BNDKRLlzU5DGBZorlSWKw5Q/Q3oMSHD7NVqOE8sEqTB2BBs7KJ2J+vLT+Dj
#pYouTZIAUx4+Ji06+qxDWeZtJxv+omnJAVFd2jFoPVZV1vD9eKONHWd7EFzC9goT
#lAzrwMA5QSU8bOH1lAmkSUJPx7HJLYSamEHOFJ26N3cogK+NwIFJasJG6k0Uty18
#5I6dRXPJiLoSHasYZzmqZKRXJLILFfgXTEp10T8Be33gWGuCwOwR0JHE8Nx4jBHD
#EvpLaEQ+aQS4/jNfowjIhs74KzyQjpshTTKhuFRViJ2HHepAnBatslq5CXDRHxdh
#PCoXHziGqHo2fm9Vo+88YRPyqoxhS8aQRSS4Y9VYqSWjrMb1nqcz3/BzGLk4qWox
#MEFYjgXPKlK09srd6N9aic8V4j1+3R+Oqj5NeWFHb6BIXdUj9e/FQJjRvojaC5lU
#/RGacikBEiFJ1jIpgab8Ioa/yLcLb9+0QNG+03XmPk0XA8cYji4kf+fYhVAmPWNr
#S52ksqsksuZHn7XmITdEGLD4r4BW5xRur+afZd3oBDfnR5gNV8Otk81u+VhwZ4CP
#UmIVIxWrmOFo5o9HHPeOURrH8zTTD66n7Nd/K9SZIGuj53w7ncQMq8a+OSVSBmqi
#SxaOmQ8JuZnmzOXVgqP7hmtIabfWnZdgKQVgUy2RvzTBunlompjSJHkPAjR095rK
#PYyUuDF8Xs8FkkfqevruG+exjEfzVNq5UcjxSKbkoIQkoKy5qpjJnAUl0v/l/Wsb
#1DoyZbOQQCUqqWAvfi1AEeKFrhQgay1pRDrBpxW1jSck6kygsJto3ySxaXHHMR8C
#rZ4Eg00kGfAFHRTiuj3Z7buUHb7D3G+GSpUgyFNdOF1MIX4EjZ1e9u8tkHf7orqd
#/sorJAjh7kyB7halruZRHfItVAeHyFWsMZTn4eZXVj+jar+7Vyvto1WGimm7s3gH
#ZNIvVvmMkCOF2EOMK2U3ZaQOr249b4bHsu4M/Fd8RT7BNXBfS/1HatIMuCfykSsj
#g5hGx8sPiezMRD+oi4FQ+j8Bf8MkYEPzAwvvBDUfLoW2ls9RYhyvbRROxRt97w5C
#6XM9+cT1iOgr7b4KPe/bbI8XTj5RVXZh3mS8xUFKOLf+gfB8Sy9/qQnD0YYf1A7R
#zSEQ0Qafrn7ZHe1BVHvm3NZ6Eg8uh/nwV0tW+yWffZEA/LNFH52bfqG1eiLeWdZz
#IdA1a02qTZDV7nbwR2b/DwDbzDCfZm9tyT0qxW9q6kUSFCeYehmOKn3aQp3fKKUF
#w/E/r0cVX9HFKETsrLCzolcOfeh+WS99rIRQ0JFrv0q12BIRDH90RajUe+XmZ5jh
#xEcaMWFbxHR9rRA7SegjCQW6bSDYz7bKN6UMn0ZEdKNT4m7glEEOvfFO+R1k0kBh
#5/Jt1pPhK/DyVbJnQbe880s10LOse4ob0Xa22514DueGc4YsrJ474KwHYyvI3mSH
#tapA/rqKRKoi7iKYl9bTKMEta73QUkhx1d4e7sqkh1EzpeIs7NybkYo1Sn+b1iC8
#2HDhR5tpE6cr9m0YFzbmMcNL3/Qz6+/pWlh2qgZNH10peRIDquSWagHzwlVWsk86
#qGOdw7TASoqMgTzzG2isVPezCpuPhWfsKbRDo6qLrN4H6KqgyO1bdqEnKQAxS0AD
#ZhekpuvbI/UVbfiUtqqscrCu7alj96dL3bdOR/+koUwVl/EZw6IljPrKRn6bPa3r
#Z8GBkIZYAsDYdf9wYTicqXjR+JcZFGuPUrqkno2msZtZM2OrrKafoX0yuGLxHApg
#XCcg2SKo5m/IFvAHhAVHgs9uI7wSlpsLntJRngOeFH2cFXWnFO5oQQY5quwlEFmL
#ieXT9rtHWWzUqm0O7jrtQb29ZfIQkU9QbMpRN0JpRxQCDF/bmBIHFlyGPKonSslw
#RalAvpSJBMpVDhwOjd1hvyST9mpEOZhBkzNzExQTjJ5CKj7QIi6IW5jneZWV3Mnd
#VPS1D47TnW6yYcsK/YYaF2XQmGLMbS9pPT/AKESc7qp2C2kTPxplPNM4it3T9bNK
#zYMiHoDo0ZtPAKjYhw0m4q21lVucySsS9IbzHWQ3zh6FFCd8bgk+X/rAwnOBjMUk
#HFeF6WZFwT17ZTttuc9cSiatyovYfezO2I4ZK/YPx9C8TOOqGQKwzm7/Nrw8ZgY/
#kp3LF1Qv997yyZw86jCEr7AN4SNPZO+1pwEjULMcC1XCQsRHjULOCBqK8WHMOuv9
#egHq5liwEDxbgeQd5srmk+oRKI7mntNTolxLtmH1EKpQNqanVNm4BbCGQol9lH0l
#sp4NyBYyIGrB6QOGlBxgby7Ozk9E4wxeVbS+pTUmxcZqcBWhI13Up5UiMug//q8n
#/XIhuur80Ec8RbJMBd29nvboc4Z14/mwDzYBg+XWrO3MxtxKKX6wc+oQZnqmWlkA
#eMPZUwKDKix2vsOOOYhn9C9xAVmPezQpzjRJy9bpF7/zMYpVMz6FmOTmTzK6T52V
#cX1q0ljcCg8cz1b7Ph6MW/tGG/h3x74DUUTJcmKx+sbXED5dsvGRI1/aMhrIUOST
#f9p3UMpahrw3YgYsCx6bmfBLQtQ1uM1bx8TSpESC5z5vN/KUH26iCJwCGZ1EBbkW
#Xf+uA5XO1u0MJM8eTln6Z2+ED23vIZZTY15Oo7OioP3d905yG2adY2nZVPtMxMT+
#eTsGNCTZnvxHNnhW6RLZOUWwuRHYgOHUzGu5YpW/dewD7nuMgJoLv11W4ltl9rLu
#tIW1ZMJ5thtJpahKC64K1+xWubQx3RUYYde1BWiKSYYRi99xDTE2jUYMmo5m8Nlh
#UHXxFfaeo8UPrW0e6zUkDU1etQAUDHyUAqTB9UmfD9ZFYQ++5/m6CvmKpkmIFMxc
#Ok0dc3Dv3A96GV/xzVe/A3CBitNv+ICii94YpH8vk7bIzMACNFECvIEMat9leraD
#Dfg4h4U/LuizC6N3GjgzIcZLZOW7PxRQvoKdLhre7I1V5AaRy9RmAGKqV0mEpxxs
#tKNIkauB27qSJNjkz0S6arTMVTiVVTFh9a3Epw7vgcYA9G5958dqhFVhOJfy5HRR
#wZ8NTrdRC75jE7KqN61xhJKA7BOXNFjImeKP+KYqSap5aHGAmMiLqHax/N6q41df
#U0XVYxpc+nNV4ixZJebrfOx0MsIKtdmKIBQWqCF9jBf/3AJtgVwwdl2OrcKCkUTJ
#buu3CsozkVU8+Nq1X/fbv+sdcDJktr3Lbbb22Tae8VYrrkE3bCqW7eIT/1z/0Hwd
#vKoL5bbLqlYvjfxOnAt9WGl8q9H3/2cxKuYg7s6MsoYLwuUHv92aMljhm2gXNKTo
#691rAphObTv0AOmNeEzY2Kum/7fS3vdu8Y2UrGV5D3LkFQiz0vRWWHa+pslZUFQy
#QtvvJ8rOs5EmX4L5SJM2okLmRb43nfMT62/LzbDi50lwtvmOqLm//K3mwIGlQUxD
#kuqBMG6nl27kt7Tgif/6rDVGVhw9jqm6pgkXudb614ZU/gwJahic+8kqNhLQP9/G
#BomngCDTe56K3wAt/Rz0cH0VbimkWrOoNC+hSLfEtuPwFCaYo2zsNu8Cojg/gc1F
#BmNgFOZBhngA8pmOEXkuXJzWZbCMXbkLzc+uZp0vKvOi7Gz5LNyTvZbVjb5yvv87
#S/3h3J4vuixmJ1cSon1UqvDEkibCtjG9adwpoIycFSPFIx9cUZPyHff1iG/Bwdez
#ILg7597uWcnwnJ1ynPhR13EUjJBExcFrcTrKtqwcPjniNzYoegG43RjJCOPNn7fX
#KZJTNNr0ZJPCFZ0+XnsKhB7aYjA+JdegBskHq0PP7hwBDY4RfcqQwKXbwltGraoO
#3VDMIQA8y16kj43nhpdAUaz/l1Is3fAXNNpFVmhXWEzgg61yl7/ZBUmZ+rPr7elB
#d5677XKXSlsTnBNmwY8Rx8yo0eKpPWn7ELqv1ZYWAs3hDuO1JkEpd/mtMI2ABKJa
#if6zZ9lEFICFIOV4PvgvdnDM6EfekxQocpomaONrt/5YxVhNTcY8flj4Q+PbrzQk
#rV0yUZHSxAmsOTiRKN+rBzPLCi8Pt3CubQthIkPMdS2tZ+gQtw4OvjfUozh0ANk7
#Ab/Qgu+9lyZQqAH6QqMM+/q4XZKXDbhdMyVV9f3DgiwmoQwsbCLkH0LZ+exgxxGP
#xyae+uzIN3X16vNrHhCUXfipd8m/C1Pee9jXv0SiStbIi6rzJ5Yly7CJtygJ1fq2
#H8FYL3LEyfYbd0r2krunPrSVyHhKgbYV5NKaPONe0q8drHH62d9yTPB/oANPikuh
#aky5ggpT8cDP2iCz/+spZ3FPBeTJKY9lC76oXWADy2+fW6hsSm4nR0q2M+glrtgj
#DgpEaj5TPk1hsEOVKFzY9DywwfuvvdFnNn8veHsXW4nvMseiSVbi9mf0cxQj+7FR
#W2nEJZqg9TpCfRHxqskX5QvX7FzMqF8uQ7WcNYFQY5JQipawu86WQlj5xeEoE0ej
#DjS5rORwEnvEuTu5rwOaW4eMKqaQjp47d7KpRBxsugIx2ijgBLP+ZVjkcGuJY5pQ
#yVGR76/2ldm+c8TXuYRam2XXm8lwcr2ZZCULfD6amZT2bgh6LXqL9/vhoDvkBZfS
#icbVzgu8nMo0UQh+neEagH5tGAkykdRCy+bhJwWk/QzZL7TWVDH+PhkAunWRGCIH
#3joI97XzcQD91tyCJTZYv5mYLGj0CvnsLvioOW0iKaUCK5GuNNSIOvegn1GMEYTF
#rei7lHv9Y8tmuWbY42wYNxPiD3+aCWQF768VEk+oKQjWpT/GRRw76ZiLUiQHxATS
#Rpq5Fmh3XDViC89wmb1rGugbNoXCXVwvNjs5SAlFxNhh3Z0VmKRkyXLHHHrAeVus
#OgRjSpU3WqfKeJzAuNX56ZmtaIGIjGMg7nMO6tWpEqogNEthdI6XqcTT3f8IO1Np
#eoaitN74ARcgQ06ntwUQGiRme6W31+ry+0mjprDT/DE+TyhnhLGzxRokLEVokbAA
#AAAAAAAAAAAAAAAMFh0pLzI4Pw==
#-----END ML-DSA-87 SIGNATURE-----
#-----BEGIN SIGNATURE-----
#MIGGAkFtlNfemXRw1MyO1XWikU8DJkMwn09u4Jkv2TEvBoowPuAZbiiM09nhNxsr
#4lOSfQAce1NIm71OlHceXgvc6nUfCwJBAytvTsCl8bYCwjroXmkCNz2qPDBRPsJJ
#CpIVPEP5Qxxr9aPFmXZibt70ZuG1YOwbI4YWSppNe+a1dD5HKxJGcQo=
#-----END SIGNATURE-----
