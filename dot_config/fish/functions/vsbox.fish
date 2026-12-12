function vsbox --description "Apre VS Code dentro un distrobox"
    set box $argv[1]
    set -q argv[2]; or set argv[2] .
    set dir (realpath $argv[2])

    # avvia il box se è spento
    podman start $box

    # il nome del box, scritto in esadecimale come vuole VS Code
    set hex (printf '{"containerName":"%s"}' $box | od -A n -t x1 | tr -d '\n\t ')

    code --folder-uri="vscode-remote://attached-container+$hex$dir"
end
