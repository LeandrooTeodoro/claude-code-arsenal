#!/usr/bin/env bash
# Instala no SEU computador os plugins e ferramentas do arsenal.
#   ./instalar-plugins.sh                  mostra a ajuda
#   ./instalar-plugins.sh padrao           instala o conjunto padrão
#   ./instalar-plugins.sh rtk headroom     instala só os itens citados
set -uo pipefail

PADRAO=(godmode claude-mem linkedin impeccable task-observer frontend-design atalhos rtk code-review-graph)
RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"

ajuda() {
  cat <<'TXT'
Uso: ./instalar-plugins.sh padrao | <item> [<item>...]

Conjunto padrão:
  godmode            plugin: disciplina de engenharia em toda sessão
  claude-mem         plugin: memória entre sessões
  linkedin           plugin: 12 skills de conteúdo para LinkedIn
  impeccable         plugin: design e auditoria de frontend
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
    caveman)         plugin caveman JuliusBrussee/caveman ;;
    context-mode)    plugin context-mode mksglu/context-mode ;;
    task-observer)   copiar task-observer task-observer ;;
    frontend-design) copiar anthropic-skills/skills/frontend-design frontend-design ;;
    atalhos)         copiar leandro/skills/godmode godmode ;;
    rtk)
      if ! command -v rtk >/dev/null 2>&1; then
        precisa brew || { echo "Veja outras formas em https://github.com/rtk-ai/rtk"; return 1; }
        brew install rtk || return 1
      fi
      rtk init -g --agent claude ;;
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
[ "$1" = padrao ] && set -- "${PADRAO[@]}"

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
