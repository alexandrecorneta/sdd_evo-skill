---
description: Rota expressa para tarefas pequenas — bug fix, config, tweak, mudança pontual em ≤3 arquivos
model: claude-sonnet-4-5
---

# /quick — Modo Rápido

Executa tarefas pequenas com a mesma qualidade do fluxo completo,
sem a cerimônia das 4 fases.

**Use quando:** bug fix, config, small tweak, adicionar campo, ajuste de UI.
**Não use quando:** nova feature, decisão arquitetural, >3 arquivos, escopo indefinido.

**Regra:** se você consegue descrever em uma frase E afeta ≤3 arquivos → use `/quick`.
Se não, use o fluxo completo começando por `/ideia`.

---

## Instrução do usuário

$ARGUMENTS

---

## Passo 1 — Avalie se é realmente Quick

Se a descrição for vaga, pergunte antes de prosseguir:
- ❌ "Corrigir o login" → pergunte: "O que está quebrado? O que deveria acontecer?"
- ✅ "Login retorna 401 porque a validação do token não checa expiração"

Se ao avaliar perceber que a task envolve >3 arquivos ou decisão arquitetural:
```
⚠️  Esta tarefa é maior do que parece.
    Arquivos envolvidos: [lista]
    Recomendo usar o fluxo completo: /ideia [descrição]
```

## Passo 2 — Pré-implementação

Antes de escrever código, declare:

```
Quick Task: [descrição em uma frase]
Branch: [atual ou criar feat/quick-[slug]]
Arquivos: [lista — máximo 3]
Abordagem: [uma frase]
Verificar: [como provar que funciona]
```

Leia `references/coding-principles.md` antes de continuar.

## Passo 3 — Implemente

- Código mais simples que resolve o problema
- Toque APENAS os arquivos listados
- Não melhore código adjacente
- Não refatore nada que não estava quebrado

## Passo 4 — Verifique

Execute na ordem — pare se qualquer um falhar:

```bash
[comando de lint]
[comando de build]
[comando de testes, se aplicável]
```

## Passo 5 — Commit + Push

```bash
git add [apenas os arquivos desta task]
git commit -m "[type]([scope]): [descrição]"
git push origin [branch]
```

Exemplos:
```
fix(auth): prevent 401 on expired token check
chore(deps): update eslint to v9
style(button): fix hover color on primary variant
```

## Passo 6 — Registre no STATE.md

Adicione uma linha na tabela "Quick Tasks Concluídas" em `.specs/project/STATE.md`:

```
| [N] | [descrição] | [data] | [hash do commit] | ✅ Done |
```

---

## Resultado

```
✅ Quick task concluída!

Arquivo(s): [lista]
Commit: [hash] — [mensagem]
Push: feat/quick-[slug] ✅

Verificação manual:
  □ [como confirmar que funciona]
```
