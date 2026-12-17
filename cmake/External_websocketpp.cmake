# Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
# SPDX-License-Identifier: Apache-2.0

# Use the bundled asio and websocketpp or download them.
set(ASIO_BUNDLED_DIR "${GameLiftServerSdk_SOURCE_DIR}/thirdparty/asio")
if(EXISTS "${ASIO_BUNDLED_DIR}/include/asio.hpp")
    message(STATUS "Using the bundled asio in ${ASIO_BUNDLED_DIR}")
    set(ASIO_SOURCE_ARGS SOURCE_DIR "${ASIO_BUNDLED_DIR}")
    set(ASIO_INCLUDE_DIR "${ASIO_BUNDLED_DIR}/include")
else()
    set(ASIO_SOURCE_ARGS GIT_REPOSITORY https://github.com/chriskohlhoff/asio.git GIT_TAG asio-1-20-0)
    set(ASIO_INCLUDE_DIR "${CMAKE_CURRENT_BINARY_DIR}/asio/src/asio/asio/include")
endif()

set(WEBSOCKETPP_BUNDLED_DIR "${GameLiftServerSdk_SOURCE_DIR}/thirdparty/websocketpp")
if(EXISTS "${WEBSOCKETPP_BUNDLED_DIR}/websocketpp/version.hpp")
    message(STATUS "Using the bundled websocketpp in ${WEBSOCKETPP_BUNDLED_DIR}")
    set(WEBSOCKETPP_SOURCE_ARGS SOURCE_DIR "${WEBSOCKETPP_BUNDLED_DIR}")
else()
    set(WEBSOCKETPP_SOURCE_ARGS GIT_REPOSITORY https://github.com/zaphoyd/websocketpp.git GIT_TAG 0.8.2)
endif()

# Add asio project (required by websocketpp). Note: This is a header-only library so no build is required.
EXTERNALPROJECT_ADD(asio
    ${ASIO_SOURCE_ARGS}
    PREFIX "asio"
    UPDATE_COMMAND ""
    CONFIGURE_COMMAND ""
    BUILD_COMMAND ""
    INSTALL_COMMAND ""
    # custom patch command to install the include files into the install path
    PATCH_COMMAND ${CMAKE_COMMAND} -E copy_directory
        ${ASIO_INCLUDE_DIR}
        ${GameLiftServerSdk_INSTALL_PREFIX}/include/asio
    CMAKE_CACHE_ARGS
        ${GameLiftServerSdk_DEFAULT_ARGS}
)

# Add websocketpp project. Note: This is a header-only library so no build is required.
EXTERNALPROJECT_ADD(websocketpp
    ${WEBSOCKETPP_SOURCE_ARGS}
    PREFIX "websocketpp"
    UPDATE_COMMAND ""
    BUILD_COMMAND ""
    CMAKE_CACHE_ARGS
        ${GameLiftServerSdk_DEFAULT_ARGS}
    DEPENDS "asio"
)
