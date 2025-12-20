-- Migration: Create comments table
-- Description: Brother comments/feedback on rushees

CREATE TABLE comments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    brother_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    rushee_profile_id UUID NOT NULL REFERENCES rushee_profiles(id) ON DELETE CASCADE,
    comment_text TEXT NOT NULL,
    is_anonymous BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes
CREATE INDEX idx_comments_brother_id ON comments(brother_id);
CREATE INDEX idx_comments_rushee_id ON comments(rushee_profile_id);
CREATE INDEX idx_comments_created_at ON comments(created_at DESC);

-- Create trigger for updated_at
CREATE TRIGGER update_comments_updated_at
    BEFORE UPDATE ON comments
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Add comments
COMMENT ON TABLE comments IS 'Brother comments and feedback on rushee profiles';
COMMENT ON COLUMN comments.is_anonymous IS 'Whether comment is anonymous to other brothers';
