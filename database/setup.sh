#!/bin/bash

# TEK Rush Database Setup Script
# This script creates the database and runs all migrations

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

echo "🚀 Setting up TEK Rush database..."
echo "Database: $DB_NAME"
echo "User: $DB_USER"
echo "Host: $DB_HOST:$DB_PORT"
echo ""

# Check if PostgreSQL is running
if ! pg_isready -h $DB_HOST -p $DB_PORT > /dev/null 2>&1; then
    echo "❌ Error: PostgreSQL is not running on $DB_HOST:$DB_PORT"
    exit 1
fi

# Create database if it doesn't exist
echo "📦 Creating database '$DB_NAME' (if it doesn't exist)..."
createdb -h $DB_HOST -p $DB_PORT -U $DB_USER $DB_NAME 2>/dev/null || echo "Database already exists"

# Run migrations in order
echo ""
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
echo " Database setup complete"
echo ""
echo "To verify, run:"
echo "  psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c '\\dt'"
