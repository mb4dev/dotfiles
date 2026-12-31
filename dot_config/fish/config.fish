if status is-interactive
    set fish_greeting

    if command -q fastfetch
        fastfetch
    end

    if command -q starship
        starship init fish | source
    end
end
