#!/bin/sh

# Usage: ./get_electron_versions.sh <electron-port>
# Example: ./get_electron_versions.sh "electron34"

_startdir=$PWD

. "$_startdir/kaiju.conf"
. "$_startdir/include/kaiju.sh"

if [ "$1" != "" ]; then
	ename="$1"
else
	echo "Error: not set url of electron port"
    echo "Usage: ./get_electron_versions.sh <electron-port>"
	exit 1
fi

get_rolldown_version() {
	ftp -o - "https://raw.githubusercontent.com/electron/electron/refs/tags/v$1/yarn.lock" | sed -n 's|"rolldown@npm:^\(.*\)":|\1|p'
}


cd "$tools_workdir" || die
fetch_freebsd_ports

# get version of sources
_e_ver=$(get_value ELECTRON_VER "$ename")
_c_ver=$(get_value CHROMIUM_VER "$ename")
_node_ver=$(get_value NODE_VER "$ename")
_nan_ver=$(get_value NAN_VER "$ename")
_sq_ver=$(get_value SQUIRREL_MAC_VER "$ename")
_ro_ver=$(get_value REACTIVEOBJC_VER "$ename")
_m_ver=$(get_value MANTLE_VER "$ename")
_eng_ver=$(get_value ENGFLOW_RECLIENT_CONFIGS_VER "$ename")
_rollup_ver=$(get_value ROLLUP_VER "$ename")
_sparkle_ver=$(get_value SPARKLE_VER "$ename")
_ts_ver=$(get_value TYPESCRIPT_VER "$ename")
_rd_ver=$(get_rolldown_version "$_e_ver")

_versions="$_e_ver:$_c_ver:$_node_ver:$_nan_ver:$_sq_ver:$_ro_ver:$_m_ver:$_eng_ver:$_rollup_ver:$_sparkle_ver:$_ts_ver:$_rd_ver"

grep -q "$_versions" "$_startdir/electron.versions" \
    || echo "$_versions" >> "$_startdir/electron.versions"

exit 0
