# Avoid multiple calls to find_package to append duplicated properties to the targets
include_guard()########### VARIABLES #######################################################################
#############################################################################################
set(libssh_FRAMEWORKS_FOUND_DEBUG "") # Will be filled later
conan_find_apple_frameworks(libssh_FRAMEWORKS_FOUND_DEBUG "${libssh_FRAMEWORKS_DEBUG}" "${libssh_FRAMEWORK_DIRS_DEBUG}")

set(libssh_LIBRARIES_TARGETS "") # Will be filled later


######## Create an interface target to contain all the dependencies (frameworks, system and conan deps)
if(NOT TARGET libssh_DEPS_TARGET)
    add_library(libssh_DEPS_TARGET INTERFACE IMPORTED)
endif()

set_property(TARGET libssh_DEPS_TARGET
             APPEND PROPERTY INTERFACE_LINK_LIBRARIES
             $<$<CONFIG:Debug>:${libssh_FRAMEWORKS_FOUND_DEBUG}>
             $<$<CONFIG:Debug>:${libssh_SYSTEM_LIBS_DEBUG}>
             $<$<CONFIG:Debug>:openssl::openssl;ZLIB::ZLIB>)

####### Find the libraries declared in cpp_info.libs, create an IMPORTED target for each one and link the
####### libssh_DEPS_TARGET to all of them
conan_package_library_targets("${libssh_LIBS_DEBUG}"    # libraries
                              "${libssh_LIB_DIRS_DEBUG}" # package_libdir
                              "${libssh_BIN_DIRS_DEBUG}" # package_bindir
                              "${libssh_LIBRARY_TYPE_DEBUG}"
                              "${libssh_IS_HOST_WINDOWS_DEBUG}"
                              libssh_DEPS_TARGET
                              libssh_LIBRARIES_TARGETS  # out_libraries_targets
                              "_DEBUG"
                              "libssh"    # package_name
                              "${libssh_NO_SONAME_MODE_DEBUG}")  # soname

# FIXME: What is the result of this for multi-config? All configs adding themselves to path?
set(CMAKE_MODULE_PATH ${libssh_BUILD_DIRS_DEBUG} ${CMAKE_MODULE_PATH})

########## GLOBAL TARGET PROPERTIES Debug ########################################
    set_property(TARGET ssh::ssh
                 APPEND PROPERTY INTERFACE_LINK_LIBRARIES
                 $<$<CONFIG:Debug>:${libssh_OBJECTS_DEBUG}>
                 $<$<CONFIG:Debug>:${libssh_LIBRARIES_TARGETS}>
                 )

    if("${libssh_LIBS_DEBUG}" STREQUAL "")
        # If the package is not declaring any "cpp_info.libs" the package deps, system libs,
        # frameworks etc are not linked to the imported targets and we need to do it to the
        # global target
        set_property(TARGET ssh::ssh
                     APPEND PROPERTY INTERFACE_LINK_LIBRARIES
                     libssh_DEPS_TARGET)
    endif()

    set_property(TARGET ssh::ssh
                 APPEND PROPERTY INTERFACE_LINK_OPTIONS
                 $<$<CONFIG:Debug>:${libssh_LINKER_FLAGS_DEBUG}>)
    set_property(TARGET ssh::ssh
                 APPEND PROPERTY INTERFACE_INCLUDE_DIRECTORIES
                 $<$<CONFIG:Debug>:${libssh_INCLUDE_DIRS_DEBUG}>)
    # Necessary to find LINK shared libraries in Linux
    set_property(TARGET ssh::ssh
                 APPEND PROPERTY INTERFACE_LINK_DIRECTORIES
                 $<$<CONFIG:Debug>:${libssh_LIB_DIRS_DEBUG}>)
    set_property(TARGET ssh::ssh
                 APPEND PROPERTY INTERFACE_COMPILE_DEFINITIONS
                 $<$<CONFIG:Debug>:${libssh_COMPILE_DEFINITIONS_DEBUG}>)
    set_property(TARGET ssh::ssh
                 APPEND PROPERTY INTERFACE_COMPILE_OPTIONS
                 $<$<CONFIG:Debug>:${libssh_COMPILE_OPTIONS_DEBUG}>)

########## For the modules (FindXXX)
set(libssh_LIBRARIES_DEBUG ssh::ssh)
