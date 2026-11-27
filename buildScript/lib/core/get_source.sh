#!/bin/bash
set -e

source "buildScript/init/env.sh"
ENV_NB4A=1
source "buildScript/lib/core/get_source_env.sh"
pushd ..

#### sing-box: upstream fixed tag + Nbox-XD patch set

if [ ! -d "sing-box" ]; then
  git clone --depth 1 --branch "$COMMIT_SING_BOX" https://github.com/SagerNet/sing-box.git
fi
pushd sing-box
git checkout -f "$COMMIT_SING_BOX"
git clean -fd
echo ">> sing-box $COMMIT_SING_BOX + patches/sing-box-neko.patch"
git apply --whitespace=nowarn "$SRC_ROOT/patches/sing-box-neko.patch"
popd

####

if [ ! -d "libneko" ]; then
  git clone --no-checkout https://github.com/MatsuriDayo/libneko.git
fi
pushd libneko
git checkout "$COMMIT_LIBNEKO"
popd

####

popd
