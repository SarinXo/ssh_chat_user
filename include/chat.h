#pragma once
#include "server_config.h"

class chat {
    server_config config;

public:
    chat(const server_config &cfg);
    void join_to_chat();
};