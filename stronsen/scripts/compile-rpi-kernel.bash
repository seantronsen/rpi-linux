#!/usr/bin/env bash

CONFIG_NAME=bcm2711_defconfig # rpi4
# CONFIG_NAME=bcm2712_defconfig# rpi5

if [ -z "${KERNEL}" ]; then
	echo "required environment variable undefined: 'KERNEL'"
	exit 1
fi

if [ -z "${ARCH}" ]; then
	echo "required environment variable undefined: 'ARCH'"
	exit 1
fi

if [ -z "${CROSS_COMPILE}" ]; then
	echo "required environment variable undefined: 'ARCH'"
	exit 1
fi

set -ex

make -j mrproper
make -j "${CONFIG_NAME}"
