# Révision Haskell (Docker)

Environnement léger basé sur `haskell:9.8-slim` (avec `ghc`, `ghci`, `runhaskell` et `cabal`).

## Commandes rapides

Avec le script `./hs` (depuis ce dossier) :

- **Lancer GHCi (interactif)** :
  ```bash
  ./hs
  ```
- **Lancer GHCi avec un fichier déjà chargé** :
  ```bash
  ./hs ghci src/Main.hs
  ```
- **Exécuter un fichier directement** (`runhaskell`) :
  ```bash
  ./hs src/Main.hs
  ```
- **Compiler un fichier** (`ghc -Wall`) :
  ```bash
  ./hs ghc src/Main.hs -o main && docker run --rm -v "$PWD:/workspace" -w /workspace revision-haskell:9.8 ./main
  ```
- **Ouvrir un shell bash dans le conteneur** :
  ```bash
  ./hs sh
  ```

Ou avec Docker Compose :
```bash
docker compose run --rm haskell
```
