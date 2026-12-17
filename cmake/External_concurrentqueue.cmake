# Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
# SPDX-License-Identifier: Apache-2.0

# Use the bundled concurrentqueue.h or download it, and install it to the moodycamel include path:
# ${GameLiftServerSdk_INSTALL_PREFIX}/include/moodycamel/concurrentqueue.h
set(CONCURRENTQUEUE_BUNDLED_DIR "${GameLiftServerSdk_SOURCE_DIR}/thirdparty/concurrentqueue")
if(EXISTS "${CONCURRENTQUEUE_BUNDLED_DIR}/concurrentqueue.h")
    message(STATUS "Using the bundled concurrentqueue in ${CONCURRENTQUEUE_BUNDLED_DIR}")
    set(CONCURRENTQUEUE_SOURCE_ARGS SOURCE_DIR "${CONCURRENTQUEUE_BUNDLED_DIR}")
    set(CONCURRENTQUEUE_HEADER "${CONCURRENTQUEUE_BUNDLED_DIR}/concurrentqueue.h")
else()
    set(CONCURRENTQUEUE_SOURCE_ARGS
        URL https://raw.githubusercontent.com/cameron314/concurrentqueue/v1.0.4/concurrentqueue.h
        DOWNLOAD_NO_EXTRACT 1)
    set(CONCURRENTQUEUE_HEADER "${CMAKE_CURRENT_BINARY_DIR}/concurrentqueue/src/concurrentqueue.h")
endif()

EXTERNALPROJECT_ADD(concurrentqueue
    PREFIX "concurrentqueue"
    ${CONCURRENTQUEUE_SOURCE_ARGS}
    UPDATE_COMMAND ""
    BUILD_COMMAND ""
    CONFIGURE_COMMAND ""
    INSTALL_COMMAND ""
    PATCH_COMMAND ${CMAKE_COMMAND} -E make_directory ${GameLiftServerSdk_INSTALL_PREFIX}/include/
        COMMAND ${CMAKE_COMMAND} -E copy
        ${CONCURRENTQUEUE_HEADER}
        ${GameLiftServerSdk_INSTALL_PREFIX}/include/concurrentqueue.h
    CMAKE_CACHE_ARGS
    ${GameLiftServerSdk_DEFAULT_ARGS}
)