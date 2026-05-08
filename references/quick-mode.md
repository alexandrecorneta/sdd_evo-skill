# Quick Mode — Detalhes

Referência para o comando `/quick`.
Leia quando precisar de mais detalhe sobre quando usar e como executar.

---

## Quando usar vs. não usar

| Use `/quick` | Use fluxo completo (`/ideia`) |
|-------------|-------------------------------|
| Bug com causa conhecida | Nova feature com múltiplas histórias |
| Mudança de configuração | Mudança arquitetural |
| Pequeno ajuste de UI | Feature com decisões de design |
| Adicionar campo/coluna | Feature multi-componente |
| Atualizar dependência | Escopo indefinido |
| Script pontual | Qualquer coisa com >3 arquivos |

**Regra prática:** se você consegue descrever em uma frase E afeta ≤3 arquivos → `/quick`.
Se precisou de duas frases ou listou mais de 3 arquivos → `/ideia`.

---

## Guardrails

- **Máximo 3 arquivos** — se mais, use fluxo completo
- **Máximo 1 hora** — se demorar mais, o escopo está errado
- **Sem decisões de design** — se está escolhendo entre abordagens, use fluxo completo
- **Sem novas dependências** — instalar packages precisa de revisão completa
- **Registre tudo** — mesmo quick tasks têm commits e entradas no STATE.md

---

## Estrutura de arquivos

Quick tasks ficam separadas das features planejadas:

```
.specs/
└── quick/
    └── NNN-slug/
        ├── TASK.md     ← descrição + verificação
        └── SUMMARY.md  ← o que foi feito + commit
```

**TASK.md:**
```markdown
# Quick Task [NNN]: [Título]

**Data:** [data]
**Status:** Concluída | Em andamento | Bloqueada

## Descrição
[Uma frase: o quê e por quê]

## Arquivos alterados
- `src/path/arquivo.ts` — [o que mudou]

## Verificação
- [ ] [Como provar que funciona]
- [ ] [Comportamento esperado após a correção]

## Commit
`[hash]` — [mensagem do commit]
```

**SUMMARY.md:**
```markdown
# Resumo — Quick Task [NNN]

**O que foi feito:** [descrição]
**Commit:** [hash] — [mensagem]
**Branch:** [nome]
**Testado:** [como foi verificado]
```

---

## Quick tasks acumuladas = feature

Se você está fazendo 5+ quick tasks na mesma área do código,
é um sinal de que aquilo precisa de planejamento formal.

Quando isso acontecer:
1. Registre em STATE.md em "Deferred Ideas"
2. Na próxima sessão, use `/ideia` para planejar a feature adequadamente
3. Não continue empilhando quick tasks em cima de quick tasks

---

## Exemplos de quando NÃO é quick

❌ "Refatorar o sistema de autenticação" — muito amplo
❌ "Melhorar a performance da API" — sem escopo definido
❌ "Adicionar suporte a múltiplos idiomas" — nova feature
❌ "Corrigir todos os bugs do checkout" — múltiplos problemas

✅ "Fix: botão de submit fica desabilitado após erro de validação"
✅ "Atualizar timeout de sessão de 30min para 60min no config"
✅ "Corrigir cor do hover no botão primário (cinza em vez de azul)"
