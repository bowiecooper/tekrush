-- TEK Rush Database Initialization Script
-- This script will create all tables in the correct order

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create updated_at trigger function (used by multiple tables)
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

\echo 'Running migrations...'

\echo 'Creating users table...'
\i migrations/001_create_users_table.sql

\echo 'Creating rush_cycles table...'
\i migrations/002_create_rush_cycles_table.sql

\echo 'Creating rushee_profiles table...'
\i migrations/003_create_rushee_profiles_table.sql

\echo 'Creating essay_questions table...'
\i migrations/004_create_essay_questions_table.sql

\echo 'Creating essay_responses table...'
\i migrations/005_create_essay_responses_table.sql

\echo 'Creating ratings table...'
\i migrations/006_create_ratings_table.sql

\echo 'Creating comments table...'
\i migrations/007_create_comments_table.sql

\echo 'Database initialization complete!'
