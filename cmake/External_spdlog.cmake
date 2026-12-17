# Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
# SPDX-License-Identifier: Apache-2.0

# Use the bundled spdlog or download it, and build and install it to the default
# include path: ${GameLiftServerSdk_INSTALL_PREFIX}/include
set(SPDLOG_BUNDLED_DIR "${GameLiftServerSdk_SOURCE_DIR}/thirdparty/spdlog")
if(EXISTS "${SPDLOG_BUNDLED_DIR}/include/spdlog/spdlog.h")
    message(STATUS "Using the bundled spdlog in ${SPDLOG_BUNDLED_DIR}")
    set(SPDLOG_SOURCE_ARGS SOURCE_DIR "${SPDLOG_BUNDLED_DIR}")
else()
    set(SPDLOG_SOURCE_ARGS GIT_REPOSITORY "https://github.com/gabime/spdlog.git" GIT_TAG v1.14.0)
endif()

ExternalProject_Add(spdlog
    PREFIX "spdlog"
    ${SPDLOG_SOURCE_ARGS}
    UPDATE_COMMAND ""
    BUILD_COMMAND ${CMAKE_COMMAND} --build . --config $<CONFIG>
    CMAKE_ARGS
        -DSPDLOG_BUILD_EXAMPLE=OFF
        -DSPDLOG_BUILD_TESTS=OFF
    CMAKE_CACHE_ARGS
        ${GameLiftServerSdk_DEFAULT_ARGS}
)