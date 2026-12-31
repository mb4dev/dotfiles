if command -q eza
    alias ls="eza -l --color=always --group-directories-first --icons=always"
    alias ll="eza -al --color=always --group-directories-first --icons=always"
    alias lt="eza -aT --color=always --group-directories-first --icons=always"
end

if command -q bat
    alias cat="bat"
    alias batp="bat --paging=always"
    alias batn="bat --style=numbers"
end

if command -q lazygit
    alias lgit="lazygit"
end
