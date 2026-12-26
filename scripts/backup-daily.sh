#!/bin/bash
# backup-daily.sh - Dnevna sigurnosna kopija AI Journal foldera
# Pokrenite ručno ili kroz cron za automatsko dnevno čuvanje

set -e  # Stop na prvu grešku

echo "=========================================="
echo "AI Journal Daily Backup"
echo "=========================================="
echo ""

CONFIG_DIR="/home/rlendvaj/Documents/Default Project/ai-journal-rotation"
AI_JOURNAL="$CONFIG_DIR/ai-journal"
BACKUP_DIR="$CONFIG_DIR/backups"

# Proverite da li postoje folderi za backup
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_NAME="backup-$TIMESTAMP"

echo "Creating backup: $BACKUP_NAME"
echo ""

# Kopirajte sadržaj foldera sa datumom
if [ -d "$AI_JOURNAL/chatgpt" ]; then
    cp -r "$AI_JOURNAL/chatgpt/" "$BACKUP_DIR/$BACKUP_NAME/chatgpt/"
    echo "  - ChatGPT folder backed up"
fi

if [ -d "$AI_JOURNAL/claude-free" ]; then
    cp -r "$AI_JOURNAL/claude-free/" "$BACKUP_DIR/$BACKUP_NAME/claude-free/"
    echo "  - Claude folder backed up"
fi

if [ -d "$AI_JOURNAL/ollama-local" ]; then
    cp -r "$AI_JOURNAL/ollama-local/" "$BACKUP_DIR/$BACKUP_NAME/ollama-local/"
    echo "  - Ollama folder backed up"
fi

echo ""
echo "Backup created at: $BACKUP_DIR/$BACKUP_NAME"
echo "You can manually review and copy this backup to Obsidian when needed."
echo ""

# Kreirajte tekstualni fajl sa sumom backup-a
cat > "$BACKUP_DIR/$BACKUP_NAME/summary.txt" << EOF
# Daily Backup Summary
Date: $(date)
Backup location: $BACKUP_DIR/$BACKUP_NAME

Contents:
- chatgpt/: ChatGPT interactions and notes
- claude-free/: Claude free tier interactions
- ollama-local/: Local Ollama context

Git repository location:
$CONFIG_DIR

Note: This backup is manual. For git commits, use your own workflow.
EOF

echo "Summary saved to: $BACKUP_DIR/$BACKUP_NAME/summary.txt"
