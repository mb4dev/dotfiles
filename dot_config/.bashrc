if [[ $- == *i* && $SHLVL -eq 1 ]] && command -v fish > /dev/null; then
  exec fish
fi
