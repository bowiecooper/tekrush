-- Migration: Create essay_responses table
-- Description: Rushee essay submissions (manager-only access)

CREATE TABLE essay_responses (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    rushee_profile_id UUID NOT NULL REFERENCES rushee_profiles(id) ON DELETE CASCADE,
    essay_question_id UUID NOT NULL REFERENCES essay_questions(id) ON DELETE CASCADE,
    response_text TEXT NOT NULL,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_essay_response UNIQUE (rushee_profile_id, essay_question_id)
);

-- Create indexes
CREATE INDEX idx_essay_responses_profile_id ON essay_responses(rushee_profile_id);
CREATE INDEX idx_essay_responses_question_id ON essay_responses(essay_question_id);

-- Create trigger for updated_at
CREATE TRIGGER update_essay_responses_updated_at
    BEFORE UPDATE ON essay_responses
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Add comments
COMMENT ON TABLE essay_responses IS 'Rushee essay submissions - manager-only access';
COMMENT ON CONSTRAINT unique_essay_response ON essay_responses IS 'One response per question per rushee';
