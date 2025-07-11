# MSan Instrumentation

Instrumenting a C++ binary with LLVM's [Memory Sanitizer][llvm-msan] (MSan) is hard,
primarily due to the need for an instrumented standard C++ library. Google's
sanitizers project (now archived) contains
[instructions][google-msan-libcxx] but those seem outdated.

This project contains CMake code and runner scripts for achieving correct instrumentation.

## Prerequisites
- Linux x64 environment
- Clang compiler

## Motivating Example
The motivating example can be built by running the following script,
```sh
$ ./build-umr-motivate.sh
<cmake-output>
[100%] Built target umr
```
Now run the binary,
```sh
$ ./scratch/build-umr-motivate/umr
<many-warnings>
...
MemorySanitizer: 3 warnings reported.
```

## Full Instrumentation
Start by building MSan-instrumented `libc++` and
`libc++abi`. The script will download the LLVM source code, build the libraries and then install
them in `/usr/libcxx-msan` (root privileges required).
```sh
$ ./build-libcxx-msan.sh
<cmake-output>
[100%] Built target install-cxxabi
```
Now build the instrumented application binary,
```sh
$ ./build-umr.sh
<cmake-output>
[100%] Built target umr
```
and run it to see a single warning.
```sh
$ ./scratch/build-umr/umr
==780635==WARNING: MemorySanitizer: use-of-uninitialized-value
<msan-output>
MemorySanitizer: 1 warnings reported.
```

Read the blog post [here].

[llvm-msan]: https://clang.llvm.org/docs/MemorySanitizer.html
[google-msan-libcxx]: https://github.com/google/sanitizers/wiki/MemorySanitizerLibcxxHowTo
