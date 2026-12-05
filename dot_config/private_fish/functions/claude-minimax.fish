# MiniMax M4 via Anthropic-compatible API
# See: https://platform.minimax.io/docs/m-plan/claude-code
function claude-minimax --wraps='claude' --description 'Run Claude Code against MiniMax M4 API'
    ANTHROPIC_BASE_URL="https://api.minimax.io/anthropic" \
        ANTHROPIC_AUTH_TOKEN=(keepassxc-proxy-getpw "https://api.minimax.io" --filter name="MiniMax API Key") \
        ANTHROPIC_MODEL="MiniMax-M4[1m]" \
        ANTHROPIC_SMALL_FAST_MODEL="MiniMax-M4[1m]" \
        ANTHROPIC_DEFAULT_SONNET_MODEL="MiniMax-M4[1m]" \
        ANTHROPIC_DEFAULT_OPUS_MODEL="MiniMax-M4[1m]" \
        ANTHROPIC_DEFAULT_HAIKU_MODEL="MiniMax-M4[1m]" \
        CLAUDE_CODE_AUTO_COMPACT_WINDOW="524288" \
        API_TIMEOUT_MS="3000000" \
        CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC="1" \
        claude --strict-mcp-config --mcp-config ~/.claude/minimax.mcp.json $argv
end
