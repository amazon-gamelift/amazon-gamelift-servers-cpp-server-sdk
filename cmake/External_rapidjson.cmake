# Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
# SPDX-License-Identifier: Apache-2.0

# Use the bundled rapidjson or download it, and install the header files to the default
# include path: ${GameLiftServerSdk_INSTALL_PREFIX}/include
set(RAPIDJSON_BUNDLED_DIR "${GameLiftServerSdk_SOURCE_DIR}/thirdparty/rapidjson")
if(EXISTS "${RAPIDJSON_BUNDLED_DIR}/include/rapidjson/rapidjson.h")
    message(STATUS "Using the bundled rapidjson in ${RAPIDJSON_BUNDLED_DIR}")
    set(RAPIDJSON_SOURCE_ARGS SOURCE_DIR "${RAPIDJSON_BUNDLED_DIR}")
else()
    set(RAPIDJSON_SOURCE_ARGS GIT_REPOSITORY "https://github.com/Tencent/rapidjson.git" GIT_TAG v1.1.0)
endif()

ExternalProject_Add( rapidjson
    PREFIX "rapidjson"
    ${RAPIDJSON_SOURCE_ARGS}
    UPDATE_COMMAND ""
    BUILD_COMMAND ""
    CMAKE_ARGS
        -DRAPIDJSON_BUILD_TESTS=OFF
        -DRAPIDJSON_BUILD_DOC=OFF
        -DRAPIDJSON_BUILD_EXAMPLES=OFF
        -DDOC_INSTALL_DIR=${CMAKE_CURRENT_BINARY_DIR}/rapidjson/doc
        -DLIB_INSTALL_DIR=${CMAKE_CURRENT_BINARY_DIR}/rapidjson/lib
    CMAKE_CACHE_ARGS
        ${GameLiftServerSdk_DEFAULT_ARGS}
)