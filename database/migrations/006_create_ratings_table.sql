-- Migration: Create ratings table
-- Description: Brother ratings for rushees (numerical scores)

CREATE TABLE ratings (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    brother_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    rushee_profile_id UUID NOT NULL REFERENCES rushee_profiles(id) ON DELETE CASCADE,
    score INTEGER NOT NULL CHECK (score >= 1 AND score <= 10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_rating_per_brother UNIQUE (brother_id, rushee_profile_id)
);

-- Create indexes
CREATE INDEX idx_ratings_brother_id ON ratings(brother_id);
CREATE INDEX idx_ratings_rushee_id ON ratings(rushee_profile_id);
CREATE INDEX idx_ratings_rushee_score ON ratings(rushee_profile_id, score);

-- Create trigger for updated_at
CREATE TRIGGER update_ratings_updated_at
    BEFORE UPDATE ON ratings
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Add comments
COMMENT ON TABLE ratings IS 'Brother ratings for rushees on a 1-10 scale';
COMMENT ON COLUMN ratings.score IS 'Rating score (1-10 scale)';
COMMENT ON CONSTRAINT unique_rating_per_brother ON ratings IS 'One rating per brother per rushee';
