# sdd-workflow — instalação para Windows PowerShell
# Uso: irm https://raw.githubusercontent.com/alexandrecorneta/sdd_evo-skill/main/install.ps1 | iex

$ErrorActionPreference = "Stop"

$REPO = "https://github.com/alexandrecorneta/sdd_evo-skill"
$TEMP_DIR = ".sdd-temp-install"

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "  sdd-workflow — Spec-Driven Development" -ForegroundColor Cyan
Write-Host "  Instalando em: $(Get-Location)" -ForegroundColor Gray
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""

# Verifica Git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Write-Host "✗ Git não encontrado. Instale em: https://git-scm.com" -ForegroundColor Red
  exit 1
}

# Avisa se Claude Code não estiver instalado
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
  Write-Host "⚠  Claude Code não detectado." -ForegroundColor Yellow
  Write-Host "   Instale em: https://docs.anthropic.com/en/docs/claude-code" -ForegroundColor Yellow
  Write-Host ""
}

# Remove temp anterior
if (Test-Path $TEMP_DIR) { Remove-Item -Recurse -Force $TEMP_DIR }

# Clona o repositório
Write-Host "→ Baixando sdd-workflow..." -ForegroundColor Gray
git clone --depth 1 $REPO $TEMP_DIR 2>$null

# Cria estrutura de pastas
Write-Host "→ Criando estrutura de pastas..." -ForegroundColor Gray
$folders = @(
  ".claude\skills\ideia",
  ".claude\commands",
  "references",
  ".specs\project",
  ".specs\quick"
)
foreach ($folder in $folders) {
  New-Item -ItemType Directory -Force -Path $folder | Out-Null
}

# Copia arquivos
Write-Host "→ Copiando arquivos..." -ForegroundColor Gray

$files = @(
  @{ Src = ".claude\skills\ideia\SKILL.md"; Dst = ".claude\skills\ideia\SKILL.md" },
  @{ Src = ".claude\commands\research.md";  Dst = ".claude\commands\research.md" },
  @{ Src = ".claude\commands\spec.md";      Dst = ".claude\commands\spec.md" },
  @{ Src = ".claude\commands\execute.md";   Dst = ".claude\commands\execute.md" },
  @{ Src = ".claude\commands\quick.md";     Dst = ".claude\commands\quick.md" },
  @{ Src = ".claude\commands\mapear.md";    Dst = ".claude\commands\mapear.md" },
  @{ Src = ".claude\commands\pausar.md";    Dst = ".claude\commands\pausar.md" },
  @{ Src = "references\coding-principles.md"; Dst = "references\coding-principles.md" },
  @{ Src = "references\git-workflow.md";    Dst = "references\git-workflow.md" },
  @{ Src = "references\state.md";           Dst = "references\state.md" },
  @{ Src = "references\validate.md";        Dst = "references\validate.md" },
  @{ Src = "references\quick-mode.md";      Dst = "references\quick-mode.md" }
)

foreach ($file in $files) {
  Copy-Item -Path "$TEMP_DIR\$($file.Src)" -Destination $file.Dst -Force
}

# CLAUDE.md — só copia se não existir
if (-not (Test-Path "CLAUDE.md")) {
  Copy-Item -Path "$TEMP_DIR\CLAUDE.md" -Destination "CLAUDE.md"
  Write-Host "  ✓ CLAUDE.md criado" -ForegroundColor Green
} else {
  Write-Host "  ⚠  CLAUDE.md já existe — mantido sem alteração" -ForegroundColor Yellow
}

# Cria STATE.md inicial
if (-not (Test-Path ".specs\project\STATE.md")) {
  @"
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
"@ | Out-File -FilePath ".specs\project\STATE.md" -Encoding UTF8
}

# Adiciona ao .gitignore se existir
if (Test-Path ".gitignore") {
  $gitignore = Get-Content ".gitignore" -Raw
  if ($gitignore -notmatch "\.sdd-temp") {
    Add-Content ".gitignore" "`n# SDD workflow`n.sdd-temp*"
  }
}

# Remove temp
Remove-Item -Recurse -Force $TEMP_DIR

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "  ✓ Instalação concluída!" -ForegroundColor Green
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""
Write-Host "Próximos passos:" -ForegroundColor White
Write-Host ""
Write-Host "  1. Preencha o CLAUDE.md com as informações do seu projeto"
Write-Host "     → Substitua todos os campos [entre colchetes]"
Write-Host "     → Mais importante: Stack e Estrutura de pastas"
Write-Host ""
Write-Host "  2. Abra o Claude Code:"
Write-Host "     → claude"
Write-Host ""
Write-Host "  3. Verifique os comandos digitando / no Claude Code"
Write-Host "     → Você deve ver: ideia, research, spec, execute, quick, mapear, pausar"
Write-Host ""
Write-Host "  4. Comece com sua primeira ideia:"
Write-Host "     → /ideia [descreva sua feature em linguagem natural]"
Write-Host ""
