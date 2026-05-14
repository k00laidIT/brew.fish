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
