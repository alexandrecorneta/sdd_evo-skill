---
name: ideia
description: >
  Planejamento e implementação de projetos com SDD adaptativo.
  Auto-dimensiona profundidade pela complexidade — pula fases desnecessárias.
  Use quando: (1) iniciando projeto novo, (2) planejando feature, (3) implementando
  com commits atômicos, (4) corrigindo bug ou tarefa pequena, (5) pausando/retomando
  sessão, (6) mapeando codebase existente.
  Gatilhos: "nova feature", "quero criar", "preciso de", "implementar", "corrigir",
  "bug", "pausar", "retomar", "mapear projeto", "inicializar projeto".
argument-hint: "[descreva sua ideia, feature ou tarefa em linguagem natural]"
model: claude-opus-4-5
effort: high
---

# SDD — Spec-Driven Development Adaptativo

Planeje e implemente com precisão. Tarefas atômicas. Commits limpos. Contexto controlado.

```
┌──────────┐   ┌──────────┐   ┌──────────┐   ┌──────────┐
│  /ideia  │ → │/research │ → │  /spec   │ → │/execute  │
└──────────┘   └──────────┘   └──────────┘   └──────────┘
  Fase 0          Fase 1         Fase 2          Fase 3
  obrigatória     obrigatória    obrigatória     obrigatória
```

**Atalhos disponíveis:**
- `/quick` — tarefa pequena (≤3 arquivos, uma frase): vai direto para implementação
- `/mapear` — projeto existente: documenta stack, arquitetura e riscos antes de começar
- `/pausar` — salva estado da sessão atual para retomar depois

---

## Auto-Sizing: complexidade determina profundidade

Antes de qualquer fase, avalie o escopo e aplique só o necessário:

| Escopo | Critério | Fluxo |
|--------|----------|-------|
| **Micro** | ≤3 arquivos, descrição em uma frase | `/quick` direto |
| **Pequeno** | Feature clara, mudanças pontuais | Fase 0 → Fase 1 → Fase 3 (sem Fase 2) |
| **Médio** | Feature com múltiplos componentes | Fluxo completo: 0 → 1 → 2 → 3 |
| **Grande** | Múltiplos epics ou ambiguidade alta | Fluxo completo + `/mapear` primeiro |

**Regra de segurança:** mesmo pulando a Fase 2, o `/execute` SEMPRE lista os passos
atômicos antes de escrever código. Se a lista revelar >5 passos, volte e crie o Spec.md.

---

## Estrutura de arquivos do projeto

```
.claude/
├── skills/ideia/SKILL.md          ← este arquivo
└── commands/
    ├── research.md                ← /research (Fase 1)
    ├── spec.md                    ← /spec (Fase 2)
    ├── execute.md                 ← /execute (Fase 3)
    ├── quick.md                   ← /quick (tarefas pequenas)
    ├── mapear.md                  ← /mapear (brownfield)
    └── pausar.md                  ← /pausar (handoff)

references/
    ├── coding-principles.md       ← regras de implementação
    ├── state.md                   ← STATE.md e HANDOFF.md
    ├── git-workflow.md            ← branches, commits, push
    ├── validate.md                ← validação e UAT
    └── quick-mode.md              ← detalhes do modo rápido

CLAUDE.md                          ← Constitution do projeto
.specs/                            ← todos os artefatos SDD
    ├── project/
    │   ├── PROJECT.md
    │   ├── STATE.md               ← memória persistente
    │   └── HANDOFF.md             ← estado da sessão atual
    └── [epic]/
        ├── epic.md
        └── features/
            └── [feature]/
                ├── PRD.md
                └── Spec.md
```

---

## Fluxo completo por feature

```
SESSÃO 1  /ideia "descrição"
          → .specs/[epic]/epic.md
          → .specs/[epic]/features/[f]/PRD.md (rascunho)
          → revisar → /clear

SESSÃO 2  /research @PRD.md
          → PRD.md completo
          → revisar → /clear

SESSÃO 3  /spec @PRD.md              ← pular se escopo pequeno
          → Spec.md
          → aprovar → /clear

SESSÃO 4  /execute @Spec.md
          → código + lint + build + commit + push
          → verificar manualmente
```

---

## Git — fluxo padrão

Leia `references/git-workflow.md` antes de qualquer commit.

Resumo:
1. Branch criada no início da feature: `feat/[epic]-[feature]`
2. Após cada task: lint → build → commit → push
3. Commit segue Conventional Commits (ver git-workflow.md)
4. Nunca commitar com lint ou build falhando

---

## Memória entre sessões

O projeto mantém dois arquivos de estado:

- **STATE.md** — decisões, blockers, lições, ideias adiadas (persiste para sempre)
- **HANDOFF.md** — estado da sessão atual (sobrescrito a cada `/pausar`)

Leia `references/state.md` para o formato e quando atualizar cada um.

---

## Contexto — limites por arquivo

| Arquivo | Máximo | Alerta |
|---------|--------|--------|
| STATE.md | 10k tokens | >7k: limpar |
| Spec.md | 5k tokens | >4k: dividir |
| PRD.md | 4k tokens | >3k: dividir |
| epic.md | 2k tokens | >1.6k: limpar |

**Regra geral:** nunca ultrapasse 50% da janela de contexto por sessão.
Se passar disso: salve com `/pausar` → `/clear` → retome na próxima sessão.

---

## Cadeia de verificação de conhecimento

Antes de qualquer decisão técnica, siga esta ordem:

```
1. Codebase → padrões e convenções já em uso
2. CLAUDE.md + docs do projeto → regras estabelecidas
3. Web search → documentação oficial atualizada
4. Sinalizar incerteza → "não tenho certeza sobre X, verifique"
```

**Nunca fabricar.** Se não encontrar a resposta, diga "não sei" ou
"não encontrei documentação para isso". Inventar APIs ou padrões
causa falhas em cascata por todo o projeto.

---

## Integração com outros comandos

| Situação | Comando |
|----------|---------|
| Tarefa pequena (bug, config, tweak) | `/quick [descrição]` |
| Projeto existente sem documentação | `/mapear` primeiro |
| Fim de sessão ou interrupção | `/pausar` |
| Retomar sessão anterior | `/pausar resumir` |
