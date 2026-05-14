function brews --description "List leaf formulae with dependencies and installed casks"
    set -l formulae (brew leaves | xargs brew deps --installed --for-each)
    set -l casks (brew list --cask 2>/dev/null)

    set -l blue (set_color blue)
    set -l bold (set_color --bold)
    set -l off  (set_color normal)

    echo $bold"==> Formulae"$off
    echo $formulae | sed 's/^\(.*\):\(.*\)$/\1'"$blue"'\2'"$off"'/'
    echo
    echo $bold"==> Casks"$off
    echo $casks
end
