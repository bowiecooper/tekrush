-- Migration: Create rushee_profiles table
-- Description: Rushee-specific profile information

CREATE TABLE rushee_profiles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID UNIQUE NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    rush_cycle_id UUID NOT NULL REFERENCES rush_cycles(id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    major VARCHAR(100) NOT NULL,
    graduation_year INTEGER,
    phone_number VARCHAR(20),
    photo_url VARCHAR(500),
    application_status VARCHAR(20) NOT NULL DEFAULT 'applied'
        CHECK (application_status IN ('applied', 'open_rush', 'closed_rush', 'accepted', 'rejected', 'withdrawn')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes
CREATE INDEX idx_rushee_profiles_user_id ON rushee_profiles(user_id);
CREATE INDEX idx_rushee_profiles_cycle_id ON rushee_profiles(rush_cycle_id);
CREATE INDEX idx_rushee_profiles_status ON rushee_profiles(application_status);
CREATE INDEX idx_rushee_profiles_cycle_status ON rushee_profiles(rush_cycle_id, application_status);

-- Create trigger for updated_at
CREATE TRIGGER update_rushee_profiles_updated_at
    BEFORE UPDATE ON rushee_profiles
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Add comments
COMMENT ON TABLE rushee_profiles IS 'Rushee-specific profile and application information';
COMMENT ON COLUMN rushee_profiles.application_status IS 'Current status in the rush process';
COMMENT ON COLUMN rushee_profiles.photo_url IS 'Path or URL to profile photo';
