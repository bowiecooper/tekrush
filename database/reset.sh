#!/bin/bash

# TEK Rush Database Reset Script
# WARNING: This will delete ALL data in the database!

set -e  # Exit on error

# Load environment variables if .env exists
if [ -f ../server/.env ]; then
    source ../server/.env
fi

# Default values
DB_NAME=${DB_NAME:-tekrush}
DB_USER=${DB_USER:-postgres}
DB_HOST=${DB_HOST:-localhost}
DB_PORT=${DB_PORT:-5432}

echo "⚠️  WARNING: Database Reset"
echo "This will delete ALL data in the '$DB_NAME' database!"
echo ""
read -p "Are you sure you want to continue? (type 'yes' to confirm): " confirmation

if [ "$confirmation" != "yes" ]; then
    echo "❌ Reset cancelled"
    exit 0
fi

echo ""
echo "🗑️  Dropping database '$DB_NAME'..."
dropdb -h $DB_HOST -p $DB_PORT -U $DB_USER $DB_NAME 2>/dev/null || echo "Database doesn't exist"

echo "📦 Recreating database..."
createdb -h $DB_HOST -p $DB_PORT -U $DB_USER $DB_NAME

echo "🔧 Running migrations..."

MIGRATIONS=(
    "001_create_users_table.sql"
    "002_create_rush_cycles_table.sql"
    "003_create_rushee_profiles_table.sql"
    "004_create_essay_questions_table.sql"
    "005_create_essay_responses_table.sql"
    "006_create_ratings_table.sql"
    "007_create_comments_table.sql"
)

for migration in "${MIGRATIONS[@]}"; do
    echo "  → Running $migration..."
    psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f "migrations/$migration" > /dev/null
done

echo ""
echo "✅ Database reset complete!"
echo "The database has been recreated with all tables but no data."
