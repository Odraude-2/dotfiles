#!/usr/bin/env zsh

update_system() {
    terminal_emulator="alacritty"
    update_command="
    echo 'Actualizando mirrors con Reflector...';
    sudo reflector --protocol https --age 12 --completion-percent 97 --latest 100 --score 7 --sort rate --verbose --save /etc/pacman.d/mirrorlist;
    
    echo 'Actualizando repositorios de Pacman...';
    sudo pacman -Syu;
    
    echo 'Actualizando repositorios de AUR con Yay...';
    yay -Syu;
    
    echo 'Actualización completada. Presiona Enter para cerrar.';
    read"

    $terminal_emulator -e zsh -c "$update_command"
}

update_menu() {
    choice=$(rofi -dmenu -p "Actualizar sistema" -lines 3 -width 20 <<< "Mirrors y Pacman
Solo Pacman
Solo AUR")

    case "$choice" in
        "Mirrors y Pacman")
            update_system
            ;;
        "Solo Pacman")
            alacritty -e zsh -c "sudo pacman -Syu && echo 'Actualización completada. Presiona Enter para cerrar.' && read"
            ;;
        "Solo AUR")
            alacritty -e zsh -c "yay -Syu && echo 'Actualización completada. Presiona Enter para cerrar.' && read"
            ;;
        *)
            exit 1
            ;;
    esac
}

case "$1" in
    --update)
        update_system
        ;;
    --menu)
        update_menu
        ;;
    *)
        echo "Uso: $0 [--update|--menu]"
        exit 1
        ;;
esac