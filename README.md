# sdd-workflow

**Spec-Driven Development para Claude Code.**

Do briefing ao código — com planejamento, commits atômicos e push automático.
Sem vibe coding. Sem surpresas.

---

## O que é

Um conjunto de skills e comandos para o Claude Code que implementa a metodologia
**Spec-Driven Development (SDD)** — a mesma estrutura do Scrum/Agile aplicada
ao desenvolvimento com agentes de IA.

Em vez de "prompt → torcer para funcionar", você trabalha assim:

```
/ideia   → estrutura o Epic e decompõe em Features
/research → pesquisa a codebase e fontes externas
/spec    → define o contrato da implementação
/execute → escreve código, testa, commita e faz push
```

Cada fase é uma sessão separada com contexto limpo.
O resultado é código profissional, rastreável e com histórico Git limpo.

---

## Pré-requisitos

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) instalado
- Git configurado

---

## Instalação

### Opção 1 — Um comando (recomendado)

Na raiz do seu projeto:

```bash
# Mac / Linux
curl -fsSL https://raw.githubusercontent.com/alexandrecorneta/sdd_evo-skill/main/install.sh | bash

# Windows PowerShell
irm https://raw.githubusercontent.com/alexandrecorneta/sdd_evo-skill/main/install.ps1 | iex
```

### Opção 2 — Clone manual

> **Atenção:** não use `cp -r .sdd-temp/.claude ./` — isso sobrescreve seu `settings.json`,
> plugins e memória do Claude Code. Copie apenas os arquivos necessários:

```bash
# Clone o repositório temporariamente
git clone https://github.com/alexandrecorneta/sdd_evo-skill.git .sdd-temp

# Crie as pastas necessárias
mkdir -p .claude/skills/ideia .claude/commands references

# Copie apenas os arquivos da skill (sem tocar no seu .claude existente)
cp .sdd-temp/.claude/skills/ideia/SKILL.md .claude/skills/ideia/SKILL.md
cp .sdd-temp/.claude/commands/research.md  .claude/commands/research.md
cp .sdd-temp/.claude/commands/spec.md      .claude/commands/spec.md
cp .sdd-temp/.claude/commands/execute.md   .claude/commands/execute.md
cp .sdd-temp/.claude/commands/quick.md     .claude/commands/quick.md
cp .sdd-temp/.claude/commands/mapear.md    .claude/commands/mapear.md
cp .sdd-temp/.claude/commands/pausar.md    .claude/commands/pausar.md
cp -r .sdd-temp/references/. references/

# Copie o CLAUDE.md apenas se não existir
[ ! -f CLAUDE.md ] && cp .sdd-temp/CLAUDE.md CLAUDE.md

# Remova o temporário
rm -rf .sdd-temp
```

### Após instalar

1. **Preencha o `CLAUDE.md`** com as informações do seu projeto
   — substitua todos os campos `[entre colchetes]`

2. **Abra o Claude Code** na pasta do projeto:
   ```bash
   claude
   ```

3. **Verifique que os comandos aparecem** digitando `/`
   — você deve ver: `ideia`, `research`, `spec`, `execute`, `quick`, `mapear`, `pausar`

4. **Comece** com sua primeira ideia:
   ```
   /ideia Quero criar [descreva sua feature]
   ```

---

## Comandos disponíveis

| Comando | Fase | O que faz |
|---------|------|-----------|
| `/ideia` | 0 | Transforma ideia em Epic estruturado com Features |
| `/research` | 1 | Pesquisa codebase e fontes externas, gera PRD.md |
| `/spec` | 2 | Planeja a implementação com paths exatos, gera Spec.md |
| `/execute` | 3 | Implementa, testa, commita e faz push |
| `/quick` | — | Rota expressa para tarefas pequenas (≤3 arquivos) |
| `/mapear` | — | Documenta projeto existente antes de começar |
| `/pausar` | — | Salva estado da sessão para retomar depois |

---

## Fluxo completo

```
Nova feature:
  /ideia "descrição"      → epic.md + PRD.md    → revisar → /clear
  /research @PRD.md       → PRD.md completo     → revisar → /clear
  /spec @PRD.md           → Spec.md             → aprovar → /clear
  /execute @Spec.md       → código + commit + push

Tarefa pequena:
  /quick "descrição"      → implementação direta → commit + push

Projeto existente:
  /mapear                 → documenta stack e riscos
  /ideia ...              → continua normalmente

Fim de sessão:
  /pausar                 → salva HANDOFF.md
  /pausar resumir         → retoma na próxima sessão
```

---

## Estrutura gerada no seu projeto

```
seu-projeto/
├── CLAUDE.md                    ← Constitution do projeto (você preenche)
├── .claude/
│   ├── skills/ideia/SKILL.md   ← /ideia
│   └── commands/
│       ├── research.md          ← /research
│       ├── spec.md              ← /spec
│       ├── execute.md           ← /execute
│       ├── quick.md             ← /quick
│       ├── mapear.md            ← /mapear
│       └── pausar.md            ← /pausar
├── references/
│   ├── coding-principles.md
│   ├── git-workflow.md
│   ├── state.md
│   ├── validate.md
│   └── quick-mode.md
└── .specs/                      ← documentos SDD (criado automaticamente)
    ├── project/
    │   ├── STATE.md             ← memória persistente
    │   └── HANDOFF.md           ← estado da sessão atual
    └── [epic]/
        └── features/
            └── [feature]/
                ├── PRD.md
                └── Spec.md
```

---

## O CLAUDE.md — a parte mais importante

O `CLAUDE.md` é a **Constitution** do projeto — lido pelo Claude Code antes de
cada ação. Quanto mais preciso, melhor o resultado.

Seções obrigatórias:
- **Identidade** — nome, objetivo, público-alvo
- **Stack** — tecnologias autorizadas com versões
- **Leis de arquitetura** — thin client/fat server, isolamento, zero duplicação
- **Estrutura de pastas** — como SEU projeto está organizado
- **Git** — convenções de branch e commit

---

## Baseado no trabalho de

- [Deborah Folloni](https://dfolloni.substack.com) — processo operacional e /clear entre fases
- [Alessandro Varela](https://www.youtube.com/@alessandrovarela) — Constitution e hierarquia Epic/Feature/Task
- [Felipe Rodrigues / Tech Lead's Club](https://github.com/felipfr) — auto-sizing, STATE.md, coding principles

---

## Licença

MIT — use, adapte e compartilhe à vontade.
