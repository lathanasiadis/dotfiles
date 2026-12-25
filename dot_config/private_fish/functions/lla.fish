function lla --wraps eza
    eza --long \
        --all \
        --group-directories-first \
        --icons \
        --no-user \
        --no-permissions $argv
end 
