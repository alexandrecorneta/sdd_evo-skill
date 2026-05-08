# Memória Persistente — STATE.md e HANDOFF.md

Dois arquivos mantêm a memória do projeto entre sessões.
Eles resolvem o problema de "amnésia" do modelo a cada nova sessão.

---

## STATE.md — memória permanente do projeto

**Localização:** `.specs/project/STATE.md`
**Propósito:** Decisões, blockers, lições e ideias que sobrevivem a todas as sessões.
**Limite:** 10k tokens. Acima de 7k: mova itens antigos para STATE-ARCHIVE.md.

### Estrutura

```markdown
# State

**Última atualização:** [ISO timestamp]
**Trabalho atual:** [Nome da feature] — [Task identificador]

---

## Decisões Recentes (últimos 60 dias)

### AD-001: [Título da decisão] ([data])

**Decisão:** [O que foi decidido]
**Motivo:** [Por que esta escolha]
**Trade-off:** [O que foi sacrificado]
**Impacto:** [Como afeta a implementação]

---

## Blockers Ativos

### B-001: [Descrição do blocker]

**Descoberto:** [data]
**Impacto:** [severidade e escopo]
**Contorno:** [solução temporária se houver]
**Resolução:** [caminho para correção permanente]

---

## Lições Aprendidas

### L-001: [Descrição da lição]

**Contexto:** [situação que ocorreu]
**Problema:** [o que deu errado]
**Solução:** [como foi resolvido]
**Previne:** [o que esse conhecimento evita no futuro]

---

## Quick Tasks Concluídas

| # | Descrição | Data | Commit | Status |
|---|-----------|------|--------|--------|
| 001 | [descrição] | [data] | [hash] | ✅ Done |

---

## Ideias Adiadas

Ideias capturadas durante o trabalho que pertencem a features futuras.
Evita scope creep sem perder boas ideias.

- [ ] [Ideia] — Capturada durante: [feature/fase]

---

## Todos

- [ ] [Ação pendente]
```

### Quando atualizar

| Evento | Ação |
|--------|------|
| Decisão arquitetural importante | Adicionar AD-NNN |
| Implementação bloqueada | Adicionar B-NNN |
| Descoberta ou aprendizado importante | Adicionar L-NNN |
| Quick task concluída | Adicionar linha na tabela |
| Scope creep capturado | Adicionar em Deferred Ideas |
| Fim de sessão | Atualizar "Última atualização" e "Trabalho atual" |

### Limpeza (quando STATE.md > 7k tokens)

```
Footer note: "STATE.md em [X]k. Limpeza recomendada."
```

Processo de limpeza:
- Mover decisões com >60 dias para STATE-ARCHIVE.md
- Manter apenas blockers ativos
- Preservar lições recentes (<60 dias)

---

## HANDOFF.md — estado da sessão atual

**Localização:** `.specs/project/HANDOFF.md`
**Propósito:** Checkpoint para retomada — sobrescrito a cada `/pausar`.
**Limite:** ~500 tokens — seja conciso.

### Estrutura

```markdown
# Handoff

**Data:** [ISO timestamp]
**Feature:** [nome da feature]
**Epic:** [nome do epic]
**Branch:** [git branch atual]
**Task:** [identificador] — [status breve]

---

## Concluído ✓

- [Item concluído e commitado]
- [Próximo item]

---

## Em andamento

- [Task atual] ([% ou status])
- Localização: [arquivo:linha se aplicável]

---

## Próximos passos

1. [Próxima ação imediata — específica]
2. [Passo seguinte]
3. [Passo após]

---

## Blockers

- [Blocker] — impacto: [descrição]
- [Ou: "Nenhum"]

---

## Código não commitado

- `path/arquivo.ts` — [o que mudou]
- [Ou: "Nenhum — tudo commitado e pushed"]

---

## Contexto

- Branch: [nome]
- Último commit: [hash parcial] — [mensagem]
- Spec ativo: .specs/[epic]/features/[feature]/Spec.md
```

### Como usar

**Pausar:** rode `/pausar` — ele atualiza STATE.md e gera HANDOFF.md automaticamente.

**Retomar:** rode `/pausar resumir` — ele lê HANDOFF.md + STATE.md e resume o contexto.

**Não edite HANDOFF.md manualmente** — é gerado e sobrescrito pelo `/pausar`.
STATE.md pode ser editado diretamente quando necessário.
