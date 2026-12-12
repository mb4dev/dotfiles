function upgrade --description "Aggiorna da GHCR oppure compila in locale con --build"
    set -l do_build 0 
    if contains -- --build $argv
        set do_build 1
    end

    if test $do_build -eq 1
        echo "==> Build dell'immagine"
        sudo just --justfile ~/mbos/Justfile --working-directory ~/mbos build
        or return 1

        echo "==> Pulizia dopo la build"
        sudo podman system prune -f --external
    else
        echo "==> Aggiornamento da Github Container Registry"
    end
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
