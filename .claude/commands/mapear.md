---
description: Mapeia um projeto existente antes de começar a trabalhar — documenta stack, arquitetura, convenções e riscos
model: claude-opus-4-5
---

# /mapear — Brownfield Mapping

Use antes de começar a trabalhar em um projeto que já existe e não tem
documentação SDD. Gera os documentos de referência que o fluxo
completo vai usar nas sessões seguintes.

**Não use em projetos novos** — comece com `/ideia` diretamente.

---

## Instrução do usuário

$ARGUMENTS

---

## Passo 1 — Leia o CLAUDE.md se existir

Se existir `CLAUDE.md`, leia antes de começar.
Se não existir, avise o usuário que precisará criar um após o mapeamento.

## Passo 2 — Explore a estrutura

```bash
# Estrutura de diretórios
find . -type f -not -path '*/node_modules/*' -not -path '*/.git/*' | head -80

# Dependências
cat package.json  # Node
cat requirements.txt  # Python
cat Gemfile  # Ruby
cat go.mod  # Go
```

## Passo 3 — Gere os 4 documentos de referência

Salve em `.specs/codebase/`:

---

### STACK.md — tecnologias e dependências

```markdown
# Stack

**Analisado:** [data]

## Core
- Framework: [nome + versão]
- Linguagem: [nome + versão]
- Package manager: [npm/yarn/pnpm/etc]

## Front-end
- UI: [framework + versão]
- Estilização: [abordagem + tools]
- Estado: [biblioteca/padrão]

## Back-end
- API: [estilo + framework]
- Banco: [ORM + sistema]
- Auth: [biblioteca/abordagem]

## Testes
- Unit: [framework]
- Integration: [framework]
- E2E: [framework se existir]

## Serviços externos
- [Categoria]: [serviço]
```

---

### ARCHITECTURE.md — padrões e fluxo de dados

```markdown
# Arquitetura

**Padrão:** [monolito/microserviços/modular/etc]

## Estrutura de alto nível
[Descrição de como os componentes interagem]

## Padrões identificados

### [Nome do padrão]
**Onde:** [localização]
**Por quê:** [o que resolve]
**Exemplo:** [arquivo:linha]

## Fluxo de dados

### [Fluxo crítico — ex: autenticação]
[Mapeamento do fluxo real]

## Organização do código
**Abordagem:** [por feature/por camada/domain-driven]
[Estrutura real de diretórios]
```

---

### CONVENTIONS.md — convenções de código

```markdown
# Convenções

## Nomenclatura
**Arquivos:** [padrão observado] | Exemplos: [nomes reais]
**Funções:** [padrão] | Exemplos: [nomes reais]
**Variáveis:** [padrão] | Exemplos: [nomes reais]
**Constantes:** [padrão] | Exemplos: [nomes reais]

## Organização de imports
[Ordem observada nos arquivos]

## Tratamento de erros
[Padrão observado]

## Comentários
[Quando e como são usados]
```

---

### CONCERNS.md — riscos e dívida técnica

```markdown
# Riscos e Dívida Técnica

**Analisado:** [data]

## Dívida técnica
**[Área]:**
- Problema: [o que é o atalho]
- Arquivos: `path/arquivo.ts`
- Impacto: [o que degrada por causa disso]
- Como resolver: [abordagem]

## Segurança
**[Área]:**
- Risco: [o que pode dar errado]
- Arquivos: `path/arquivo.ts`
- Mitigação atual: [o que existe]
- Recomendação: [o que adicionar]

## Áreas frágeis
**[Componente]:**
- Arquivos: `path/arquivo.ts`
- Por que frágil: [o que faz quebrar]
- Como modificar com segurança: [abordagem]

## Lacunas de testes
**[Área não testada]:**
- O que não está testado: [funcionalidade]
- Risco: [o que pode quebrar sem ser percebido]
```

**Inclua apenas seções com achados reais.
Evidência obrigatória: sempre inclua file paths.
Nunca: opiniões sem evidência.**

---

## Passo 4 — Confirme e oriente

```
✅ Mapeamento concluído!

Documentos gerados em .specs/codebase/:
  ✦ STACK.md       — [N] dependências principais
  ✦ ARCHITECTURE.md — [padrão identificado]
  ✦ CONVENTIONS.md  — [N] convenções documentadas
  ✦ CONCERNS.md    — [N] riscos identificados

Próximos passos:
  1. Revise CONCERNS.md — são os riscos mais importantes
  2. Preencha o CLAUDE.md com as informações reais do projeto
  3. Comece o desenvolvimento: /ideia [descrição da feature]

⚠️  Leia o CONCERNS.md antes de planejar qualquer feature
    que toque nas áreas flagradas.
```
