if (($+commands[bat])); then
    # Derived from: https://github.com/sharkdp/bat#highlighting---help-messages
    help() {
        # Quotes around `--help` are to suppress zshellcheck hint
        "$@" "--help" 2>&1 | bat --plain --language=help
    }
fi
