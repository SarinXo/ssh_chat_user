########### AGGREGATED COMPONENTS AND DEPENDENCIES FOR THE MULTI CONFIG #####################
#############################################################################################

set(libssh_COMPONENT_NAMES "")
if(DEFINED libssh_FIND_DEPENDENCY_NAMES)
  list(APPEND libssh_FIND_DEPENDENCY_NAMES OpenSSL ZLIB)
  list(REMOVE_DUPLICATES libssh_FIND_DEPENDENCY_NAMES)
else()
  set(libssh_FIND_DEPENDENCY_NAMES OpenSSL ZLIB)
endif()
set(OpenSSL_FIND_MODE "NO_MODULE")
set(ZLIB_FIND_MODE "NO_MODULE")

########### VARIABLES #######################################################################
#############################################################################################
set(libssh_PACKAGE_FOLDER_DEBUG "/home/sarinxo/.conan2/p/b/libss755ea06b12b8d/p")
set(libssh_BUILD_MODULES_PATHS_DEBUG )


set(libssh_INCLUDE_DIRS_DEBUG "${libssh_PACKAGE_FOLDER_DEBUG}/include")
set(libssh_RES_DIRS_DEBUG )
set(libssh_DEFINITIONS_DEBUG "-DLIBSSH_STATIC=ON")
set(libssh_SHARED_LINK_FLAGS_DEBUG )
set(libssh_EXE_LINK_FLAGS_DEBUG )
set(libssh_OBJECTS_DEBUG )
set(libssh_COMPILE_DEFINITIONS_DEBUG "LIBSSH_STATIC=ON")
set(libssh_COMPILE_OPTIONS_C_DEBUG )
set(libssh_COMPILE_OPTIONS_CXX_DEBUG )
set(libssh_LIB_DIRS_DEBUG "${libssh_PACKAGE_FOLDER_DEBUG}/lib")
set(libssh_BIN_DIRS_DEBUG )
set(libssh_LIBRARY_TYPE_DEBUG STATIC)
set(libssh_IS_HOST_WINDOWS_DEBUG 0)
set(libssh_LIBS_DEBUG ssh)
set(libssh_SYSTEM_LIBS_DEBUG )
set(libssh_FRAMEWORK_DIRS_DEBUG )
set(libssh_FRAMEWORKS_DEBUG )
set(libssh_BUILD_DIRS_DEBUG )
set(libssh_NO_SONAME_MODE_DEBUG FALSE)


# COMPOUND VARIABLES
set(libssh_COMPILE_OPTIONS_DEBUG
    "$<$<COMPILE_LANGUAGE:CXX>:${libssh_COMPILE_OPTIONS_CXX_DEBUG}>"
    "$<$<COMPILE_LANGUAGE:C>:${libssh_COMPILE_OPTIONS_C_DEBUG}>")
set(libssh_LINKER_FLAGS_DEBUG
    "$<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${libssh_SHARED_LINK_FLAGS_DEBUG}>"
    "$<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${libssh_SHARED_LINK_FLAGS_DEBUG}>"
    "$<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${libssh_EXE_LINK_FLAGS_DEBUG}>")


set(libssh_COMPONENTS_DEBUG )