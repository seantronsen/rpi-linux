#!/usr/bin/env bash

SYSTEM_TARGET=rpi5 # rpi4
MY_LOCALVERSION="stronsen-99"

set -ex
if [ "${SYSTEM_TARGET}" == "rpi5" ]; then
	KERNEL=kernel_2712
	CONFIG_NAME=bcm2712_defconfig

elif [ "${SYSTEM_TARGET}" == "rpi4" ]; then
	KERNEL=kernel8
	CONFIG_NAME=bcm2711_defconfig
else
	echo "unsupported system target specified: '${SYSTEM_TARGET}'"
	exit 1
fi

COMMON="ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- KERNEL=${KERNEL}"

# make -j mrproper # unnecessary for standard recompilation
make -j ${COMMON} "${CONFIG_NAME}"
# ./scripts/config --set-val CONFIG_LOCALVERSION "${MY_LOCALVERSION}"
make -j ${COMMON} Image Image.gz modules dtbs
