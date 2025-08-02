#!/usr/bin/env bash

if [ "${UID}" != "0" ]; then
	echo "non-root user attempted kernel installation"
	exit 1
fi

if [ "$(uname -m)" != "aarch64" ]; then
	echo "cannot install aarch64 kernel on $(uname -m) host"
	exit 1
fi

export KERNEL=kernel8
make -j modules_install
cp /boot/firmware/$KERNEL.img /boot/firmware/$KERNEL-backup.img
cp arch/arm64/boot/Image.gz /boot/firmware/$KERNEL.img
cp arch/arm64/boot/dts/broadcom/*.dtb /boot/firmware/
cp arch/arm64/boot/dts/overlays/*.dtb* /boot/firmware/overlays/
cp arch/arm64/boot/dts/overlays/README /boot/firmware/overlays/
