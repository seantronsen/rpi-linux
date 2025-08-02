#!/usr/bin/env bash

# MY_LOCALVERSION=-stronsen-99
CONFIG_NAME=bcm2711_defconfig # rpi4
# CONFIG_NAME=bcm2712_defconfig# rpi5
COMMON="ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- KERNEL=kernel8"

set -ex

# make -j mrproper # unnecessary for standard recompilation
make -j ${COMMON} "${CONFIG_NAME}"
# ./scripts/config --set-val CONFIG_LOCALVERSION "${MY_LOCALVERSION}"
make -j ${COMMON} Image Image.gz modules dtbs
