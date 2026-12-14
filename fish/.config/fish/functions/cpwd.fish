function cpwd --description 'Copy the current directory to the clipboard'
    printf '%s' "$PWD" | pbcopy
end
