---
description: Salva o estado da sessão atual para retomar depois. Use ao fim de qualquer sessão ou interrupção.
model: claude-sonnet-4-5
---

# /pausar — Salvar Estado

Salva o estado atual para que você possa retomar exatamente de onde parou.
Use sempre ao fim de uma sessão, mesmo que pareça que não é necessário.

**Para retomar:** rode `/pausar resumir` na próxima sessão.

---

## Instrução do usuário

$ARGUMENTS

Se o argumento for "resumir" ou "retomar" → vá para **Modo Retomada** abaixo.

---

## Modo Pausa — salvar estado

### Passo 1 — Colete o estado atual

Verifique:
- Qual feature está sendo trabalhada?
- Qual task estava em execução?
- O que foi concluído nesta sessão?
- O que ficou pela metade?
- Existe código não commitado?
- Existe algum blocker?

### Passo 2 — Atualize o STATE.md

Abra `.specs/project/STATE.md` e atualize:
- `Last Updated` com timestamp atual
- `Current Work` com feature e task atual
- Adicione decisões tomadas nesta sessão (AD-NNN)
- Adicione blockers encontrados (B-NNN)
- Adicione lições aprendidas (L-NNN)
- Adicione ideias adiadas em Deferred Ideas

Leia `references/state.md` para o formato completo.

### Passo 3 — Gere o HANDOFF.md

Sobrescreva `.specs/project/HANDOFF.md` com:

```markdown
# Handoff

**Data:** [ISO timestamp]
**Feature:** [nome da feature]
**Epic:** [nome do epic]
**Branch:** [git branch atual]
**Task:** [identificador e status da task em andamento]

---

## Concluído nesta sessão ✓

- [O que foi feito e commitado]
- [Próximo item concluído]

---

## Em andamento

- [Task atual com % ou status]
- Localização específica: [arquivo:linha se aplicável]

---

## Próximos passos

1. [Próxima ação imediata — seja específico]
2. [Passo seguinte]
3. [Passo após]

---

## Blockers

- [Blocker se houver] — impacto: [descrição]

---

## Código não commitado

- [arquivo] — [o que mudou]
- [Ou: "Nenhum — tudo commitado e pushed"]

---

## Contexto importante

- Branch: [nome]
- Último commit: [hash parcial] — [mensagem]
- Referências STATE.md: [IDs de decisões relevantes]
- Spec ativo: .specs/[epic]/features/[feature]/Spec.md
```

### Passo 4 — Confirme

```
✅ Estado salvo!

HANDOFF.md: .specs/project/HANDOFF.md
STATE.md: atualizado

Resumo da sessão:
  ✓ Concluído: [lista]
  → Em andamento: [task]
  ⏭ Próximo: [ação imediata]

Para retomar: /pausar resumir
```

---

## Modo Retomada — carregar estado

### Passo 1 — Carregue os arquivos de estado

1. Leia `.specs/project/HANDOFF.md`
2. Leia `.specs/project/STATE.md`
3. Leia o Spec.md referenciado no HANDOFF

### Passo 2 — Resuma e proponha ação

```
▶ Retomando [feature] — [epic]

Branch: [nome]
Último commit: [hash] — [mensagem]

✓ Concluído na última sessão:
  [lista do HANDOFF]

→ Em andamento:
  [task com status]

Blockers ativos: [lista ou "Nenhum"]

Próxima ação: [passo imediato do HANDOFF]

Continuo com isso?
```
