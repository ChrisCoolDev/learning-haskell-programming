#!/usr/bin/env bash
set -euo pipefail

IMAGE="revision-haskell:9.8"

run_container() {
  local tty_flags=(-i)
  if [ -t 0 ] && [ -t 1 ]; then
    tty_flags=(-it)
  fi
  exec docker run --rm "${tty_flags[@]}" \
    -v "$PWD:/workspace" \
    -w /workspace \
    "$IMAGE" "$@"
}

if [ $# -eq 0 ]; then
  run_container ghci
fi

case "$1" in
  ghci)
    shift
    run_container ghci "$@"
    ;;
  ghc)
    shift
    run_container ghc -Wall "$@"
    ;;
  cabal)
    shift
    run_container cabal "$@"
    ;;
  sh|bash)
    run_container bash
    ;;
  -h|--help|help)
    cat <<'EOF'
Usage:
  ./hs                  Lance GHCi (interactif)
  ./hs <fichier.hs>     Exécute un fichier avec runhaskell
  ./hs ghci [fichier]   Lance GHCi (optionnellement avec un fichier chargé)
  ./hs ghc <args>       Compile avec ghc -Wall
  ./hs cabal <args>     Lance cabal
  ./hs sh               Ouvre un shell bash dans le conteneur
EOF
    ;;
  *)
    run_container runhaskell "$@"
    ;;
esac
