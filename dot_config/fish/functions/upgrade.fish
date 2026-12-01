function upgrade --description "Build, applica l'immagine e riavvia"
    echo "==> Build dell'immagine"
    sudo just --justfile ~/mbos/Justfile --working-directory ~/mbos build
    or return 1

    echo "==> Pulizia dopo la build"
    sudo podman system prune -f --external

    echo "==> Applico l'aggiornamento"
    sudo bootc upgrade
    or return 1

    echo "==> Pulizia del sistema"
    podman image prune -f
    sudo podman image prune -f

    echo "==> Riavvio tra 10 secondi (Ctrl+C per annullare)"
    sleep 10
    systemctl reboot
end
