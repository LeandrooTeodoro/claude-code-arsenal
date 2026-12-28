#!/usr/bin/env bash
# Instala no SEU computador os plugins e ferramentas do arsenal.
#   ./instalar-plugins.sh                  mostra a ajuda
#   ./instalar-plugins.sh padrao           instala o conjunto padrão
#   ./instalar-plugins.sh tudo             instala o padrão e os opcionais
#   ./instalar-plugins.sh rtk headroom     instala só os itens citados
set -uo pipefail

PADRAO=(godmode claude-mem linkedin impeccable hallmark puppeteer-core emil marketing task-observer frontend-design atalhos rtk code-review-graph)
TUDO=("${PADRAO[@]}" caveman context-mode headroom token-optimizer omniroute)
RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"

ajuda() {
  cat <<'TXT'
Uso: ./instalar-plugins.sh padrao | tudo | <item> [<item>...]

Conjunto padrão:
  godmode            plugin: disciplina de engenharia em toda sessão
  claude-mem         plugin: memória entre sessões
  linkedin           plugin: 12 skills de conteúdo para LinkedIn
  impeccable         plugin: design e auditoria de frontend
  hallmark           plugin: design de páginas sem cara de IA
  puppeteer-core     abre páginas no Chrome; o hallmark usa para conferir o visual
  emil               3 skills de animação e acabamento de interface
  marketing          4 skills de texto e conteúdo (posts, pauta, copy, revisão)
  task-observer      skill copiada deste repositório
  frontend-design    skill da Anthropic copiada deste repositório
  atalhos            skill /godmode deste repositório
  rtk                comprime a saída dos comandos de shell
  code-review-graph  grafo do código via MCP

Opcionais (fazem coisas parecidas com o rtk; teste um por vez):
  caveman            plugin: respostas curtas
  context-mode       plugin: mantém saídas grandes fora do contexto
  headroom           só a CLI; use com: headroom wrap claude
  token-optimizer    só mede os tokens de início do projeto atual
  omniroute          só a CLI; roteador de modelos, não muda o Claude Code
TXT
}

precisa() { command -v "$1" >/dev/null 2>&1 || { echo "Falta o programa '$1'."; return 1; }; }

plugin() { # nome repositório
  precisa claude && claude plugin install "$1" --marketplace "$2"
}

copiar() { # pasta-de-origem nome
  if [ -e "$SKILLS/$2" ]; then
    echo "$SKILLS/$2 já existe; mantido como está."
  else
    mkdir -p "$SKILLS" && cp -R "$RAIZ/$1" "$SKILLS/$2"
  fi
}

instalar() {
  case "$1" in
    godmode)         plugin godmode NoobyGains/godmode ;;
    claude-mem)      plugin claude-mem thedotmack/claude-mem ;;
    linkedin)        plugin linkedin-skills sergebulaev/linkedin-skills ;;
    impeccable)      plugin impeccable pbakaus/impeccable ;;
    hallmark)        plugin hallmark Nutlope/hallmark ;;
    puppeteer-core)
      precisa npm && npm install -g puppeteer-core &&
        echo "Ele usa o Chrome já instalado. Se não for encontrado, defina CHROME_PATH." ;;
    caveman)         plugin caveman JuliusBrussee/caveman ;;
    context-mode)    plugin context-mode mksglu/context-mode ;;
    emil)
      for s in emil-design-eng apple-design improve-animations; do copiar "emil-skills/skills/$s" "$s" || return 1; done ;;
    marketing)
      for s in social content-strategy copywriting copy-editing; do copiar "marketingskills/skills/$s" "$s" || return 1; done ;;
    task-observer)   copiar task-observer task-observer ;;
    frontend-design) copiar anthropic-skills/skills/frontend-design frontend-design ;;
    atalhos)         copiar leandro/skills/godmode godmode ;;
    rtk)
      if ! command -v rtk >/dev/null 2>&1; then
        if command -v brew >/dev/null 2>&1; then
          brew install rtk || return 1
        else
          script="$(mktemp)"
          curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh -o "$script" && sh "$script" || return 1
          rm -f "$script"
          export PATH="$HOME/.local/bin:$PATH"
        fi
      fi
      rtk init -g --agent claude --auto-patch ;;
    code-review-graph)
      precisa uv && uv tool install code-review-graph &&
        echo "Agora rode 'code-review-graph install' dentro de cada projeto." ;;
    headroom)        precisa uv && uv tool install --python 3.13 "headroom-ai[all]" ;;
    token-optimizer) precisa npx && npx -y claude-token-optimizer measure ;;
    omniroute)       precisa npm && npm install -g --ignore-scripts --include=optional omniroute ;;
    *) echo "Item desconhecido: $1"; return 1 ;;
  esac
}

[ $# -eq 0 ] && { ajuda; exit 0; }
case "$1" in -h|--help|ajuda) ajuda; exit 0 ;; esac
case "$1" in
  padrao) set -- "${PADRAO[@]}" ;;
  tudo)   set -- "${TUDO[@]}" ;;
esac

falhas=()
for item in "$@"; do
  echo; echo "==> $item"
  instalar "$item" </dev/null || falhas+=("$item")
done

echo
if [ ${#falhas[@]} -gt 0 ]; then
  echo "Não instalou: ${falhas[*]}"
  exit 1
fi
echo "Pronto. Abra uma sessão nova do Claude Code."
