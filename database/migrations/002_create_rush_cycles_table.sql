-- Migration: Create rush_cycles table
-- Description: Manages different rush periods (e.g., Fall 2025, Winter 2026)

CREATE TABLE rush_cycles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(100) NOT NULL,
    semester VARCHAR(20) NOT NULL CHECK (semester IN ('fall', 'winter')),
    year INTEGER NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes
CREATE INDEX idx_rush_cycles_active ON rush_cycles(is_active);
CREATE INDEX idx_rush_cycles_year_semester ON rush_cycles(year, semester);

-- Add comments
COMMENT ON TABLE rush_cycles IS 'Manages different rush periods and semesters';
COMMENT ON COLUMN rush_cycles.name IS 'Display name for the rush cycle (e.g., "Fall 2025")';
COMMENT ON COLUMN rush_cycles.is_active IS 'Whether this cycle is currently active';
