function pcodex
    env -u OPENAI_API_KEY -u OPENAI_BASE_URL CODEX_HOME="$HOME/.codex-personal" /opt/homebrew/bin/codex $argv
end
