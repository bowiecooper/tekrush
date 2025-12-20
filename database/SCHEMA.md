# TEK Rush Database Schema

## Overview

This database schema supports a rush management system with three user roles: Rushees (applicants), Brothers (reviewers), and Managers (administrators).

## Entity Relationship Diagram

```
users (1) ──────< (many) ratings
  │                         │
  │                         └──> (many) rushee_profiles
  │
  ├──────< (many) comments
  │                         │
  │                         └──> (many) rushee_profiles
  │
  └──< (1) rushee_profiles
           │
           ├──< (many) essay_responses
           │                  │
           │                  └──> (many) essay_questions
           │
           └──> (1) rush_cycles
```

## Tables

### 1. users
Core user authentication and role management for all user types.

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique user identifier |
| email | VARCHAR(255) | UNIQUE, NOT NULL | UMich email (@umich.edu) |
| password_hash | VARCHAR(255) | NOT NULL | Bcrypt hashed password |
| role | VARCHAR(20) | NOT NULL, CHECK (role IN ('rushee', 'brother', 'manager')) | User role |
| is_active | BOOLEAN | DEFAULT true | Account active status |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Account creation timestamp |
| updated_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Last update timestamp |

**Indexes:**
- `idx_users_email` on `email`
- `idx_users_role` on `role`

---

### 2. rush_cycles
Manages different rush periods (e.g., Fall 2025, Winter 2026).

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique cycle identifier |
| name | VARCHAR(100) | NOT NULL | e.g., "Fall 2025" |
| semester | VARCHAR(20) | NOT NULL, CHECK (semester IN ('fall', 'winter')) | Semester type |
| year | INTEGER | NOT NULL | Year (e.g., 2025) |
| start_date | DATE | NOT NULL | Rush cycle start date |
| end_date | DATE | | Rush cycle end date |
| is_active | BOOLEAN | DEFAULT true | Whether this cycle is currently active |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Creation timestamp |

**Indexes:**
- `idx_rush_cycles_active` on `is_active`
- `idx_rush_cycles_year_semester` on `year, semester`

---

### 3. rushee_profiles
Rushee-specific profile information.

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique profile identifier |
| user_id | UUID | FOREIGN KEY → users(id), UNIQUE, NOT NULL | Reference to user account |
| rush_cycle_id | UUID | FOREIGN KEY → rush_cycles(id), NOT NULL | Associated rush cycle |
| first_name | VARCHAR(100) | NOT NULL | First name |
| last_name | VARCHAR(100) | NOT NULL | Last name |
| major | VARCHAR(100) | NOT NULL | Academic major |
| graduation_year | INTEGER | | Expected graduation year |
| phone_number | VARCHAR(20) | | Contact phone number |
| photo_url | VARCHAR(500) | | Path/URL to profile photo |
| application_status | VARCHAR(20) | NOT NULL, DEFAULT 'applied', CHECK (application_status IN ('applied', 'open_rush', 'closed_rush', 'accepted', 'rejected', 'withdrawn')) | Current application status |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Profile creation timestamp |
| updated_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Last update timestamp |

**Indexes:**
- `idx_rushee_profiles_user_id` on `user_id`
- `idx_rushee_profiles_cycle_id` on `rush_cycle_id`
- `idx_rushee_profiles_status` on `application_status`
- `idx_rushee_profiles_cycle_status` on `rush_cycle_id, application_status`

---

### 4. essay_questions
Template questions for rushee applications.

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique question identifier |
| rush_cycle_id | UUID | FOREIGN KEY → rush_cycles(id), NOT NULL | Associated rush cycle |
| question_text | TEXT | NOT NULL | The essay question |
| question_order | INTEGER | NOT NULL | Display order |
| max_words | INTEGER | | Maximum word count (optional) |
| is_required | BOOLEAN | DEFAULT true | Whether response is required |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Creation timestamp |

**Indexes:**
- `idx_essay_questions_cycle_id` on `rush_cycle_id`
- `idx_essay_questions_cycle_order` on `rush_cycle_id, question_order`

---

### 5. essay_responses
Rushee essay submissions (manager-only access).

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique response identifier |
| rushee_profile_id | UUID | FOREIGN KEY → rushee_profiles(id), NOT NULL | Rushee who submitted |
| essay_question_id | UUID | FOREIGN KEY → essay_questions(id), NOT NULL | Question being answered |
| response_text | TEXT | NOT NULL | Essay response content |
| submitted_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Submission timestamp |
| updated_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Last update timestamp |

**Indexes:**
- `idx_essay_responses_profile_id` on `rushee_profile_id`
- `idx_essay_responses_question_id` on `essay_question_id`

**Unique Constraint:**
- `unique_essay_response` on `(rushee_profile_id, essay_question_id)` - one response per question per rushee

---

### 6. ratings
Brother ratings for rushees (numerical scores).

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique rating identifier |
| brother_id | UUID | FOREIGN KEY → users(id), NOT NULL | Brother who rated |
| rushee_profile_id | UUID | FOREIGN KEY → rushee_profiles(id), NOT NULL | Rushee being rated |
| score | INTEGER | NOT NULL, CHECK (score >= 1 AND score <= 10) | Rating score (1-10 scale) |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Rating timestamp |
| updated_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Last update timestamp |

**Indexes:**
- `idx_ratings_brother_id` on `brother_id`
- `idx_ratings_rushee_id` on `rushee_profile_id`
- `idx_ratings_rushee_score` on `rushee_profile_id, score`

**Unique Constraint:**
- `unique_rating_per_brother` on `(brother_id, rushee_profile_id)` - one rating per brother per rushee

---

### 7. comments
Brother comments/feedback on rushees.

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | UUID | PRIMARY KEY, DEFAULT uuid_generate_v4() | Unique comment identifier |
| brother_id | UUID | FOREIGN KEY → users(id), NOT NULL | Brother who commented |
| rushee_profile_id | UUID | FOREIGN KEY → rushee_profiles(id), NOT NULL | Rushee being commented on |
| comment_text | TEXT | NOT NULL | Comment content |
| is_anonymous | BOOLEAN | DEFAULT false | Whether comment is anonymous to other brothers |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Comment timestamp |
| updated_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Last update timestamp |

**Indexes:**
- `idx_comments_brother_id` on `brother_id`
- `idx_comments_rushee_id` on `rushee_profile_id`
- `idx_comments_created_at` on `created_at DESC`

---

## Key Design Decisions

### 1. User Roles
- Single `users` table with `role` column for all user types
- Simplifies authentication and role-based access control
- Rushees get additional data in `rushee_profiles` table

### 2. Rush Cycles
- Separate table for managing different rush periods
- Allows historical data retention
- Easy to query specific cycles or compare across semesters

### 3. Application Status Flow
```
applied → open_rush → closed_rush → (accepted | rejected | withdrawn)
```

### 4. Rating System
- 1-10 integer scale
- One rating per brother per rushee (can be updated)
- Easy to calculate averages and rankings

### 5. Comments
- Multiple comments allowed per brother per rushee
- Optional anonymous flag for sensitive feedback
- Timestamps for chronological ordering

### 6. Photo Storage
- Store file path/URL in database, not binary data
- Actual photos stored in filesystem or cloud storage (S3)
- Better performance and easier to manage

### 7. Soft Deletes
- Use `is_active` flags rather than hard deletes
- Maintains data integrity and audit trail
- Easy to implement "hard reset" by archiving cycles

## Security Considerations

1. **Password Storage**: Use bcrypt with salt for password hashing
2. **Email Validation**: Enforce @umich.edu domain at application level
3. **Role-Based Access Control**:
   - Rushees: Read/write own profile only
   - Brothers: Read all rushee profiles (except essays), write ratings/comments
   - Managers: Full access to all data
4. **Essay Privacy**: Essays only accessible to users with 'manager' role
5. **Photo Upload**: Validate file types, size limits, and sanitize filenames

## Queries to Support

### Common Brother Queries
- Get all rushees in current cycle with average ratings
- Get specific rushee profile with all ratings and comments
- Get all rushees I haven't rated yet

### Common Manager Queries
- Get all rushees with essays and aggregate statistics
- Get rushees by application status
- Export all data for a rush cycle
- Archive old rush cycles

### Performance Optimization
- Indexes on frequently queried columns (rush_cycle_id, user_id, etc.)
- Composite indexes for common multi-column queries
- Consider materialized views for aggregate statistics
