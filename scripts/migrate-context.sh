#!/bin/bash
# migrate-context.sh - Master skripta za sinhronizaciju
# Koristite je ručno kada želite da prebacite kontekst sa Cloud AI na Local Ollama

set -e  # Stop na prvu grešku

echo "=========================================="
echo "AI Journal Migration Script"
echo "=========================================="
echo ""

CONFIG_DIR="/home/rlendvaj/Documents/Default Project/ai-journal-rotation"
AI_JOURNAL="$CONFIG_DIR/ai-journal"
BACKUP_DIR="$CONFIG_DIR/backups"

# Proverite foldere
CHATGPT_FOLDER="$AI_JOURNAL/chatgpt"
CLAUDE_FOLDER="$AI_JOURNAL/claude-free"
OLLAMA_FOLDER="$AI_JOURNAL/ollama-local"

echo "Configuration:"
echo "  AI Journal: $AI_JOURNAL"
echo "  ChatGPT folder: $CHATGPT_FOLDER"
echo "  Claude folder: $CLAUDE_FOLDER"
echo "  Ollama folder: $OLLAMA_FOLDER"
echo ""

# Proverite da li foldere postoje
if [ ! -d "$AI_JOURNAL" ]; then
    echo "Creating ai-journal directory structure..."
    mkdir -p "$CHATGPT_FOLDER" "$CLAUDE_FOLDER" "$OLLAMA_FOLDER"
    echo "Created directories."
fi

echo ""
echo "Migration steps:"
echo "1. Generate context summary for local model"
echo "2. Create backup of current state"
echo "3. Generate migration report"
echo ""

# Koristite Node.js skriptu ako je dostupna
if command -v node &> /dev/null && [ -f "$CONFIG_DIR/scripts/summarize-for-ollama.js" ]; then
    echo "Step 1: Running context summarization..."
    cd "$CONFIG_DIR"
    node scripts/summarize-for-ollama.js "$CHATGPT_FOLDER" "$OLLAMA_FOLDER/context.md"
else
    echo "Node.js not found, creating basic context file..."
    mkdir -p "$OLLAMA_FOLDER"
    
    # Kreirajte osnovni fajl za Ollama kontekst
    cat > "$OLLAMA_FOLDER/migration-report.md" << EOF
# AI Context Migration Report

## Date
$(date +"%Y-%m-%d %H:%M:%S")

## Source Folders
- ChatGPT: $CHATGPT_FOLDER
- Claude: $CLAUDE_FOLDER  
- Ollama: $OLLAMA_FOLDER

## Status
- Migration prepared manually
- Use copy-to-obsidian.sh to save individual responses
- Local models available via OpenCode/Ollama

## Instructions
1. Review migration-report.md in ollama-local folder
2. Use Obsidian Web Clipper for important interactions
3. Run backup-daily.sh regularly

---

**Local Models Available:**
- Ollama (Llama, Mistral, etc.)
- Local deployment via OpenCode

**Cloud Accounts Ready:**
- ChatGPT (multiple accounts via rotation)
- Claude (besplatne kvote)

EOF
    echo "Created basic migration report."
fi

# Kreirajte backup fajl
echo ""
echo "Step 2: Creating backup..."
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/migration-$TIMESTAMP.txt"

cat > "$BACKUP_FILE" << EOF
# AI Journal Migration Backup
Date: $(date)
Status: Preparing for local model usage

Source folders:
- $CHATGPT_FOLDER
- $CLAUDE_FOLDER

Local folder:
- $OLLAMA_FOLDER

Migration report saved to: migration-report.md in ollama-local/

EOF

echo "Backup created: $BACKUP_FILE"

# Kreirajte dnevni backup
echo ""
echo "Step 3: Creating daily backup..."
"$CONFIG_DIR/scripts/backup-daily.sh"

echo ""
echo "=========================================="
echo "Migration completed!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Open migration-report.md in ollama-local folder"
echo "2. Review and copy important content to Obsidian"
echo "3. Use local models via OpenCode/Ollama"
echo "4. Run backup-daily.sh regularly for ongoing backups"
echo ""
