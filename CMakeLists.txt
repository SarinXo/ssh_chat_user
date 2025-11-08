cmake_minimum_required(VERSION 3.28.3)
project(ssh_chat_user LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_BUILD_TYPE Debug)

include("build/${CMAKE_BUILD_TYPE}/generators/conan_toolchain.cmake")
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

find_package(libssh REQUIRED)

include_directories(include)

add_executable(ssh_chat_user
        src/main.cpp
        src/chat.cpp
        src/user_console_screen.cpp
)

target_link_libraries(ssh_chat_user ssh::ssh)
