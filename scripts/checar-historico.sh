#!/bin/sh
# Uso: scripts/checar-historico.sh [pasta do repositório]
cd "${1:-.}" || exit 1

listar() { if [ -n "$1" ]; then echo "$1" | sed 's/^/  /'; else echo "  nenhum"; fi; }

echo "E-mails fora do noreply:"
listar "$(git log --branches --tags --format='%ae%n%ce' | sort -u \
  | grep -v '@users.noreply.github.com$' | grep -vx 'noreply@github.com')"

echo "Commits com Co-authored-by:"
listar "$(git log --branches --tags --format='%b' | grep -i '^co-authored-by:' | sort | uniq -c)"
