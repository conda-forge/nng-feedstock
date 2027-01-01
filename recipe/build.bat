@echo on
@setlocal EnabledDelayedExpansion

:: Configure
cmake -G Ninja -B build -S . ^
    -DBUILD_SHARED_LIBS=ON ^
    -DNNG_ENABLE_TLS=ON ^
    -DCMAKE_BUILD_TYPE=Release ^
    -DCMAKE_PREFIX_PATH=%LIBRARY_PREFIX% ^
    -DCMAKE_INSTALL_PREFIX=%LIBRARY_PREFIX% ^
    -DCMAKE_VERBOSE_MAKEFILE=ON
if errorlevel 1 exit 1

:: Build and install
cmake --build build
if errorlevel 1 exit 1
cmake --build install
if errorlevel 1 exit 1
