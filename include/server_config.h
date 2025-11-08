#pragma once
#include <string>

struct server_config {

    private:

    std::string hostname = "127.0.0.1";
    std::string username = "sarinxo";
    std::string password = "1175a";
    int port = 2222;

    public:

    std::string get_host() { return hostname; }
    void set_host(std::string host) { this->hostname = host; }

    std::string get_user() { return username; }
    void set_user(std::string user) { this->username = user; }

    int get_port() { return port; }
    void set_port(int port) { this->port = port; }

    std::string get_password() { return password; }
    void set_password(const std::string &password) { this->password = password; }

};
