-- Migration: Create essay_questions table
-- Description: Template questions for rushee applications

CREATE TABLE essay_questions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    rush_cycle_id UUID NOT NULL REFERENCES rush_cycles(id) ON DELETE CASCADE,
    question_text TEXT NOT NULL,
    question_order INTEGER NOT NULL,
    max_words INTEGER,
    is_required BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes
CREATE INDEX idx_essay_questions_cycle_id ON essay_questions(rush_cycle_id);
CREATE INDEX idx_essay_questions_cycle_order ON essay_questions(rush_cycle_id, question_order);

-- Add comments
COMMENT ON TABLE essay_questions IS 'Template essay questions for each rush cycle';
COMMENT ON COLUMN essay_questions.question_order IS 'Display order for questions';
COMMENT ON COLUMN essay_questions.max_words IS 'Optional maximum word count limit';
