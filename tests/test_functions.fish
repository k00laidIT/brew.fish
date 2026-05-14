source (dirname (status --current-filename))/../conf.d/brew.fish

@test "function bubo is defined" -n (functions --query bubo; and echo ok)

@test "function bubu is defined" -n (functions --query bubu; and echo ok)

@test "function bugbc is defined" -n (functions --query bugbc; and echo ok)

@test "function bubug is defined" -n (functions --query bubug; and echo ok)

@test "function bcubc is defined" -n (functions --query bcubc; and echo ok)

@test "function bcubo is defined" -n (functions --query bcubo; and echo ok)
