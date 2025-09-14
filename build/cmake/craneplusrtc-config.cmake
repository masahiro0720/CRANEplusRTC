# CraneplusRTC CMake config file
#
# This file sets the following variables:
# CraneplusRTC_FOUND - Always TRUE.
# CraneplusRTC_INCLUDE_DIRS - Directories containing the CraneplusRTC include files.
# CraneplusRTC_IDL_DIRS - Directories containing the CraneplusRTC IDL files.
# CraneplusRTC_LIBRARIES - Libraries needed to use CraneplusRTC.
# CraneplusRTC_DEFINITIONS - Compiler flags for CraneplusRTC.
# CraneplusRTC_VERSION - The version of CraneplusRTC found.
# CraneplusRTC_VERSION_MAJOR - The major version of CraneplusRTC found.
# CraneplusRTC_VERSION_MINOR - The minor version of CraneplusRTC found.
# CraneplusRTC_VERSION_REVISION - The revision version of CraneplusRTC found.
# CraneplusRTC_VERSION_CANDIDATE - The candidate version of CraneplusRTC found.

message(STATUS "Found CraneplusRTC-")
set(CraneplusRTC_FOUND TRUE)

find_package(<dependency> REQUIRED)

#set(CraneplusRTC_INCLUDE_DIRS
#    "/usr/local/include/craneplusrtc-"
#    ${<dependency>_INCLUDE_DIRS}
#    )
#
#set(CraneplusRTC_IDL_DIRS
#    "/usr/local/include/craneplusrtc-/idl")
set(CraneplusRTC_INCLUDE_DIRS
    "/usr/local/include/"
    ${<dependency>_INCLUDE_DIRS}
    )
set(CraneplusRTC_IDL_DIRS
    "/usr/local/include//idl")


if(WIN32)
    set(CraneplusRTC_LIBRARIES
        "/usr/local//libcraneplusrtc.a"
        ${<dependency>_LIBRARIES}
        )
else(WIN32)
    set(CraneplusRTC_LIBRARIES
        "/usr/local//libcraneplusrtc.so"
        ${<dependency>_LIBRARIES}
        )
endif(WIN32)

set(CraneplusRTC_DEFINITIONS ${<dependency>_DEFINITIONS})

set(CraneplusRTC_VERSION )
set(CraneplusRTC_VERSION_MAJOR )
set(CraneplusRTC_VERSION_MINOR )
set(CraneplusRTC_VERSION_REVISION )
set(CraneplusRTC_VERSION_CANDIDATE )

