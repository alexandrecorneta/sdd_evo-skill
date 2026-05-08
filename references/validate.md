# Validação e UAT

Verificação pós-implementação de uma feature completa.
Não é uma fase separada — é executada dentro do `/execute`
quando todas as tasks da feature estão concluídas.

**Quando rodar:** após todas as tasks do Spec.md estarem concluídas.
**UAT interativo:** apenas para features com comportamento visual complexo.

---

## Processo

### 1. Verifique tasks concluídas

Confirme que todas as tasks do Spec.md estão marcadas como concluídas.
Se alguma estiver bloqueada ou parcial, resolva antes de validar.

### 2. Verifique critérios WHEN/THEN

Para cada cenário do Spec.md:

```
Caminho feliz:
  QUANDO [X] ENTÃO sistema SHALL [Y] → [PASSOU/FALHOU]
  QUANDO [X] ENTÃO sistema SHALL [Z] → [PASSOU/FALHOU]

Edge cases:
  QUANDO [cenário] ENTÃO [comportamento] → [PASSOU/FALHOU]

Erros:
  QUANDO [erro] ENTÃO [mensagem] → [PASSOU/FALHOU]
```

### 3. Gate check final

Execute o build completo:

```bash
[comando de lint]
[comando de build]
[comando de testes]
```

Resultado esperado: tudo verde. Se não → corrija antes de marcar completo.

**Verificação de integridade dos testes:**
- Contagem de testes antes da feature: [N]
- Contagem após: [M]
- Delta deve ser positivo ou zero — nunca negativo
- Se diminuiu: investigue antes de prosseguir

### 4. UAT interativo (features visuais)

Para features com UI complexa, apresente um teste por vez:

```
Teste [N]: [Nome do teste]

Esperado: [o que deve acontecer — específico e observável]

→ Isso funciona? Descreva o que você vê.
```

Aguarde resposta do usuário:

| Resposta | Interpretação |
|----------|--------------|
| "sim", "passou", "funciona" | ✅ Passou |
| "pular", "não dá pra testar" | ⏭️ Pulado |
| Qualquer outra coisa | ❌ Problema — registre literalmente |

**Severidade dos problemas (nunca pergunte ao usuário):**

| Descrição contém | Severidade inferida |
|-----------------|---------------------|
| crash, erro, exceção, quebrado | Blocker |
| não funciona, errado, faltando | Major |
| lento, estranho, pequeno | Minor |
| cor, fonte, espaçamento, visual | Cosmético |

### 5. Gere planos de correção (se houver problemas)

Para cada problema encontrado:
1. Diagnostique a causa raiz na codebase
2. Crie uma task de correção com: O quê, Onde, Como verificar
3. Apresente ao usuário para aprovação antes de executar

Máximo 3 iterações de diagnóstico por problema. Se não encontrar a causa,
sinalize para investigação humana.

---

## Relatório de validação

```markdown
# Validação — [Nome da Feature]

**Data:** [data]
**Branch:** [nome]
**Spec:** .specs/[epic]/features/[feature]/Spec.md

---

## Tasks

| Task | Status | Observação |
|------|--------|------------|
| T1   | ✅ Done | — |
| T2   | ✅ Done | — |

---

## Cenários WHEN/THEN

| Cenário | Resultado |
|---------|-----------|
| QUANDO [X] ENTÃO [Y] | ✅ PASSOU |
| QUANDO [A] ENTÃO [B] | ❌ FALHOU — [motivo] |

---

## Gate check final

- Lint: ✅ / ❌
- Build: ✅ / ❌
- Testes: [X/Y] passando
- Contagem de testes: [antes] → [depois] (+[delta])

---

## UAT (se realizado)

| # | Teste | Resultado | Detalhe |
|---|-------|-----------|---------|
| 1 | [nome] | ✅ Passou | — |
| 2 | [nome] | ❌ Problema | [resposta literal do usuário] — Severidade: [inferida] |

---

## Planos de correção

### Correção 1: [problema]
- Causa raiz: [o que está errado]
- Task: [definição da correção]
- Prioridade: [Blocker/Major/Minor/Cosmético]

---

## Resumo

**Status geral:** ✅ Pronto | ⚠️ Problemas | ❌ Não pronto

**O que funciona:** [lista]
**Problemas encontrados:** [lista com como corrigir]
**Próximos passos:** [ação]
```
