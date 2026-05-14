# Exit silently if brew is not available
command -q brew; or return

# --- Abbreviations ---

abbr -a ba     'brew autoremove'
abbr -a bcfg   'brew config'
abbr -a bci    'brew info --cask'
abbr -a bcin   'brew install --cask'
abbr -a bcl    'brew list --cask'
abbr -a bcn    'brew cleanup'
abbr -a bco    'brew outdated --cask'
abbr -a bcrin  'brew reinstall --cask'
abbr -a bcup   'brew upgrade --cask'
abbr -a bdr    'brew doctor'
abbr -a bfu    'brew upgrade --formula'
abbr -a bi     'brew install'
abbr -a bih    'brew install --HEAD'
abbr -a bl     'brew list'
abbr -a bo     'brew outdated'
abbr -a br     'brew reinstall'
abbr -a brewp  'brew pin'
abbr -a brewsp 'brew list --pinned'
abbr -a brh    'brew reinstall --HEAD'
abbr -a bs     'brew search'
abbr -a bsl    'brew services list'
abbr -a bsoff  'brew services stop'
abbr -a bsoffa 'brew services stop --all'
abbr -a bson   'brew services start'
abbr -a bsona  'brew services start --all'
abbr -a bsr    'brew services run'
abbr -a bsra   'brew services run --all'
abbr -a bu     'brew update'
abbr -a bup    'brew upgrade'
abbr -a buz    'brew uninstall --zap'

# --- Chained command functions ---
# These combine multiple brew commands and cannot be expressed as abbreviations.

function bubo;  brew update && brew outdated; end
function bubu;  bubo && brew upgrade; end
function bugbc; brew upgrade --greedy && brew cleanup; end
function bubug; bubo && bugbc; end
function bcubc; brew upgrade --cask && brew cleanup; end
function bcubo; brew update && brew outdated --cask; end

# --- Alias hint ---
# Fires before each command. If the typed command matches a known abbreviation
# expansion, prints a yellow suggestion. Disable with: set -g BREW_ALIAS_HINT 0

function _brew_alias_hint --on-event fish_preexec
    # Respect opt-out
    set -q BREW_ALIAS_HINT[1]; and test "$BREW_ALIAS_HINT" = "0"; and return

    set -l cmd (string trim $argv[1])

    # Ordered specific → general so longer expansions are checked first.
    # Each expansion maps 1:1 to the abbreviation at the same index.
    set -l expansions \
        'brew install --HEAD' \
        'brew install --cask' \
        'brew install' \
        'brew upgrade --formula' \
        'brew upgrade --cask' \
        'brew upgrade' \
        'brew list --cask' \
        'brew list --pinned' \
        'brew list' \
        'brew reinstall --HEAD' \
        'brew reinstall --cask' \
        'brew reinstall' \
        'brew services stop --all' \
        'brew services stop' \
        'brew services start --all' \
        'brew services start' \
        'brew services run --all' \
        'brew services run' \
        'brew services list' \
        'brew outdated --cask' \
        'brew outdated' \
        'brew info --cask' \
        'brew uninstall --zap' \
        'brew autoremove' \
        'brew config' \
        'brew cleanup' \
        'brew doctor' \
        'brew pin' \
        'brew search' \
        'brew update'

    # IMPORTANT: index alignment with $expansions is load-bearing — keep both lists in sync.
    set -l abbreviations \
        bih bcin bi bfu bcup bup bcl brewsp bl brh bcrin br \
        bsoffa bsoff bsona bson bsra bsr bsl bco bo bci buz \
        ba bcfg bcn bdr brewp bs bu

    for i in (seq (count $expansions))
        set -l exp $expansions[$i]
        if string match -q "$exp" $cmd; or string match -q "$exp *" $cmd
            set -l abbr_name $abbreviations[$i]
            set -l remainder (string replace -- "$exp" "" $cmd | string trim)
            if test -n "$remainder"
                echo (set_color yellow)"Found existing alias for \"$exp\". You should use: \"$abbr_name $remainder\""(set_color normal)
            else
                echo (set_color yellow)"Found existing alias for \"$exp\". You should use: \"$abbr_name\""(set_color normal)
            end
            return
        end
    end
end
