#!/usr/bin/env bash

SYSTEM_TARGET=rpi5 # rpi4

if [ "${SYSTEM_TARGET}" == "rpi5" ]; then
	export KERNEL=kernel_2712
elif [ "${SYSTEM_TARGET}" == "rpi4" ]; then
	export KERNEL=kernel8
else
	echo "unsupported system target specified: '${SYSTEM_TARGET}'"
	exit 1
fi

# verify target and privileges
if [ "${UID}" != "0" ]; then
	echo "non-root user attempted kernel installation"
	exit 1
elif [ "$(uname -m)" != "aarch64" ]; then
	echo "cannot install aarch64 kernel on $(uname -m) host"
	exit 1
fi

# do the install
make -j modules_install
cp -v /boot/firmware/$KERNEL.img /boot/firmware/$KERNEL-backup.img
cp -v arch/arm64/boot/Image.gz /boot/firmware/$KERNEL.img
cp -v arch/arm64/boot/dts/broadcom/*.dtb /boot/firmware/
cp -v arch/arm64/boot/dts/overlays/*.dtb* /boot/firmware/overlays/
cp -v arch/arm64/boot/dts/overlays/README /boot/firmware/overlays/
