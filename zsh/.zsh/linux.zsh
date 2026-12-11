# Linux specific shell settings
#
# default browser for urlscan
export BROWSER=/usr/bin/firefox

# fpath for completions
FPATH=/usr/share/zsh/site-functions:$FPATH                                        

# MFA token generator. It reads the base32 secret from ~/.mfa/NAME.mfa and
# copies the generated token to the clipboard.
mfa() { oathtool --base32 --totp "$(cat ~/.mfa/$1.mfa)" | tee >(xclip -in -selection c) }

# Aliases for quick audio output switching
alias audio-samsung='pactl set-card-profile alsa_card.pci-0000_0b_00.1 output:hdmi-stereo'
alias audio-m32up='pactl set-card-profile alsa_card.pci-0000_0b_00.1 output:hdmi-stereo-extra1'

# systemd user ssh-agent (ssh-agent.socket)
[[ -S "$XDG_RUNTIME_DIR/ssh-agent.socket" ]] && export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"

# opencode: merge local LLM providers from llm-local into the global config
[[ -f "$HOME/code/llm-local/config/opencode_orchestrator.json" ]] && \
  export OPENCODE_CONFIG="$HOME/code/llm-local/config/opencode_orchestrator.json"
# keep Claude Code skills (~/.claude/skills) out of opencode
export OPENCODE_DISABLE_CLAUDE_CODE_SKILLS=1
