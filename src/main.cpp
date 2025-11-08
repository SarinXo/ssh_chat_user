#include "server_config.h"
#include "user_console_screen.h"

int main() {
    server_config cfg = server_config();
    show_main_menu(cfg);
}