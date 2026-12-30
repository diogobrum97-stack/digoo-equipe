# Digoo OPS (digoo-equipe)

- Antes de cada commit, rode `sh tools/gerar-versao.sh` (o hook pre-commit local já faz isso). Ele regrava `versao.json`, que o OPS aberto consulta para mostrar o aviso "Nova versão do OPS". Sem isso, o aviso não aparece.
