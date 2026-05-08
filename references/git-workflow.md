# Git Workflow

Fluxo Git padrão do projeto. Leia antes de qualquer commit.

---

## Estratégia de branches

```
main
└── feat/[epic]-[feature]     ← feature completa
└── fix/[slug]                ← bug fix
└── chore/[slug]              ← manutenção, deps, config
└── feat/quick-[slug]         ← quick tasks
```

**Regras:**
- Nunca commitar direto na `main`
- Uma branch por feature ou fix
- Nome em kebab-case, sem espaços ou caracteres especiais

**Criar branch no início da feature:**
```bash
git checkout main
git pull origin main
git checkout -b feat/[epic]-[feature]
```

**Exemplos:**
```bash
git checkout -b feat/autenticacao-login-email
git checkout -b fix/cart-negative-quantity
git checkout -b chore/update-eslint
```

---

## Checklist de pré-commit

Execute SEMPRE nesta ordem antes de commitar.
Se qualquer um falhar, corrija antes de continuar.

```bash
# 1. Lint — código segue as convenções?
[comando de lint do projeto]

# 2. Build — compila sem erros?
[comando de build do projeto]

# 3. Testes — todos passando?
[comando de testes do projeto]
```

Nunca commitar com lint ou build falhando.

---

## Formato de commit — Conventional Commits

```
<tipo>(<escopo>): <descrição>

[corpo opcional]
```

**Tipos:**

| Tipo | Quando usar |
|------|------------|
| `feat` | Nova feature ou capacidade |
| `fix` | Correção de bug |
| `refactor` | Mudança sem adicionar feature nem corrigir bug |
| `docs` | Documentação apenas |
| `test` | Adicionar ou corrigir testes |
| `style` | Formatação, ponto-e-vírgula (sem mudança de código) |
| `perf` | Melhoria de performance |
| `build` | Build system ou dependências externas |
| `chore` | Manutenção que não modifica src ou testes |

**Escopo:** nome da feature ou módulo em minúsculas.
Exemplos: `auth`, `cart`, `imc`, `dashboard`, `api`

**Descrição:**
- Modo imperativo ("add", não "added" ou "adds")
- Primeira letra minúscula
- Sem ponto no final
- Complete a frase: "Se aplicado, este commit irá _[sua descrição]_"

**Exemplos:**
```
feat(auth): add email validation to login form
fix(cart): prevent negative quantity on item decrement
feat(imc): add BMI calculation API route
refactor(api): extract token refresh logic into service
docs(readme): update installation instructions
chore(deps): update eslint to v9
```

**Breaking changes:**
```
feat(api)!: change authentication endpoint response format

BREAKING CHANGE: login endpoint now returns JWT in body instead of cookie
```

---

## Sequência de commit + push

Execute após cada task concluída e verificada:

```bash
# 1. Adicione apenas os arquivos desta task
git add path/arquivo1.ts path/arquivo2.ts

# Nunca: git add .  (pode incluir arquivos não relacionados)

# 2. Commit
git commit -m "feat(escopo): descrição da task"

# 3. Push imediato
git push origin feat/[epic]-[feature]
```

**Push imediato após cada commit** — nunca acumule commits sem push.
Isso garante que a versão remota está sempre atualizada e você nunca perde trabalho.

---

## Verificar status antes de commitar

```bash
# Ver o que está staged e o que não está
git status

# Ver as mudanças dos arquivos staged
git diff --staged

# Ver histórico recente
git log --oneline -5
```

---

## Se algo der errado

**Desfazer o último commit (mantém as mudanças):**
```bash
git reset --soft HEAD~1
```

**Desfazer mudanças em um arquivo específico:**
```bash
git checkout -- path/arquivo.ts
```

**Ver o estado de qualquer commit anterior:**
```bash
git log --oneline -10
git show [hash]
```
