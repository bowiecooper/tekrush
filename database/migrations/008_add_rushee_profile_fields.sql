-- Migration: Add new fields to rushee_profiles table
-- Description: Add minor, resume_url, clubs_activities, and has_rushed_before fields

-- Add new columns
ALTER TABLE rushee_profiles
ADD COLUMN minor VARCHAR(100),
ADD COLUMN resume_url VARCHAR(500),
ADD COLUMN clubs_activities TEXT,
ADD COLUMN has_rushed_before BOOLEAN DEFAULT false;

-- Add comments
COMMENT ON COLUMN rushee_profiles.minor IS 'Rushee minor field of study (optional)';
COMMENT ON COLUMN rushee_profiles.resume_url IS 'Path or URL to uploaded resume (PDF/JPG)';
COMMENT ON COLUMN rushee_profiles.clubs_activities IS 'Clubs and activities the rushee is involved in on campus (optional)';
COMMENT ON COLUMN rushee_profiles.has_rushed_before IS 'Whether the rushee has rushed TEK before';
