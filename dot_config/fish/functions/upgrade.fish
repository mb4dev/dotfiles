function upgrade --description "Aggiorna e gestisce NixOS"
    argparse -x t,b,r -x r,u -x t,R h/help u/update t/test b/boot r/rollback c/clean R/reboot -- $argv
    or return 1

    set -l flake path:$HOME/mbos_nix
    if set -q _flag_help
        echo "Uso: upgrade [opzioni]"
        echo
        echo "  (nessuna)       applica la configurazione"
        echo "  -u, --update    aggiorna prima le versioni (flake update)"
        echo "  -t, --test      prova le modifiche, al riavvio spariscono"
        echo "  -b, --boot      applica al prossimo riavvio"
        echo "  -r, --rollback  torna alla versione precedente"
        echo "  -c, --clean     cancella le versioni più vecchie di 7 giorni"
        echo "  -R, --reboot    riavvia alla fine"
        echo "  -h, --help      mostra questo aiuto"
        return 0
    end

    if set -q _flag_rollback
        echo "==> Torno alla versione precedente"
        sudo nixos-rebuild switch --rollback
        or return 1
    else
        if set -q _flag_update
            echo "==> Aggiorno le versioni"
            nix flake update --flake $flake
            or return 1
        end

        set -l azione switch
        set -q _flag_test; and set azione test
        set -q _flag_boot; and set azione boot

        echo "==> nixos-rebuild $azione"
        sudo nixos-rebuild $azione --flake $flake
        or return 1
    end

    if set -q _flag_clean
        echo "==> Pulizia"
        sudo nix-collect-garbage --delete-older-than 7d
    end

    if set -q _flag_reboot
        echo "==> Riavvio tra 10 secondi (Ctrl+C per annullare)"
        sleep 10
        and systemctl reboot
    end
end
