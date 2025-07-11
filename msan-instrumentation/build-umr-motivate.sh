#!/usr/bin/env bash
set -eux

WRK_DIR=${WRK_DIR:-scratch}
BLD_DIR=${WRK_DIR}/build-umr-motivate

cmake \
    -B ${BLD_DIR} \
    -DCMAKE_CXX_COMPILER=clang++ \
    -DCMAKE_BUILD_TYPE=Debug \
    -DCMAKE_CXX_FLAGS="-fsanitize=memory \
                       -fsanitize-memory-track-origins \
                       -fsanitize-recover=memory \
                       -fno-omit-frame-pointer" \
    -DCMAKE_EXE_LINKER_FLAGS="-fsanitize=memory"

cmake --build ${BLD_DIR} -j $(nproc)

