#!/usr/bin/env bash
# Builds the mkdocs site and publishes it to the gh-pages branch on origin.
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

if ! command -v mkdocs >/dev/null 2>&1; then
    echo "mkdocs não encontrado. Instale as dependências com:"
    echo "  pip install -r requirements.txt"
    exit 1
fi

mkdocs gh-deploy --force
