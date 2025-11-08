#include <iostream>
#include <string>
#include "user_console_screen.h"
#include "server_config.h"
#include "chat.h"

void enter_server_settings(server_config& cfg) {
    while (true) {
        std::cout << "\n=== Настройки сервера ===\n";
        std::cout << "Текущие настройки (для изменения выберите соответствующуюю опцию):\n";
        std::cout << "1. Hostname: " << cfg.get_host() << "\n";
        std::cout << "2. Username: " << cfg.get_user() << "\n";
        std::cout << "3. Password: " << (cfg.get_password().empty() ? "<не задано>" : "********") << "\n";
        std::cout << "4. Port: " << cfg.get_port() << "\n";
        std::cout << "5. Сохранить и вернуться в главное меню\n";
        std::cout << "Выберите параметр";

        std::string choiceStr;
        std::getline(std::cin, choiceStr);

        int choice = -1;

        try {
            choice = std::stoi(choiceStr);
            if ( !(1 <= choice && choice <= 5) ) {
                std::cout << "Неверный ввод, попробуйте снова.\n";
                continue;
            }
        } catch (...) {
            std::cout << "Неверный ввод, попробуйте снова.\n";
            continue;
        }

        if (choice != 5) {
            std::string input;
            std::cout << "Введите новое значение: ";
            std::getline(std::cin, input);

            if (input.empty()) {
                std::cout << "Нет значения!\n";
                continue;
            }

            switch (choice) {
                case 1:
                    cfg.set_host(input);
                    break;
                case 2:
                    cfg.set_user(input);
                    break;
                case 3:
                    cfg.set_password(input);
                    break;
                case 4:
                    try {
                        int port = std::stoi(input);
                        cfg.set_port(port);
                    } catch (...) {
                        std::cout << "Неверный формат порта, оставлено прежнее значение.\n";
                    }
                    break;
            }
        } else {
            return;
        }
    }
}

void connect_to_server(const server_config& cfg) {
    std::cout << "\n=== Подключение к серверу ===\n";
    std::cout << "Попытка подключиться\n";
    chat user_chat(cfg);
    user_chat.join_to_chat();


    std::cout << "Отключение\n\n";
}

void show_main_menu(server_config& settings) {
    while (true) {
        std::cout << "=== Главное меню ===\n";
        std::cout << "1. Ввести настройки сервера\n";
        std::cout << "2. Подключиться к серверу\n";
        std::cout << "3. Выйти\n";
        std::cout << "Выберите опцию: ";

        std::string choice;
        std::getline(std::cin, choice);

        if (choice == "1") {
            enter_server_settings(settings);
        } else if (choice == "2") {
            connect_to_server(settings);
        } else if (choice == "3") {
            std::cout << "Выход...\n";
            break;
        } else {
            std::cout << "Неверный выбор, попробуйте снова.\n";
        }
    }
}
