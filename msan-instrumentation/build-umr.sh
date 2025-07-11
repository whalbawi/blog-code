#!/usr/bin/env bash
set -eux

WRK_DIR=${WRK_DIR:-scratch}
BLD_DIR=${WRK_DIR}/build-umr

cmake \
    -B ${BLD_DIR} \
    -DCMAKE_CXX_COMPILER=clang++ \
    -DCMAKE_BUILD_TYPE=Debug \
    -DCMAKE_TOOLCHAIN_FILE=msan-toolchain.cmake

cmake --build ${BLD_DIR} -j $(nproc)

