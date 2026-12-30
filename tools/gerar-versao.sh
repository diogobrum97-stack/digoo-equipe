#!/bin/sh
# Grava versao.json com a impressão digital do index.html + estilos.
# O OPS aberto consulta só esse arquivinho para saber se há versão nova (aviso "Nova versão do OPS").
# Rodar antes de cada commit (o hook .git/hooks/pre-commit já faz isso).
cd "$(dirname "$0")/.." || exit 1
h=$(cat index.html style.css css/*.css 2>/dev/null | sha1sum | cut -c1-12)
printf '{"v":"%s"}\n' "$h" > versao.json
git add versao.json 2>/dev/null
