cmake_minimum_required(VERSION 3.20)
project(usdex_consumer LANGUAGES CXX)
enable_testing()
# Passed by the recipe, so that version updates need no change here.
if(NOT USDEX_EXPECTED_VERSION)
    message(FATAL_ERROR "USDEX_EXPECTED_VERSION is required")
endif()
# Exercise package discovery from sibling scopes, and both native/Python hosts.
add_subdirectory(native)
add_subdirectory(plugin)
