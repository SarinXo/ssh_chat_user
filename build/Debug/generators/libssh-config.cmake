########## MACROS ###########################################################################
#############################################################################################

# Requires CMake > 3.15
if(${CMAKE_VERSION} VERSION_LESS "3.15")
    message(FATAL_ERROR "The 'CMakeDeps' generator only works with CMake >= 3.15")
endif()

if(libssh_FIND_QUIETLY)
    set(libssh_MESSAGE_MODE VERBOSE)
else()
    set(libssh_MESSAGE_MODE STATUS)
endif()

include(${CMAKE_CURRENT_LIST_DIR}/cmakedeps_macros.cmake)
include(${CMAKE_CURRENT_LIST_DIR}/libsshTargets.cmake)
include(CMakeFindDependencyMacro)

check_build_type_defined()

foreach(_DEPENDENCY ${libssh_FIND_DEPENDENCY_NAMES} )
    # Check that we have not already called a find_package with the transitive dependency
    if(NOT ${_DEPENDENCY}_FOUND)
        find_dependency(${_DEPENDENCY} REQUIRED ${${_DEPENDENCY}_FIND_MODE})
    endif()
endforeach()

set(libssh_VERSION_STRING "0.11.2")
set(libssh_INCLUDE_DIRS ${libssh_INCLUDE_DIRS_DEBUG} )
set(libssh_INCLUDE_DIR ${libssh_INCLUDE_DIRS_DEBUG} )
set(libssh_LIBRARIES ${libssh_LIBRARIES_DEBUG} )
set(libssh_DEFINITIONS ${libssh_DEFINITIONS_DEBUG} )


# Definition of extra CMake variables from cmake_extra_variables


# Only the last installed configuration BUILD_MODULES are included to avoid the collision
foreach(_BUILD_MODULE ${libssh_BUILD_MODULES_PATHS_DEBUG} )
    message(${libssh_MESSAGE_MODE} "Conan: Including build module from '${_BUILD_MODULE}'")
    include(${_BUILD_MODULE})
endforeach()


