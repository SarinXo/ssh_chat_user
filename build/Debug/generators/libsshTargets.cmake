# Load the debug and release variables
file(GLOB DATA_FILES "${CMAKE_CURRENT_LIST_DIR}/libssh-*-data.cmake")

foreach(f ${DATA_FILES})
    include(${f})
endforeach()

# Create the targets for all the components
foreach(_COMPONENT ${libssh_COMPONENT_NAMES} )
    if(NOT TARGET ${_COMPONENT})
        add_library(${_COMPONENT} INTERFACE IMPORTED)
        message(${libssh_MESSAGE_MODE} "Conan: Component target declared '${_COMPONENT}'")
    endif()
endforeach()

if(NOT TARGET ssh::ssh)
    add_library(ssh::ssh INTERFACE IMPORTED)
    message(${libssh_MESSAGE_MODE} "Conan: Target declared 'ssh::ssh'")
endif()
if(NOT TARGET ssh)
    add_library(ssh INTERFACE IMPORTED)
    set_property(TARGET ssh PROPERTY INTERFACE_LINK_LIBRARIES ssh::ssh)
endif()
if(NOT TARGET ssh-static)
    add_library(ssh-static INTERFACE IMPORTED)
    set_property(TARGET ssh-static PROPERTY INTERFACE_LINK_LIBRARIES ssh::ssh)
endif()
if(NOT TARGET ssh::static)
    add_library(ssh::static INTERFACE IMPORTED)
    set_property(TARGET ssh::static PROPERTY INTERFACE_LINK_LIBRARIES ssh::ssh)
endif()
# Load the debug and release library finders
file(GLOB CONFIG_FILES "${CMAKE_CURRENT_LIST_DIR}/libssh-Target-*.cmake")

foreach(f ${CONFIG_FILES})
    include(${f})
endforeach()