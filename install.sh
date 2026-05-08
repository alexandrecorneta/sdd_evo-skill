#!/bin/bash

# sdd-workflow — instalação para Mac/Linux
# Uso: curl -fsSL https://raw.githubusercontent.com/alexandrecorneta/sdd_evo-skill/main/install.sh | bash

set -e

REPO="https://github.com/alexandrecorneta/sdd_evo-skill"
TEMP_DIR=".sdd-temp-install"
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  sdd-workflow — Spec-Driven Development"
echo "  Instalando na pasta atual: $(pwd)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Verifica pré-requisitos
if ! command -v git &> /dev/null; then
  echo -e "${RED}✗ Git não encontrado. Instale o Git antes de continuar.${NC}"
  exit 1
fi

if ! command -v claude &> /dev/null; then
  echo -e "${YELLOW}⚠  Claude Code não detectado. Instale em: https://docs.anthropic.com/en/docs/claude-code${NC}"
  echo ""
fi

# Remove temp anterior se existir
rm -rf "$TEMP_DIR"

# Clona o repositório
echo "→ Baixando sdd-workflow..."
git clone --depth 1 "$REPO" "$TEMP_DIR" 2>/dev/null

# Cria pastas necessárias
echo "→ Criando estrutura de pastas..."
mkdir -p .claude/skills/ideia
mkdir -p .claude/commands
mkdir -p references
mkdir -p .specs/project
mkdir -p .specs/quick

# Copia os arquivos
echo "→ Copiando arquivos..."

cp "$TEMP_DIR/.claude/skills/ideia/SKILL.md" .claude/skills/ideia/SKILL.md
cp "$TEMP_DIR/.claude/commands/research.md"  .claude/commands/research.md
cp "$TEMP_DIR/.claude/commands/spec.md"      .claude/commands/spec.md
cp "$TEMP_DIR/.claude/commands/execute.md"   .claude/commands/execute.md
cp "$TEMP_DIR/.claude/commands/quick.md"     .claude/commands/quick.md
cp "$TEMP_DIR/.claude/commands/mapear.md"    .claude/commands/mapear.md
cp "$TEMP_DIR/.claude/commands/pausar.md"    .claude/commands/pausar.md

cp "$TEMP_DIR/references/coding-principles.md" references/coding-principles.md
cp "$TEMP_DIR/references/git-workflow.md"      references/git-workflow.md
cp "$TEMP_DIR/references/state.md"             references/state.md
cp "$TEMP_DIR/references/validate.md"          references/validate.md
cp "$TEMP_DIR/references/quick-mode.md"        references/quick-mode.md

# CLAUDE.md — só copia se não existir (não sobrescreve o do projeto)
if [ ! -f "CLAUDE.md" ]; then
  cp "$TEMP_DIR/CLAUDE.md" CLAUDE.md
  echo -e "  ${GREEN}✓${NC} CLAUDE.md criado"
else
  echo -e "  ${YELLOW}⚠${NC}  CLAUDE.md já existe — mantido sem alteração"
fi

# Remove temp
rm -rf "$TEMP_DIR"

# Cria STATE.md inicial se não existir
if [ ! -f ".specs/project/STATE.md" ]; then
  cat > .specs/project/STATE.md << 'EOF'
# State

**Última atualização:** —
**Trabalho atual:** —

---

## Decisões Recentes

_Nenhuma decisão registrada ainda._

---

## Blockers Ativos

_Nenhum blocker ativo._

---

## Lições Aprendidas

_Nenhuma lição registrada ainda._

---

## Quick Tasks Concluídas

| # | Descrição | Data | Commit | Status |
|---|-----------|------|--------|--------|

---

## Ideias Adiadas

_Nenhuma ideia adiada._

---

## Todos

_Nenhum todo pendente._
EOF
fi

# Adiciona ao .gitignore se existir
if [ -f ".gitignore" ]; then
  if ! grep -q ".sdd-temp" .gitignore; then
    echo "" >> .gitignore
    echo "# SDD workflow" >> .gitignore
    echo ".sdd-temp*" >> .gitignore
  fi
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "  ${GREEN}✓ Instalação concluída!${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Próximos passos:"
echo ""
echo "  1. Preencha o CLAUDE.md com as informações do seu projeto"
echo "     → Substitua todos os campos [entre colchetes]"
echo "     → A seção mais importante: Stack e Estrutura de pastas"
echo ""
echo "  2. Abra o Claude Code:"
echo "     → claude"
echo ""
echo "  3. Verifique os comandos digitando / no Claude Code"
echo "     → Você deve ver: ideia, research, spec, execute, quick, mapear, pausar"
echo ""
echo "  4. Comece com sua primeira ideia:"
echo "     → /ideia [descreva sua feature em linguagem natural]"
echo ""
