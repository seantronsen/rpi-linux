#!/usr/bin/env bash

SYSTEM_TARGET=rpi5 # rpi4
MY_LOCALVERSION="stronsen-rpi-04"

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

NCORES=$(echo "$(nproc) - 1" | bc)
COMMON="ARCH=arm64 CROSS_COMPILE=aarch64-linux-gnu- KERNEL=${KERNEL}"

# before compilation, we set use an environment variable to set the kernel
# release name. doing this allows us to retain some sanity when testing
# different kernels (meaning we can be more sure about which one we're testing,
# like prod vs. debug).
#
# we use the env var method due to the general weirdness of the raspberry pi
# kernel configuration process. unless menuconfig is called with the crosstool
# args, make "restarts" the .config file. the same issue occurs through the
# `scripts/config` provided by the linux project and more weirdly, also when
# attempting to use sed for the same purpose.
#
# for now, this is a janky hack that will exist until I can determine why the
# methods above break the .config file.
export LOCALVERSION="-${MY_LOCALVERSION}"
make -j${NCORES} ${COMMON} "${CONFIG_NAME}"
make -j${NCORES} ${COMMON} Image Image.gz modules dtbs
