#!/usr/bin/env bash


tar -cvf ~/rpi-linux.tar --exclude=.git ./
pigz -f ~/rpi-linux.tar
