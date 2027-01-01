#!/usr/bin/env bash

set -o xtrace -o nounset -o pipefail -o errexit

if [[ ${target_platform} != ${build_platform} ]]; then
    export CMAKE_ARGS="${CMAKE_ARGS} -DENABLE_TESTING=OFF"
fi

cmake -B build -S . \
    ${CMAKE_ARGS} \
    -G Ninja \
    -DBUILD_SHARED_LIBS=ON \
    -DNNG_ENABLE_TLS=ON \
    -DCMAKE_POLICY_DEFAULT_CMP0125=NEW \
    -DCMAKE_INSTALL_PREFIX=$PREFIX \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_VERBOSE_MAKEFILE=ON \
    -DNNG_TOOLS=ON

cmake --build build
if [[ ${target_platform} == ${build_platofrm} ]]; then
    ctest --test-dir build --output-on-failure
fi
cmake --install build
