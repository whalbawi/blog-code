#!/usr/bin/env bash
set -eux

WRK_DIR=${WRK_DIR:-scratch}
SRC_DIR=${WRK_DIR}/llvm-project
BLD_DIR=${WRK_DIR}/libcxx-msan
INSTALL_DIR=/usr/libcxx-msan

if [ ! -d ${SRC_DIR} ]; then
    git clone --depth 1 https://github.com/llvm/llvm-project.git ${SRC_DIR} -b llvmorg-18.1.3
fi

cmake \
    -S ${SRC_DIR}/runtimes \
    -B ${BLD_DIR} \
    -DCMAKE_C_COMPILER=clang \
    -DCMAKE_CXX_COMPILER=clang++ \
    -DCMAKE_BUILD_TYPE=Debug \
    -DCMAKE_INSTALL_PREFIX=${INSTALL_DIR} \
    -DLLVM_ENABLE_RUNTIMES="libcxx;libcxxabi" \
    -DLLVM_USE_SANITIZER=MemoryWithOrigins \
    -DLIBCXXABI_USE_LLVM_UNWINDER=OFF \
    -DLIBCXX_INCLUDE_TESTS=OFF \
    -DLIBCXX_INCLUDE_BENCHMARKS=OFF

cmake --build ${BLD_DIR} -j $(nproc) --target cxx cxxabi
sudo cmake --build ${BLD_DIR} -j $(nproc) --target install-cxx install-cxxabi

