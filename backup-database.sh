#!/bin/bash

# Database Backup Script
# Creates a timestamped backup of your projects database

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_DIR="server/backups"
DB_FILE="server/database.sqlite"
BACKUP_FILE="$BACKUP_DIR/database_backup_$TIMESTAMP.sqlite"

# Create backups directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

# Check if database exists
if [ ! -f "$DB_FILE" ]; then
    echo "❌ Database file not found: $DB_FILE"
    exit 1
fi

# Create backup
echo "📦 Creating database backup..."
cp "$DB_FILE" "$BACKUP_FILE"

if [ $? -eq 0 ]; then
    SIZE=$(ls -lh "$BACKUP_FILE" | awk '{print $5}')
    echo "✅ Backup created successfully!"
    echo "📁 Location: $BACKUP_FILE"
    echo "📊 Size: $SIZE"
    echo ""
    
    # Count projects in database
    if command -v sqlite3 &> /dev/null; then
        COUNT=$(sqlite3 "$DB_FILE" "SELECT COUNT(*) FROM projects;" 2>/dev/null)
        echo "📝 Projects backed up: $COUNT"
    fi
    
    # List recent backups
    echo ""
    echo "📋 Recent backups:"
    ls -lht "$BACKUP_DIR" | head -6
    
    # Cleanup old backups (keep last 10)
    BACKUP_COUNT=$(ls -1 "$BACKUP_DIR" | wc -l)
    if [ $BACKUP_COUNT -gt 10 ]; then
        echo ""
        echo "🧹 Cleaning up old backups (keeping last 10)..."
        ls -t "$BACKUP_DIR"/*.sqlite | tail -n +11 | xargs rm -f
        echo "✅ Cleanup complete"
    fi
else
    echo "❌ Backup failed!"
    exit 1
fi

echo ""
echo "💡 To restore a backup:"
echo "   cp $BACKUP_FILE $DB_FILE"
