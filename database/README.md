# TEK Rush Database Documentation

## Quick Start

### Setup Database

1. Make sure PostgreSQL is running
2. Configure your database credentials in `server/.env`
3. Run the setup script:

```bash
cd database
./setup.sh
```

This will:
- Create the `tekrush` database
- Run all migrations in order
- Set up tables, indexes, and constraints

### Load Sample Data (Optional)

For development and testing, you can load sample data:

```bash
psql -d tekrush -f seeds/001_sample_data.sql
```

**Test Account Credentials:**
- Password for all accounts: `password123`
- Manager: `manager1@umich.edu`, `manager2@umich.edu`
- Brothers: `brother1@umich.edu`, `brother2@umich.edu`, `brother3@umich.edu`
- Rushees: `rushee1@umich.edu` through `rushee5@umich.edu`

### Reset Database (Hard Reset)

**WARNING: This deletes ALL data!**

```bash
cd database
./reset.sh
```

## Database Schema

### Tables Overview

1. **users** - Authentication and role management
2. **rush_cycles** - Manage rush periods (Fall 2025, etc.)
3. **rushee_profiles** - Rushee information and application status
4. **essay_questions** - Essay prompts for each cycle
5. **essay_responses** - Rushee essay submissions
6. **ratings** - Brother ratings (1-10 scale)
7. **comments** - Brother feedback and comments

### Key Relationships

```
users
  ├─< rushee_profiles (one user → one profile)
  ├─< ratings (one brother → many ratings)
  └─< comments (one brother → many comments)

rush_cycles
  ├─< rushee_profiles (one cycle → many rushees)
  └─< essay_questions (one cycle → many questions)

rushee_profiles
  ├─< essay_responses (one rushee → many responses)
  ├─< ratings (one rushee → many ratings)
  └─< comments (one rushee → many comments)

essay_questions
  └─< essay_responses (one question → many responses)
```

## Application Status Flow

```
applied → open_rush → closed_rush → (accepted | rejected | withdrawn)
```

- **applied**: Initial application submitted
- **open_rush**: Invited to open rush events
- **closed_rush**: Invited to closed rush (more selective)
- **accepted**: Extended a bid to join
- **rejected**: Not selected
- **withdrawn**: Rushee withdrew application

## Access Control

### Rushee Permissions
- ✅ Read/write own profile
- ✅ Submit essay responses
- ✅ View general TEK information
- ❌ Cannot see ratings, comments, or other rushees

### Brother Permissions
- ✅ View all rushee profiles (name, major, photo)
- ✅ Create/edit own ratings and comments
- ✅ View other brothers' ratings and comments
- ❌ Cannot see essays (manager-only)
- ❌ Cannot delete rushees or manage users

### Manager Permissions
- ✅ All brother permissions
- ✅ View essay responses
- ✅ Manage application status
- ✅ Create/delete users
- ✅ Delete rushee profiles
- ✅ Export data
- ✅ Hard reset between cycles

## Common Queries

### Get all rushees with average ratings

```sql
SELECT
  rp.*,
  u.email,
  COALESCE(AVG(r.score), 0) as average_rating,
  COUNT(DISTINCT r.id) as rating_count,
  COUNT(DISTINCT c.id) as comment_count
FROM rushee_profiles rp
LEFT JOIN users u ON rp.user_id = u.id
LEFT JOIN ratings r ON rp.id = r.rushee_profile_id
LEFT JOIN comments c ON rp.id = c.rushee_profile_id
WHERE rp.rush_cycle_id = 'cycle_id_here'
GROUP BY rp.id, u.email
ORDER BY average_rating DESC;
```

### Get rushee with all details (manager view)

```sql
-- Rushee profile with user info
SELECT rp.*, u.email, u.created_at as account_created
FROM rushee_profiles rp
JOIN users u ON rp.user_id = u.id
WHERE rp.id = 'rushee_profile_id';

-- Essay responses
SELECT er.*, eq.question_text, eq.question_order
FROM essay_responses er
JOIN essay_questions eq ON er.essay_question_id = eq.id
WHERE er.rushee_profile_id = 'rushee_profile_id'
ORDER BY eq.question_order;

-- Ratings with brother info
SELECT r.*, u.email as brother_email
FROM ratings r
JOIN users u ON r.brother_id = u.id
WHERE r.rushee_profile_id = 'rushee_profile_id'
ORDER BY r.created_at DESC;

-- Comments with brother info
SELECT c.*, u.email as brother_email
FROM comments c
JOIN users u ON c.brother_id = u.id
WHERE c.rushee_profile_id = 'rushee_profile_id'
ORDER BY c.created_at DESC;
```

### Get rushees a brother hasn't rated yet

```sql
SELECT rp.*, u.email
FROM rushee_profiles rp
JOIN users u ON rp.user_id = u.id
LEFT JOIN ratings r ON rp.id = r.rushee_profile_id AND r.brother_id = 'brother_id_here'
WHERE rp.rush_cycle_id = 'cycle_id_here'
  AND r.id IS NULL
ORDER BY rp.last_name, rp.first_name;
```

## File Structure

```
database/
├── README.md                    # This file
├── SCHEMA.md                    # Detailed schema documentation
├── init.sql                     # PostgreSQL initialization script
├── setup.sh                     # Setup script (creates DB and runs migrations)
├── reset.sh                     # Reset script (drops and recreates DB)
├── migrations/                  # SQL migration files
│   ├── 001_create_users_table.sql
│   ├── 002_create_rush_cycles_table.sql
│   ├── 003_create_rushee_profiles_table.sql
│   ├── 004_create_essay_questions_table.sql
│   ├── 005_create_essay_responses_table.sql
│   ├── 006_create_ratings_table.sql
│   └── 007_create_comments_table.sql
└── seeds/                       # Sample data for development
    └── 001_sample_data.sql
```

## TypeScript Types

All database models have corresponding TypeScript interfaces in:
- `server/src/types/database.ts`

These types include:
- Database table interfaces
- DTOs (Data Transfer Objects) for API requests
- View models for API responses
- Utility types for role-based access

## Backup and Restore

### Backup

```bash
pg_dump -d tekrush -f backup_$(date +%Y%m%d).sql
```

### Restore

```bash
psql -d tekrush -f backup_20250101.sql
```

## Indexing Strategy

Indexes are created for:
- Foreign keys (for join performance)
- Frequently queried columns (role, status, cycle_id)
- Composite indexes for common multi-column queries

See individual migration files for specific indexes.

## Security Notes

1. **Passwords**: Always use bcrypt with salt (cost factor 10+)
2. **Email Validation**: Enforce @umich.edu at application level
3. **SQL Injection**: Use parameterized queries only
4. **Role Validation**: Check user role before all operations
5. **Essay Privacy**: Never expose essays to non-manager users
6. **Photo Storage**: Validate file types and sizes, sanitize filenames

## Need Help?

- Full schema details: See `SCHEMA.md`
- TypeScript types: See `server/src/types/database.ts`
- Migration files: See `migrations/` directory
