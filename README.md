# Claude Code Arsenal

Coleção das skills, agentes e comandos que uso no Claude Code, reunidos num só lugar.

**Nada aqui foi criado por mim, exceto a pasta [`leandro/`](leandro/) e o `instalar-plugins.sh`.** Todo o crédito vai para os autores originais listados abaixo. Cada pasta mantém o arquivo de licença original do projeto de onde veio. Para usar, prefira instalar direto da fonte oficial, que recebe atualizações.

## Conteúdo

| Pasta | Skills | Agentes | Comandos | Autor / Fonte original | Licença |
|---|---:|---:|---:|---|---|
| [`ecc/`](ecc/) | 311 | 71 | 97 | [affaan-m/ECC](https://github.com/affaan-m/ECC) (Affaan Mustafa) | MIT |
| [`gsd/`](gsd/) | — | 35 | 72 | [gsd-build/get-shit-done](https://github.com/gsd-build/get-shit-done) | MIT |
| [`claude-mem/`](claude-mem/) | 23 | — | — | [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem) | Apache-2.0 |
| [`hyperframes/`](hyperframes/) | 22 | — | — | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) (HeyGen) | Apache-2.0 |
| [`superpowers/`](superpowers/) | 15 | — | — | [obra/superpowers](https://github.com/obra/superpowers) | MIT |
| [`n8n-skills/`](n8n-skills/) | 15 | — | — | [czlonkowski/n8n-skills](https://github.com/czlonkowski/n8n-skills) | MIT |
| [`anthropic-skills/`](anthropic-skills/) | 10 | — | — | [anthropics/skills](https://github.com/anthropics/skills) (Anthropic) | Apache-2.0 (LICENSE.txt em cada skill) |
| [`ui-ux-pro-max/`](ui-ux-pro-max/) | 7 | — | — | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | MIT |
| [`obsidian-skills/`](obsidian-skills/) | 6 | — | — | [kepano/obsidian-skills](https://github.com/kepano/obsidian-skills) | MIT |
| [`replica-pack/`](replica-pack/) | 11 | — | — | Autor não identificado. Se for seu, abra uma issue para eu creditar | — |
| [`task-observer/`](task-observer/) | 1 | — | — | [rebelytics/one-skill-to-rule-them-all](https://github.com/rebelytics/one-skill-to-rule-them-all) | CC BY 4.0 |
| [`claude-code-setup/`](claude-code-setup/) | 1 | — | — | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) (Anthropic) | Apache-2.0 |
| [`vercel-skills/`](vercel-skills/) | 1 | — | — | [vercel-labs/skills](https://github.com/vercel-labs/skills) (Vercel) | MIT |
| [`vercel-agent-skills/`](vercel-agent-skills/) | 4 | — | — | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) (Vercel) | MIT |
| [`omniroute/`](omniroute/) | 46 | — | — | [cheaper-inference/OmniRoute](https://github.com/cheaper-inference/OmniRoute) (Diego Souza) | MIT |
| [`godmode/`](godmode/) | 33 | 1 | — | [NoobyGains/godmode](https://github.com/NoobyGains/godmode) | MIT |
| [`caveman/`](caveman/) | 22 | — | — | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | Apache-2.0 |
| [`linkedin-skills/`](linkedin-skills/) | 12 | — | — | [sergebulaev/linkedin-skills](https://github.com/sergebulaev/linkedin-skills) | MIT |
| [`marketingskills/`](marketingskills/) | 4 | — | — | [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills) (seleção) | MIT |
| [`emil-skills/`](emil-skills/) | 3 | — | — | [emilkowalski/skills](https://github.com/emilkowalski/skills) (seleção) | MIT |
| [`code-review-graph/`](code-review-graph/) | 7 | — | — | [tirth8205/code-review-graph](https://github.com/tirth8205/code-review-graph) | MIT |
| [`context-mode/`](context-mode/) | 3 | — | — | [mksglu/context-mode](https://github.com/mksglu/context-mode) | Elastic License 2.0 |
| [`headroom/`](headroom/) | 1 | — | — | [headroomlabs-ai/headroom](https://github.com/headroomlabs-ai/headroom) | Apache-2.0 |
| [`hallmark/`](hallmark/) | 1 | — | — | [Nutlope/hallmark](https://github.com/Nutlope/hallmark) | MIT |
| [`impeccable/`](impeccable/) | 1 | 5 | — | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | Apache-2.0 |
| [`leandro/`](leandro/) | 5 | — | — | Minhas skills próprias | MIT |

## Também uso (só link, direto do repositório original)

Estas não foram copiadas porque a licença não permite redistribuir. Acesse e instale pela fonte original:

| Coleção | Itens | Repositório original | Licença |
|---|---:|---|---|
| Blotato | 8 skills | [github.com/Blotato-Inc/blotato-skills](https://github.com/Blotato-Inc/blotato-skills) | Sem licença pública |
| Anthropic (docx, pdf, pptx, xlsx, skill-creator, doc-coauthoring) | 6 skills | [github.com/anthropics/skills](https://github.com/anthropics/skills) | Source-available, direitos reservados |
| Anthropic (built-in-browser, chrome-browser, computer-use, deep-research, docs, google-workspace, import-memory, morning) | 8 skills | Já vêm no app [Claude](https://claude.ai/download) | Proprietária |
| Nativas do Claude Code (code-review, simplify, loop, schedule etc.) | 16 skills | [github.com/anthropics/claude-code](https://github.com/anthropics/claude-code) | Já vêm com o Claude Code |

## Como usar

Copie a pasta da skill para `~/.claude/skills/` e o agente para `~/.claude/agents/`. Para plugins completos, o ideal é instalar pelo marketplace oficial de cada projeto. Exemplo:

```bash
/plugin marketplace add affaan-m/ECC
```

### Instalador

Várias destas skills só funcionam com o plugin ou programa por trás delas. O `instalar-plugins.sh` instala direto das fontes oficiais:

```bash
./instalar-plugins.sh                # lista os itens
./instalar-plugins.sh padrao         # conjunto padrão
./instalar-plugins.sh tudo           # padrão + opcionais
./instalar-plugins.sh context-mode   # só um item
```

Os plugins rodam hooks de terceiros em toda sessão, então leia o repositório de cada um antes. Alguns enviam estatísticas de uso por padrão (claude-mem, headroom, CLI do caveman); o README de cada projeto explica como desligar.

- **Economia de tokens:** `rtk`, `context-mode`, `headroom` e `caveman` se sobrepõem. Comece com um e compare.
- **Só ferramenta, sem skill copiada:** [rtk](https://github.com/rtk-ai/rtk) (Apache-2.0), [claude-token-optimizer](https://github.com/nadimtuhin/claude-token-optimizer) (MIT) e [puppeteer-core](https://github.com/puppeteer/puppeteer) (Apache-2.0), que o `hallmark` usa para conferir páginas no Chrome.
- **Só link, por tamanho:** [taste-skill](https://github.com/Leonxlnx/taste-skill) (MIT, mais de 120 MB), design de frontend. Faz o mesmo papel de `hallmark` e `impeccable`.
- **`godmode` e `superpowers`** disputam o início de cada conversa. Deixe só um ativo.

### Comandos de revisão

- `/code-review ultra` (apelido `/ultrareview`): [comando oficial](https://code.claude.com/docs/en/ultrareview). Roda na nuvem, é cobrado como uso extra e só começa quando você digita.
- `/godmode`: não é nativo. É o atalho em [`leandro/skills/godmode`](leandro/skills/godmode/SKILL.md) para o plugin GodMode.

## Aviso

Este repositório só redistribui o conteúdo, respeitando a licença de cada projeto. Se você é autor de algum item e quer remoção ou correção de crédito, abra uma issue.
