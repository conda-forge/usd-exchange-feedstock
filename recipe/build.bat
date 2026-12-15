@echo on
cmake -S "%SRC_DIR%" -B build -G Ninja ^
    %CMAKE_ARGS% ^
    -DCMAKE_INSTALL_PREFIX="%LIBRARY_PREFIX%" ^
    -DCMAKE_INSTALL_LIBDIR=lib ^
    -DCMAKE_BUILD_TYPE=Release ^
    -DUSDEX_BUILD_PYTHON_BINDINGS=ON ^
    -DUSDEX_BUILD_TESTS=ON ^
    -DUSDEX_USD_USE_PXR_CONFIG=ON ^
    -DUSDEX_WARNINGS_AS_ERRORS=OFF ^
    -DUSDEX_INSTALL_TESTS=OFF ^
    -DUSDEX_INSTALL_DEV_TOOLS=OFF ^
    -DUSDEX_INSTALL_SCHEMA_DEV_LAUNCHER=OFF ^
    -DUSDEX_PYTHON_VERSION="%PY_VER%" ^
    -DUSDEX_PYTHON_ROOT="%PREFIX%" ^
    -DPython3_EXECUTABLE="%PYTHON%" ^
    -DUSDEX_INSTALL_PYTHONDIR="%SP_DIR%"
if errorlevel 1 exit /b 1
cmake --build build -j%CPU_COUNT%
if errorlevel 1 exit /b 1
if not "%CONDA_BUILD_CROSS_COMPILATION%"=="1" (
    ctest --test-dir build -C Release --output-on-failure --no-tests=error
    if errorlevel 1 exit /b 1
)
cmake --install build
if errorlevel 1 exit /b 1
