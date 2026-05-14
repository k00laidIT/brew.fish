source (dirname (status --current-filename))/../conf.d/brew.fish

# The hint function must be defined after sourcing
@test "alias hint function is defined" -n (functions --query _brew_alias_hint; and echo ok)

# Hint fires for an exact match
@test "hint fires for exact command brew install" -n (set -l out (_brew_alias_hint "brew install"); string match -q "*bi*" $out; and echo ok)

# Hint fires and includes the remainder args
@test "hint fires for brew install with args and includes remainder" -n (set -l out (_brew_alias_hint "brew install ripgrep"); string match -q "*bi ripgrep*" $out; and echo ok)

# Hint fires for a services command
@test "hint fires for brew services stop --all" -n (set -l out (_brew_alias_hint "brew services stop --all"); string match -q "*bsoffa*" $out; and echo ok)

# Hint is silent when BREW_ALIAS_HINT is set to 0
# Note: set -g inside (...) runs in a subshell — _brew_alias_hint sees the variable
# in that same subshell, so the opt-out check works correctly here.
@test "hint is silent when BREW_ALIAS_HINT=0" -z (set -g BREW_ALIAS_HINT 0; set -l out (_brew_alias_hint "brew install ripgrep"); set -e BREW_ALIAS_HINT; echo $out)

# No hint for a command with no matching abbreviation
@test "hint is silent for brew tap (no abbreviation)" -z (_brew_alias_hint "brew tap homebrew/cask")
