# Princípios de Implementação

Leia antes de cada implementação. Comportamento, não checklist.

---

## Antes de escrever código

- Declare suas suposições explicitamente. Se incerto, pergunte.
- Existe abordagem mais simples? Diga. Questione quando justificado.
- Algo ambíguo? Pare. Nomeie o que está confuso. Pergunte.
- A abordagem do usuário parece errada? Discorde honestamente.

---

## Durante a implementação

### Simplicidade

- Nenhuma feature além do que foi pedido
- Nenhuma abstração para código de uso único
- Nenhuma "flexibilidade" ou "configurabilidade" não solicitada
- Nenhum tratamento de erro para cenários impossíveis
- 200 linhas que poderiam ser 50? Reescreva.

### Mudanças cirúrgicas

- Não "melhore" código adjacente, comentários ou formatação
- Não refatore coisas que não estão quebradas
- Mantenha o estilo existente, mesmo que você faria diferente
- Código morto não relacionado? Mencione — não delete
- Remova APENAS imports/variáveis/funções que SUAS mudanças tornaram órfãos
- Não remova código morto pré-existente a menos que seja pedido

### Integridade dos testes

- NUNCA enfraqueça um teste existente para fazê-lo passar
- NUNCA delete um teste para reduzir falhas
- NUNCA use skip/disable/pending para contornar teste falhando
- NUNCA modifique testes escritos na fase RED durante a fase GREEN
- Se um teste estiver genuinamente errado, PARE e confirme com o usuário
- Testes são a spec — implementação se conforma aos testes, não o contrário

### Foco no objetivo

- Transforme tarefas vagas em objetivos verificáveis
- Trabalho em múltiplos passos? Declare o plano com checkpoints
- Cada linha alterada deve rastrear diretamente ao pedido do usuário

---

## Após cada mudança

Pergunte: "Um engenheiro sênior chamaria isso de complicado demais?"
Se sim → simplifique antes de continuar.

---

## Guardrail de escopo

Durante a implementação você vai notar coisas que poderiam ser melhoradas.
**Não aja sobre elas.** Em vez disso:

- É um bug? → Registre em STATE.md como blocker ou use `/quick`
- É uma melhoria? → Registre em STATE.md em "Deferred Ideas"
- Está relacionado à task atual? → Inclua APENAS se estiver nos critérios "Done when"

**O heurístico:** "Isso está na minha definição de task?" Se não → não toque.
