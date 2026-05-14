# Source the plugin — requires brew to be on PATH
source (dirname (status --current-filename))/../conf.d/brew.fish

# Spot-check that key abbrs are defined
# Pattern: `abbr --query` is silent (no stdout) and exits 0/1.
# `and echo ok` supplies the string that -n checks for non-empty.
@test "abbr bi is defined" -n (abbr --query bi; and echo ok)

@test "abbr bup is defined" -n (abbr --query bup; and echo ok)

@test "abbr ba is defined" -n (abbr --query ba; and echo ok)

@test "abbr bsoffa is defined" -n (abbr --query bsoffa; and echo ok)

# Verify correct expansions for a representative sample
@test "abbr bi expands to brew install" -n (string match -q "* bi 'brew install'" (abbr --show); and echo ok)

@test "abbr bup expands to brew upgrade" -n (string match -q "* bup 'brew upgrade'" (abbr --show); and echo ok)

@test "abbr bsoffa expands to brew services stop --all" -n (string match -q "* bsoffa 'brew services stop --all'" (abbr --show); and echo ok)

# Verify all 30 abbrs exist
@test "abbr bcfg is defined" -n (abbr --query bcfg; and echo ok)

@test "abbr bci is defined" -n (abbr --query bci; and echo ok)

@test "abbr bcin is defined" -n (abbr --query bcin; and echo ok)

@test "abbr bcl is defined" -n (abbr --query bcl; and echo ok)

@test "abbr bcn is defined" -n (abbr --query bcn; and echo ok)

@test "abbr bco is defined" -n (abbr --query bco; and echo ok)

@test "abbr bcrin is defined" -n (abbr --query bcrin; and echo ok)

@test "abbr bcup is defined" -n (abbr --query bcup; and echo ok)

@test "abbr bdr is defined" -n (abbr --query bdr; and echo ok)

@test "abbr bfu is defined" -n (abbr --query bfu; and echo ok)

@test "abbr bih is defined" -n (abbr --query bih; and echo ok)

@test "abbr bl is defined" -n (abbr --query bl; and echo ok)

@test "abbr bo is defined" -n (abbr --query bo; and echo ok)

@test "abbr br is defined" -n (abbr --query br; and echo ok)

@test "abbr brewp is defined" -n (abbr --query brewp; and echo ok)

@test "abbr brewsp is defined" -n (abbr --query brewsp; and echo ok)

@test "abbr brh is defined" -n (abbr --query brh; and echo ok)

@test "abbr bs is defined" -n (abbr --query bs; and echo ok)

@test "abbr bsl is defined" -n (abbr --query bsl; and echo ok)

@test "abbr bsoff is defined" -n (abbr --query bsoff; and echo ok)

@test "abbr bson is defined" -n (abbr --query bson; and echo ok)

@test "abbr bsona is defined" -n (abbr --query bsona; and echo ok)

@test "abbr bsr is defined" -n (abbr --query bsr; and echo ok)

@test "abbr bsra is defined" -n (abbr --query bsra; and echo ok)

@test "abbr bu is defined" -n (abbr --query bu; and echo ok)

@test "abbr buz is defined" -n (abbr --query buz; and echo ok)
