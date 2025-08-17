set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR x86_64)

set(CMAKE_C_COMPILER clang)
set(CMAKE_CXX_COMPILER clang++)

add_compile_options(-fsanitize=memory
                    -fsanitize-memory-track-origins
                    -fsanitize-recover=memory
                    -fno-omit-frame-pointer
                    -nostdinc++)

# Must hard-code since "try_compile" does not received parameters passed on the command line.
# Alternatively, use an environment variable.
set(LIBCXX_MSAN_DIR "/usr/libcxx-msan")
set(CMAKE_CXX_STANDARD_INCLUDE_DIRECTORIES ${LIBCXX_MSAN_DIR}/include/c++/v1)
set(CMAKE_CXX_STANDARD_LIBRARIES "${LIBCXX_MSAN_DIR}/lib/libc++.a ${LIBCXX_MSAN_DIR}/lib/libc++abi.a")

set(CMAKE_EXE_LINKER_FLAGS "-nostdlib++ -fsanitize=memory -L${LIBCXX_MSAN_DIR}/lib -lunwind -Wl,-rpath,${LIBCXX_MSAN_DIR}/lib")

