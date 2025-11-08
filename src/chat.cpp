#include "chat.h"
#include <libssh/libssh.h>
#include <iostream>
#include <thread>
#include <string>
#include "server_config.h"

chat::chat(const server_config &cfg) : config(cfg) {}

void read_from_server(ssh_channel channel) {
    char buffer[256];
    int nbytes;
    while ((nbytes = ssh_channel_read(channel, buffer, sizeof(buffer), 0)) > 0) {
        std::cout.write(buffer, nbytes);
        std::cout << std::endl;
    }
}

void chat::join_to_chat() {
    std::cout << "-> Trying to connect to server...\n";

    ssh_session session = ssh_new();
    if (!session) {
        std::cerr << "-> Failed to create SSH session\n";
        return;
    }
    int port = config.get_port();
    ssh_options_set(session, SSH_OPTIONS_HOST, config.get_host().c_str());
    ssh_options_set(session, SSH_OPTIONS_USER, config.get_user().c_str());
    ssh_options_set(session, SSH_OPTIONS_PORT, &port);

    if (ssh_connect(session) != SSH_OK) {
        std::cerr << "-> Error connecting to server: " << ssh_get_error(session) << "\n";
        ssh_free(session);
        return;
    }

    if (ssh_userauth_password(session, nullptr, config.get_password().c_str()) != SSH_AUTH_SUCCESS) {
        std::cerr << "-> Authentication failed: " << ssh_get_error(session) << "\n";
        ssh_disconnect(session);
        ssh_free(session);
        return;
    }

    std::cout << "-> Opening channel...\n";
    ssh_channel channel = ssh_channel_new(session);
    if (!channel) {
        std::cerr << "-> Failed to create channel\n";
        ssh_disconnect(session);
        ssh_free(session);
        return;
    }

    if (ssh_channel_open_session(channel) != SSH_OK) {
        std::cerr << "-> Failed to open session: " << ssh_get_error(session) << "\n";
        ssh_channel_free(channel);
        ssh_disconnect(session);
        ssh_free(session);
        return;
    }

    // Открываем интерактивный shell
    if (ssh_channel_request_shell(channel) != SSH_OK) {
        std::cerr << "-> Failed to request shell: " << ssh_get_error(session) << "\n";
        ssh_channel_close(channel);
        ssh_channel_free(channel);
        ssh_disconnect(session);
        ssh_free(session);
        return;
    }

    // Поток для чтения сообщений
    std::thread reader([this, channel]() { read_from_server(channel); });

    std::cout << "-> Start reading messages...\n";
    std::string message;
    while (true) {
        std::getline(std::cin, message);
        if (message == "/quit") {
            std::cout << "-> Quitting...\n";
            break;
        }
        ssh_channel_write(channel, message.c_str(), message.size());
        ssh_channel_write(channel, "\n", 1);
    }

    // Закрытие
    ssh_channel_send_eof(channel);
    ssh_channel_close(channel);
    ssh_channel_free(channel);
    ssh_disconnect(session);
    ssh_free(session);

    reader.join();
}
