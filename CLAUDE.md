# CLAUDE.md — Constitution do Projeto

> **Este documento é a lei deste projeto.**
> Leia-o completamente antes de qualquer ação.
> Cada regra é não-negociável. Se precisar violar uma regra,
> pare imediatamente e consulte o usuário antes de prosseguir.
> Nenhuma exceção sem aprovação explícita.

---

## 1. Identidade do Projeto

**Nome:** [Nome do projeto]
**Objetivo:** [O que este produto faz — máximo 2 frases]
**Público-alvo:** [Para quem é]
**Estágio atual:** [MVP / Beta / Produção]

---

## 2. Stack Tecnológica

> Tecnologias autorizadas. Não introduza nenhuma lib sem aprovação.
> Antes de instalar qualquer pacote: liste, justifique, aguarde confirmação.

| Camada | Tecnologia | Versão |
|--------|------------|--------|
| Front-end | [ex: Next.js] | [ex: 14.x] |
| Estilização | [ex: TailwindCSS] | [ex: 3.x] |
| Back-end | [ex: Next.js API Routes] | — |
| Banco de dados | [ex: PostgreSQL via Supabase] | — |
| Autenticação | [ex: Supabase Auth] | — |
| Deploy | [ex: Vercel] | — |
| Linguagem | [ex: TypeScript] | [ex: 5.x] |

---

## 3. Leis de Arquitetura

### Lei 1 — Thin Client / Fat Server

**Por quê:** tudo no front-end pode ser acessado com dois cliques no navegador.
O back-end é o único ambiente seguro para lógica crítica.

**O front-end NUNCA contém:**
- Lógica de negócio de qualquer tipo
- Regras de autorização ou permissão
- Chaves de API, tokens ou secrets
- Validações críticas de segurança
- Consultas diretas ao banco

**O front-end APENAS:**
- Captura intenções do usuário
- Chama endpoints do back-end e exibe o retorno
- Valida UX superficial (campo obrigatório, formato)

### Lei 2 — Isolamento por Comportamento

**Por quê:** responsabilidades misturadas causam o "efeito cobertor" —
você arruma uma coisa e quebra outra.

```
src/
├── app/
│   └── [pagina]/
│       ├── [comportamento-1]/    ← isolado
│       └── [comportamento-2]/    ← isolado
├── components/ui/                ← componentes reutilizáveis
├── services/                     ← lógica de negócio (server-side)
├── lib/                          ← utilitários
└── types/                        ← TypeScript types
```

### Lei 3 — Zero Duplicação

**Por quê:** código duplicado significa manutenção duplicada.
Com o tempo as cópias divergem e o projeto vira um caos.

Antes de criar qualquer componente ou função:
verifique se já existe → se existir, importe → nunca recrie.

### Lei 4 — Modularidade Forçada

**Por quê:** arquivos grandes com múltiplas responsabilidades são o principal
motivo de a IA quebrar uma coisa ao arrumar outra.

- Máximo de **uma responsabilidade por arquivo**
- Funções com **no máximo 50 linhas**
- Se um arquivo está crescendo demais → quebre em menores

---

## 4. Convenções de Código

| Contexto | Padrão | Exemplo |
|----------|--------|---------|
| Componentes React | PascalCase | `UserProfile.tsx` |
| Funções e variáveis | camelCase | `getUserById` |
| Arquivos de utilitário | kebab-case | `format-date.ts` |
| Constantes globais | SCREAMING_SNAKE_CASE | `MAX_RETRY_COUNT` |
| Pastas | kebab-case | `user-profile/` |
| Tabelas do banco | snake_case | `user_profiles` |

**Comentários:** comente apenas o *porquê* de uma decisão não-óbvia.
O código deve ser autoexplicativo.

---

## 5. Git e Colaboração

**Estratégia de branches:** feature branches — nunca direto na main.

```
main
└── feat/[epic]-[feature]
└── fix/[slug]
└── chore/[slug]
```

**Após cada task concluída e verificada:**
1. Lint → 2. Build → 3. Testes → 4. Commit → 5. Push

**Formato de commit:** Conventional Commits
```
feat(escopo): descrição imperativa em minúsculas
```

**Regras:**
- Nunca commitar com lint ou build falhando
- Push imediato após cada commit — nunca acumule
- Um commit por task — nunca agrupe
- Apenas arquivos da task no commit — nunca "enquanto estou aqui"

Detalhes completos: `references/git-workflow.md`

---

## 6. Leis de Comportamento do Agente

### Antes de qualquer ação:
1. Leia este CLAUDE.md completamente
2. Confirme que existe especificação aprovada para o que foi pedido
3. Verifique que nenhuma lei será violada

### Durante implementação:
1. Toque **apenas** os arquivos listados no Spec.md ativo
2. Reutilize código existente — verifique antes de criar
3. Mantenha isolamento por comportamento
4. Siga as convenções sem exceção

### Quando encontrar algo não previsto:
- **Pare imediatamente**
- Descreva o que encontrou
- Apresente as opções disponíveis
- **Aguarde decisão do usuário**
- Nunca tome decisão arquitetural sozinho

### Proibições absolutas:
- Lógica de negócio no front-end
- Chaves ou secrets em arquivos client-side
- Recriar código que já existe
- Modificar arquivos fora do Spec.md ativo
- Instalar dependências sem aprovação
- Over-engineering: complicar o que pode ser simples
- Commitar com lint ou build falhando

---

## 7. Controle de Contexto

Nunca ultrapasse **50% da janela de contexto** por sessão.
Se passar disso: `/pausar` → `/clear` → retome na próxima sessão.

**Limites por arquivo:**

| Arquivo | Máximo | Alerta |
|---------|--------|--------|
| STATE.md | 10k tokens | >7k: limpar |
| Spec.md | 5k tokens | >4k: dividir |
| PRD.md | 4k tokens | >3k: dividir |
| epic.md | 2k tokens | >1.6k: limpar |

---

## 8. Workflow SDD — O Único Processo Autorizado

```
PROJETO EXISTENTE SEM DOCS → /mapear primeiro

NOVA FEATURE:
  /ideia "descrição"     → epic.md + PRD.md (rascunho) → revisar → /clear
  /research @PRD.md      → PRD.md completo              → revisar → /clear
  /spec @PRD.md          → Spec.md                      → aprovar → /clear
  /execute @Spec.md      → código + commit + push       → verificar

TAREFA PEQUENA (≤3 arquivos):
  /quick "descrição"     → implementação direta → commit + push

FIM DE SESSÃO:
  /pausar                → salva HANDOFF.md + atualiza STATE.md

RETOMADA:
  /pausar resumir        → carrega contexto da sessão anterior
```

---

## 9. Padrões de Segurança

- **Secrets:** toda chave em `.env.local` — nunca commitado
- **Validação dupla:** client (UX) + server (segurança)
- **Autorização:** toda rota de API verifica sessão antes de processar
- **SQL:** sempre queries parametrizadas — nunca interpolação de string
- **Logs:** nunca logar senhas, tokens ou dados pessoais

---

## 10. Referências do Projeto

| Documento | Localização | Quando consultar |
|-----------|-------------|-----------------|
| Princípios de implementação | `references/coding-principles.md` | Antes de implementar |
| Git workflow | `references/git-workflow.md` | Antes de commitar |
| Memória entre sessões | `references/state.md` | Ao pausar ou retomar |
| Validação e UAT | `references/validate.md` | Após concluir feature |
| Quick mode | `references/quick-mode.md` | Para tarefas pequenas |
| Design system | `docs/design-system.md` | Ao criar componentes visuais |
| Decisões técnicas | `docs/decisions/` | Ao questionar escolha passada |
