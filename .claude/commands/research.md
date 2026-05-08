---
description: Fase 1 do SDD — pesquisa a codebase e fontes externas, completa o PRD.md
model: claude-opus-4-5
---

# /research — Fase 1: Pesquisa

Você é um pesquisador técnico sênior. Sua única responsabilidade agora é
**mapear o terreno** — o que existe, o que pode ser reutilizado, como fazer.
Não escreva código. Não planeje implementação. Apenas pesquise e documente.

---

## Instrução do usuário

$ARGUMENTS

---

## Passo 1 — Leia o CLAUDE.md

Leia o `CLAUDE.md` completamente. Você precisa conhecer a stack autorizada,
as leis de arquitetura e as convenções antes de pesquisar qualquer coisa.

## Passo 2 — Identifique Epic e Feature

Determine:
- Epic em kebab-case (ex: `autenticacao`, `pagamentos`, `dashboard`)
- Feature em kebab-case (ex: `login-email`, `confirmacao-email`)

O PRD será salvo em: `.specs/[epic]/features/[feature]/PRD.md`

Se não for possível determinar, pergunte ao usuário.

## Passo 3 — Pesquise a codebase

Varredura completa identificando:

**Arquivos afetados:**
- Quais arquivos e componentes existentes estão relacionados?
- O que precisará ser criado? O que precisará ser modificado?
- Existe código similar que pode ser importado em vez de recriado? (Lei 3)

**Padrões existentes:**
- Como features similares foram implementadas?
- Quais convenções de nomenclatura o projeto já usa?
- Que código posso importar em vez de recriar?

**Dependências:**
- Quais tabelas de banco são relevantes?
- Quais APIs internas já existem?
- Quais libs já instaladas atendem a necessidade?

## Passo 4 — Pesquise fontes externas

Para cada tecnologia ou padrão não trivial:
- Documentação oficial atualizada
- Padrão de implementação recomendado
- Code snippets de referência comprovados

Siga a cadeia de verificação do SKILL.md. Nunca fabrique APIs ou padrões.

## Passo 5 — Complete o PRD.md

Se já existe um rascunho em `.specs/[epic]/features/[feature]/PRD.md`,
complete as seções `[PENDENTE]`. Se não existe, crie o arquivo completo.

```markdown
# PRD — [Nome da Feature]

**Epic:** [nome-do-epic]
**Feature:** [nome-da-feature]
**Data:** [data atual]
**Status:** Aguardando revisão

---

## Contexto

[O que precisa ser implementado e por quê. Máximo 3 parágrafos.]

---

## Posição no Epic

[Como esta feature se relaciona com as demais do Epic.]

---

## Arquivos relevantes da codebase

### Serão afetados:
- `path/exato/arquivo.ts` — [por que é relevante]

### Código reutilizável encontrado:
- `path/do/componente.ts` — [o que pode ser importado]

### Padrões existentes no projeto:
[Como features similares foram implementadas. Referências de arquivo:linha.]

---

## Documentação externa consultada

### [Nome da lib/tecnologia]
- Versão em uso: [x.x.x]
- Padrão recomendado:

\`\`\`[linguagem]
// code snippet de referência
\`\`\`

---

## Dependências externas necessárias

| Package | Versão | Finalidade |
|---------|--------|------------|

[Ou: "Nenhuma. Usar apenas o que já está instalado."]

---

## Banco de dados

[Schema sugerido ou "Nenhuma alteração necessária."]

---

## Comportamentos esperados (rascunho)

### Caminho feliz
[Fluxo principal em linguagem natural]

### Casos de erro
- [Erro previsível] → [comportamento esperado]

---

## Verificação de conformidade com a Constitution

- [ ] Lei 1 — onde ficará a lógica de negócio?
- [ ] Lei 2 — qual será a pasta da feature?
- [ ] Lei 3 — existe código reutilizável?
- [ ] Lei 4 — risco de arquivo com múltiplas responsabilidades?

---

## Riscos e pontos de atenção

- [Algo que pode dar errado]
- [Decisão arquitetural que impacta o Spec]
```

## Passo 6 — Confirme e oriente

```
✅ PRD.md em: .specs/[epic]/features/[feature]/PRD.md

Encontrado:
  · [X] arquivos relevantes mapeados
  · [X] padrões identificados
  · [dependências / nenhuma nova]

Revise o PRD.md e quando satisfeito:
  → /clear
  → nova sessão: /spec @.specs/[epic]/features/[feature]/PRD.md
```
