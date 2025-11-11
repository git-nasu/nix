LAST_PWD="$PWD"

function on_dir_change(){
    if [[ "$PWD" != "$LAST_PWD" ]]; then
        if [[ "$PWD" != "$HOME" ]]; then
            ls
        fi
        LAST_PWD="$PWD"
    fi
}

PROMPT_COMMAND=on_dir_change

function mk() {
    mkdir -p "$1" && cd "$1" && pwd
}
