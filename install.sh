#!/bin/bash
# ============================================================================
# Universal Agent Instructions Installer
# ============================================================================
# One set of instructions → every AI coding agent you use.
#
#   bash install.sh all             # Claude Code + Codex + Antigravity
#   bash install.sh claude          # Claude Code only
#   bash install.sh codex           # Codex CLI only
#   bash install.sh antigravity     # Antigravity only
#   bash install.sh gemini          # (alias for antigravity)
#
# Existing files are BACKED UP with timestamps, never silently overwritten.
# Re-run safely anytime after editing AGENTS.md to push updates everywhere.
# ============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="$SCRIPT_DIR/AGENTS.md"
[ -f "$SRC" ] || { echo "ERROR: AGENTS.md not found next to this script."; exit 1; }

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║       UNIVERSAL AGENT INSTRUCTIONS INSTALLER                ║"
echo "║       Claude Code · Codex CLI · Antigravity                 ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# --- Backup + copy helper ---
install_file() {
  local dest="$1" label="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -f "$dest" ]; then
    local bak="$dest.backup.$(date +%Y%m%d-%H%M%S)"
    cp "$dest" "$bak"
    echo "  📋 $label: backed up → $(basename "$bak")"
  fi
  cp "$SRC" "$dest"
  echo "  ✅ $label: installed → $dest"
}

# --- Skills writer ---
write_skills() {
  local skills_dir="$1" label="$2"
  mkdir -p "$skills_dir"/{md,html,frontend-design,data-analysis,pdf,pptx,xlsx,docx}

  cat > "$skills_dir/md/SKILL.md" << 'SKILL_EOF'
# Markdown Skill
- Use clean, hierarchical headings (single H1, then H2/H3)
- Prose over bullet points unless content is genuinely multi-part
- Emphasis sparingly — bold for critical terms, italic for titles
- Table of contents for long documents
- Don't create .md for conversational responses or research summaries
SKILL_EOF

  cat > "$skills_dir/html/SKILL.md" << 'SKILL_EOF'
# HTML Skill
- Put HTML, CSS, and JS in one file unless complexity demands separation
- Semantic HTML5, proper meta tags, title, and viewport
- Import external scripts from CDNs (cdnjs, unpkg, jsdelivr)
- Modern CSS: flexbox, grid, custom properties
- Visually stunning by default — rich aesthetics, smooth animations
- Mobile-responsive, accessible (focus states, contrast)
SKILL_EOF

  cat > "$skills_dir/frontend-design/SKILL.md" << 'SKILL_EOF'
# Frontend Design Skill
- Never use raw CSS color names — curated HSL/hex palettes via custom properties
- Import from Google Fonts: Inter, Roboto, Outfit, Plus Jakarta Sans, Space Grotesk
- Base 16px, scale ratio 1.25–1.333, line-height 1.5 body / 1.2 headings
- Spacing scale: 4, 8, 12, 16, 24, 32, 48, 64, 96
- Transitions 150–300ms ease-out for hover/focus; keyframes for entrances
- Rounded corners (8–16px cards, 6–8px buttons), layered box-shadows
- Glassmorphism: backdrop-filter blur + semi-transparent backgrounds
- Responsive, dark-mode-ready, premium feel by default
SKILL_EOF

  cat > "$skills_dir/data-analysis/SKILL.md" << 'SKILL_EOF'
# Data Analysis Skill
- Understand data structure before writing code
- Handle missing values, encoding issues, edge cases
- Appropriate chart types: bar for comparison, line for trends, scatter for correlation
- Label axes, include legends, clear titles, colorblind-friendly palettes
- Interactive HTML visualizations when data benefits from exploration
- Don't dump raw data without interpretation
SKILL_EOF

  cat > "$skills_dir/pdf/SKILL.md" << 'SKILL_EOF'
# PDF Skill
- Create with reportlab or fpdf2 (not pypdf)
- Fill forms with PyPDF2 or pdfrw
- HTML-to-PDF via weasyprint or pdfkit
- 1-inch margins, page numbers for multi-page, set document metadata
SKILL_EOF

  cat > "$skills_dir/pptx/SKILL.md" << 'SKILL_EOF'
# Presentation Skill
- Use python-pptx, widescreen 16:9 (13.333" x 7.5")
- Consistent color scheme, limit text per slide, prefer visuals
- Titles 36–44pt, body 18–24pt, captions 14–16pt
- Structure: title slide → agenda → one idea per slide → summary
SKILL_EOF

  cat > "$skills_dir/xlsx/SKILL.md" << 'SKILL_EOF'
# Spreadsheet Skill
- Use openpyxl for .xlsx
- Set column widths, number formatting, conditional formatting
- Freeze header rows for large datasets
- Headers: bold, background color, borders. Right-align numbers, left-align text
- Don't merge cells excessively — breaks sorting and filtering
SKILL_EOF

  cat > "$skills_dir/docx/SKILL.md" << 'SKILL_EOF'
# Word Document Skill
- Use python-docx with built-in styles (Heading 1, Heading 2, Normal)
- Calibri 11pt body, 1-inch margins, page numbers for multi-page
- Only create .docx when user explicitly wants Word — prefer markdown otherwise
SKILL_EOF

  echo "  ✅ $label: 8 skill files installed → $skills_dir/"
}

# --- Platform installers ---
install_claude() {
  install_file "$HOME/.claude/CLAUDE.md" "Claude Code"
  write_skills "$HOME/.claude/skills" "Claude Code skills"
}

install_codex() {
  install_file "$HOME/.codex/AGENTS.md" "Codex CLI"
  write_skills "$HOME/.codex/skills" "Codex CLI skills"
}

install_antigravity() {
  install_file "$HOME/.gemini/GEMINI.md" "Antigravity"
  write_skills "$HOME/.gemini/skills" "Antigravity skills"
}

# --- Parse target ---
targets="${1:-all}"

case "$targets" in
  claude)       install_claude ;;
  codex)        install_codex ;;
  antigravity)  install_antigravity ;;
  gemini)       install_antigravity ;;
  all)
    install_claude
    echo ""
    install_codex
    echo ""
    install_antigravity
    ;;
  *)
    echo "Unknown target: $targets"
    echo "Usage: bash install.sh [all | claude | codex | antigravity | gemini]"
    exit 1
    ;;
esac

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                     SETUP COMPLETE ✨                       ║"
echo "╠══════════════════════════════════════════════════════════════╣"
echo "║                                                            ║"
echo "║  Instructions + skills installed for: $targets"
echo "║                                                            ║"
echo "║  Files installed:                                          ║"
echo "║    Claude Code  → ~/.claude/CLAUDE.md + skills/            ║"
echo "║    Codex CLI    → ~/.codex/AGENTS.md  + skills/            ║"
echo "║    Antigravity  → ~/.gemini/GEMINI.md + skills/            ║"
echo "║                                                            ║"
echo "║  Start a new session in each tool to pick up changes.      ║"
echo "║                                                            ║"
echo "║  To customize: edit AGENTS.md, then re-run install.sh      ║"
echo "║  Per-project: drop AGENTS.md (or CLAUDE.md) in repo root   ║"
echo "║                                                            ║"
echo "║  To undo:                                                  ║"
echo "║    rm ~/.claude/CLAUDE.md ~/.codex/AGENTS.md               ║"
echo "║    rm ~/.gemini/GEMINI.md                                  ║"
echo "║    rm -rf ~/.claude/skills ~/.codex/skills ~/.gemini/skills ║"
echo "║    (or restore from .backup.* files)                       ║"
echo "║                                                            ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
