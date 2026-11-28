#!/bin/bash

set -e

DIR=app/src/main/assets/sing-box
rm -rf $DIR
mkdir -p $DIR
cd $DIR

# 固定规则数据版本：可复现构建，避免 GitHub API 限流导致构建失败。
# 需要更新时改这里的默认值，或用 GEOIP_VERSION / GEOSITE_VERSION 覆盖。
VERSION_GEOIP="${GEOIP_VERSION:-20261112}"
VERSION_GEOSITE="${GEOSITE_VERSION:-20261127060932}"

download() {
  local url="$1" file="$2" i
  for i in 1 2 3; do
    if curl -fLSs -o "$file" "$url"; then
      return 0
    fi
    sleep 3
  done
  return 1
}

####
echo VERSION_GEOIP=$VERSION_GEOIP
echo -n $VERSION_GEOIP > geoip.version.txt
download "https://github.com/SagerNet/sing-geoip/releases/download/$VERSION_GEOIP/geoip.db" geoip.db
xz -9 geoip.db

####
echo VERSION_GEOSITE=$VERSION_GEOSITE
echo -n $VERSION_GEOSITE > geosite.version.txt
download "https://github.com/SagerNet/sing-geosite/releases/download/$VERSION_GEOSITE/geosite.db" geosite.db
xz -9 geosite.db
