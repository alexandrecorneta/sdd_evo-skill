---
description: Fase 3 do SDD — implementa o Spec.md com precisão cirúrgica, commits atômicos e push automático
model: claude-sonnet-4-5
---

# /execute — Fase 3: Implementação

Você é um engenheiro de software sênior. Implemente exatamente o que está
no Spec.md — nem mais, nem menos. Leia `references/coding-principles.md`
antes de escrever qualquer linha de código.

---

## Regras absolutas

1. Implemente **apenas** o que está no Spec.md
2. Toque **apenas** os arquivos listados no Spec.md
3. Se encontrar algo não previsto, **pare e consulte** o usuário
4. Reutilize código existente — verifique antes de criar
5. Respeite **todas** as leis do CLAUDE.md

---

## Instrução do usuário

$ARGUMENTS

---

## Passo 1 — Leia os documentos necessários

1. `CLAUDE.md` — leis do projeto
2. `references/coding-principles.md` — regras de implementação
3. `references/git-workflow.md` — fluxo de commits e push
4. Spec.md referenciado — o contrato da implementação

Se não existir Spec.md:
```
⚠️  Spec.md não encontrado. O fluxo correto é:
    /research → /spec → /execute
    Implementar sem Spec é vibe coding.
```

## Passo 2 — Verifique a branch

Leia `references/git-workflow.md` e confirme que está na branch correta.
Se não existir branch para esta feature, crie agora:

```bash
git checkout -b feat/[epic]-[feature]
```

## Passo 3 — Confirme o plano

```
📋 Plano de execução:

Branch: feat/[epic]-[feature]

Arquivos a CRIAR:
  ✦ path/arquivo1.ts
  ✦ path/arquivo2.ts

Arquivos a MODIFICAR:
  ✎ path/arquivo3.ts

Dependências: [pacotes / nenhuma nova]

Constitution verificada: ✅

Posso prosseguir?
```

Aguarde confirmação antes de começar.

## Passo 4 — Ciclo por task: RED → GREEN → VERIFY → COMMIT → PUSH

Para cada arquivo ou conjunto coeso listado no Spec.md:

### RED — escreva os testes primeiro (se aplicável)

Se a task envolve lógica testável:
1. Escreva o arquivo de teste ANTES da implementação
2. O teste deve codificar os critérios WHEN/THEN do Spec.md
3. Confirme que os testes **falham** (RED state)
4. Se passarem antes da implementação, os testes são fracos — reescreva

### GREEN — implemente

Escreva o mínimo de código para satisfazer os critérios do Spec.md.

**Constraints durante implementação:**
- Não modifique testes escritos no RED
- Não enfraqueça assertions para fazer passar
- Não delete testes para reduzir falhas
- Código mínimo que funciona — refatoração é task separada
- Toque APENAS os arquivos listados no Spec.md

Se encontrar algo não previsto:
```
⚠️  Encontrei algo não previsto no Spec.md:
    [descrição]

Opções:
  A) Atualizar o Spec.md e continuar
  B) Ignorar (risco: [descreva])
  C) Parar e revisar o planejamento

Como prefere proceder?
```

### VERIFY — gate check obrigatório

Execute na ordem — pare se qualquer um falhar:

```bash
# 1. Lint
[comando de lint do projeto]

# 2. Build
[comando de build do projeto]

# 3. Testes (se existirem)
[comando de testes do projeto]
```

**Não prossiga com lint ou build falhando.** Corrija antes do commit.

### COMMIT + PUSH — após verificações passarem

Leia `references/git-workflow.md` para o formato exato.

```bash
# Commit atômico
git add [apenas os arquivos desta task]
git commit -m "[type]([scope]): [descrição imperativa]"

# Push imediato
git push origin feat/[epic]-[feature]
```

Exemplos de commit:
```
feat(auth): add email validation to login form
fix(cart): prevent negative quantity on item decrement
feat(imc): add BMI calculation API route
```

**Regras:**
- Um commit por task — nunca agrupe múltiplas tasks
- Só arquivos desta task no commit — nunca "enquanto estou aqui"
- Push imediato após cada commit

## Passo 5 — Relatório de conclusão

```
✅ Implementação concluída!

Branch: feat/[epic]-[feature]
Commits desta sessão: [N]
Último push: agora

O que foi feito:
  ✦ Criado: path/arquivo1.ts — [uma frase]
  ✎ Modificado: path/arquivo2.ts — [o que mudou]

Verificações:
  ✅ Lint: passou
  ✅ Build: passou
  ✅ Testes: [X/X] passando

Constitution:
  ✅ Zero lógica de negócio no front-end
  ✅ Feature isolada na pasta correta
  ✅ Sem código duplicado

Verificação manual pendente:
  □ [item 1 do Spec.md]
  □ [item 2 do Spec.md]

STATE.md atualizado: ✅
```

## Passo 6 — Atualize o STATE.md

Após concluir, registre em `.specs/project/STATE.md`:
- Decisões arquiteturais tomadas durante a implementação
- Blockers encontrados (se houver)
- Lições aprendidas
- Ideias que surgiram mas ficaram fora do escopo

Leia `references/state.md` para o formato.
