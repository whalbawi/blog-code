#!/usr/bin/env bash
set -eux

WRK_DIR=${WRK_DIR:-scratch}
INSTALL_DIR=/usr/libcxx-msan

rm -rf ${WRK_DIR}
sudo rm -rf ${INSTALL_DIR}
