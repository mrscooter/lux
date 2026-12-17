# bash completion for lux; source this file from ~/.bashrc

_lux() {
    local cur=${COMP_WORDS[COMP_CWORD]} prev=${COMP_WORDS[COMP_CWORD-1]}
    local kind=presets name
    COMPREPLY=()

    case $prev in
        -r|--rotate) kind=rotate ;;
        -R|--random) kind=random ;;
        -rh|--rgbhex|-g|--gradient|-i|--interval) return ;;
    esac

    if [[ $cur == -* ]]; then
        COMPREPLY=($(compgen -W "--help --list --rgbhex --rotate --interval --verbose --random --gradient" -- "$cur"))
        return
    fi

    # Names come from lux itself, so new presets and categories complete without editing this file.
    while IFS=$'\t' read -r name _; do
        [[ $name == "$cur"* ]] && COMPREPLY+=("$name")
    done < <(lux --completions "$kind" 2>/dev/null)
}

complete -F _lux lux
