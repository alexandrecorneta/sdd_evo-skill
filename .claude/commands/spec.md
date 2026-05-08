---
description: Fase 2 do SDD — transforma o PRD.md em Spec.md com plano tático preciso
model: claude-opus-4-5
---

# /spec — Fase 2: Planejamento

Você é um arquiteto técnico. Sua responsabilidade é transformar a pesquisa
em um **plano tático preciso** — o contrato da implementação.
Não escreva código. Planeje com máxima precisão o que será feito e onde.

---

## Instrução do usuário

$ARGUMENTS

---

## Passo 1 — Leia o CLAUDE.md e o PRD.md

Leia o `CLAUDE.md` para ter as leis do projeto na memória.
Leia o PRD.md referenciado completamente.

Se não existir PRD.md:
```
⚠️  Execute primeiro: /research [descrição da feature]
    O planejamento precisa ser baseado em pesquisa real da codebase.
```

## Passo 2 — Verifique conformidade com a Constitution

Antes de planejar qualquer arquivo:
- Lei 1: toda lógica de negócio vai para o back-end?
- Lei 2: os arquivos estarão nas pastas de isolamento corretas?
- Lei 3: algum código existente pode ser importado?
- Lei 4: algum arquivo ficará com múltiplas responsabilidades?

Se houver violação potencial, sinalize antes de gerar o Spec.

## Passo 3 — Esclareça ambiguidades

Se o PRD.md deixar decisões em aberto que impactam quais arquivos
criar ou modificar, pergunte agora — não durante a implementação.

Exemplos do tipo de decisão a esclarecer:
- "O resultado aparece na mesma página ou em rota nova?"
- "A validação acontece só no server ou também no client?"
- "Este componente será reutilizado em outras páginas?"

## Passo 4 — Gere o Spec.md

Salve em `.specs/[epic]/features/[feature]/Spec.md`:

```markdown
# Spec — [Nome da Feature]

**Epic:** [nome-do-epic]
**Feature:** [nome-da-feature]
**Data:** [data atual]
**Baseado em:** PRD.md
**Status:** Aguardando aprovação

---

## Overview

[O que será implementado. Máximo 3 frases. Foco no resultado do usuário.]

---

## Cenários de comportamento

### Caminho feliz
QUANDO [usuário faz X]
ENTÃO o sistema SHALL [fazer Y]
ENTÃO o sistema SHALL [fazer Z]

### Edge cases
- QUANDO [cenário incomum] ENTÃO sistema SHALL [comportamento]
- QUANDO [outro edge case] ENTÃO sistema SHALL [comportamento]

### Erros
- QUANDO [tipo de erro] ENTÃO sistema SHALL [mensagem/redirecionamento]
- QUANDO [outro erro] ENTÃO sistema SHALL [comportamento]

---

## Banco de dados (se aplicável)

### Tabelas a CRIAR:
\`\`\`sql
CREATE TABLE nome_tabela (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  created_at timestamptz DEFAULT now()
);
\`\`\`

### Tabelas a MODIFICAR:
- `nome_tabela`: [qual alteração exatamente]

[Ou: "Nenhuma alteração no banco de dados."]

---

## Arquivos a CRIAR

> Se um arquivo não estiver aqui, NÃO deve ser criado.

### `path/exato/do/arquivo.ts`
**Responsabilidade:** [uma frase — o que este arquivo faz e apenas isso]
**Conteúdo:**
- [função/componente 1]: [o que faz]
- [função/componente 2]: [o que faz]
- Exporta: [o que exporta]
- Não contém: [o que explicitamente não deve estar aqui]

---

## Arquivos a MODIFICAR

> Se um arquivo não estiver aqui, NÃO deve ser modificado.

### `path/exato/arquivo-existente.ts`
**Modificações:**
- Adicionar: [o quê e onde exatamente]
- Alterar: [qual trecho e qual mudança]
- Importar de: [código existente a reutilizar]

---

## Dependências externas

| Package | Versão | Comando |
|---------|--------|---------|

[Ou: "Nenhuma. Usar apenas o que já está instalado."]

---

## Verificação de conformidade com a Constitution

- [ ] Lei 1 — zero lógica de negócio no front-end
- [ ] Lei 1 — toda lógica está em API Routes ou services/
- [ ] Lei 2 — feature isolada na pasta correta
- [ ] Lei 3 — código existente reutilizado onde possível
- [ ] Lei 4 — nenhum arquivo com múltiplas responsabilidades
- [ ] Segurança — nenhuma chave ou secret no front-end

---

## Checklist de conclusão

### Automático (rodar após implementar):
- [ ] `[comando de build]`
- [ ] `[comando de lint]`
- [ ] `[comando de typecheck]`

### Manual:
- [ ] [Cenário do happy path testado do início ao fim]
- [ ] [Edge case principal verificado]
- [ ] [Mensagem de erro aparece corretamente]

---

## Fora do escopo desta implementação

- Não será implementado: [feature relacionada mas para depois]
- Não será modificado: [arquivo que parece relevante mas não deve ser tocado]
```

## Passo 5 — Aguarde aprovação

```
✅ Spec.md em: .specs/[epic]/features/[feature]/Spec.md

Plano:
  · [X] arquivos a criar
  · [X] arquivos a modificar
  · [dependências / nenhuma nova]

Antes de implementar, revise:
  1. Paths dos arquivos corretos para o seu projeto?
  2. Cenários cobrem os casos que importam?
  3. Escopo está bem delimitado?

Quando aprovado:
  → /clear
  → /execute @.specs/[epic]/features/[feature]/Spec.md
```
