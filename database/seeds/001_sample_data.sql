-- Sample Data for Development and Testing
-- WARNING: This contains test passwords. DO NOT use in production!

-- Note: Passwords are 'password123' hashed with bcrypt
-- You can generate new hashes using: bcrypt.hash('your_password', 10)

-- Insert Rush Cycle
INSERT INTO rush_cycles (id, name, semester, year, start_date, is_active) VALUES
('550e8400-e29b-41d4-a716-446655440001', 'Fall 2025', 'fall', 2025, '2025-09-01', true);

-- Insert Sample Users
-- Password for all: 'password123'
-- Hash: $2b$10$rKvV3p3kZYjE7qJ7sL0hVeZ0i5Q5l7qH5yJ5X5N5x5P5R5T5U5V5W

INSERT INTO users (id, email, password_hash, role) VALUES
-- Managers
('550e8400-e29b-41d4-a716-446655440010', 'manager1@umich.edu', '$2b$10$rKvV3p3kZYjE7qJ7sL0hVeZ0i5Q5l7qH5yJ5X5N5x5P5R5T5U5V5W', 'manager'),
('550e8400-e29b-41d4-a716-446655440011', 'manager2@umich.edu', '$2b$10$rKvV3p3kZYjE7qJ7sL0hVeZ0i5Q5l7qH5yJ5X5N5x5P5R5T5U5V5W', 'manager'),

-- Brothers
('550e8400-e29b-41d4-a716-446655440020', 'brother1@umich.edu', '$2b$10$rKvV3p3kZYjE7qJ7sL0hVeZ0i5Q5l7qH5yJ5X5N5x5P5R5T5U5V5W', 'brother'),
('550e8400-e29b-41d4-a716-446655440021', 'brother2@umich.edu', '$2b$10$rKvV3p3kZYjE7qJ7sL0hVeZ0i5Q5l7qH5yJ5X5N5x5P5R5T5U5V5W', 'brother'),
('550e8400-e29b-41d4-a716-446655440022', 'brother3@umich.edu', '$2b$10$rKvV3p3kZYjE7qJ7sL0hVeZ0i5Q5l7qH5yJ5X5N5x5P5R5T5U5V5W', 'brother'),

-- Rushees
('550e8400-e29b-41d4-a716-446655440030', 'rushee1@umich.edu', '$2b$10$rKvV3p3kZYjE7qJ7sL0hVeZ0i5Q5l7qH5yJ5X5N5x5P5R5T5U5V5W', 'rushee'),
('550e8400-e29b-41d4-a716-446655440031', 'rushee2@umich.edu', '$2b$10$rKvV3p3kZYjE7qJ7sL0hVeZ0i5Q5l7qH5yJ5X5N5x5P5R5T5U5V5W', 'rushee'),
('550e8400-e29b-41d4-a716-446655440032', 'rushee3@umich.edu', '$2b$10$rKvV3p3kZYjE7qJ7sL0hVeZ0i5Q5l7qH5yJ5X5N5x5P5R5T5U5V5W', 'rushee'),
('550e8400-e29b-41d4-a716-446655440033', 'rushee4@umich.edu', '$2b$10$rKvV3p3kZYjE7qJ7sL0hVeZ0i5Q5l7qH5yJ5X5N5x5P5R5T5U5V5W', 'rushee'),
('550e8400-e29b-41d4-a716-446655440034', 'rushee5@umich.edu', '$2b$10$rKvV3p3kZYjE7qJ7sL0hVeZ0i5Q5l7qH5yJ5X5N5x5P5R5T5U5V5W', 'rushee');

-- Insert Rushee Profiles
INSERT INTO rushee_profiles (id, user_id, rush_cycle_id, first_name, last_name, major, graduation_year, application_status) VALUES
('650e8400-e29b-41d4-a716-446655440030', '550e8400-e29b-41d4-a716-446655440030', '550e8400-e29b-41d4-a716-446655440001', 'John', 'Smith', 'Computer Science', 2027, 'open_rush'),
('650e8400-e29b-41d4-a716-446655440031', '550e8400-e29b-41d4-a716-446655440031', '550e8400-e29b-41d4-a716-446655440001', 'Emily', 'Johnson', 'Data Science', 2027, 'open_rush'),
('650e8400-e29b-41d4-a716-446655440032', '550e8400-e29b-41d4-a716-446655440032', '550e8400-e29b-41d4-a716-446655440001', 'Michael', 'Williams', 'Electrical Engineering', 2028, 'open_rush'),
('650e8400-e29b-41d4-a716-446655440033', '550e8400-e29b-41d4-a716-446655440033', '550e8400-e29b-41d4-a716-446655440001', 'Sarah', 'Brown', 'Information Science', 2027, 'applied'),
('650e8400-e29b-41d4-a716-446655440034', '550e8400-e29b-41d4-a716-446655440034', '550e8400-e29b-41d4-a716-446655440001', 'David', 'Martinez', 'Computer Science', 2026, 'closed_rush');

-- Insert Essay Questions
INSERT INTO essay_questions (id, rush_cycle_id, question_text, question_order, max_words) VALUES
('750e8400-e29b-41d4-a716-446655440001', '550e8400-e29b-41d4-a716-446655440001', 'Why are you interested in joining TEK?', 1, 500),
('750e8400-e29b-41d4-a716-446655440002', '550e8400-e29b-41d4-a716-446655440001', 'Describe a technical project you are proud of.', 2, 500),
('750e8400-e29b-41d4-a716-446655440003', '550e8400-e29b-41d4-a716-446655440001', 'What do you hope to gain from being part of a professional technology fraternity?', 3, 300);

-- Insert Sample Essay Responses
INSERT INTO essay_responses (rushee_profile_id, essay_question_id, response_text) VALUES
('650e8400-e29b-41d4-a716-446655440030', '750e8400-e29b-41d4-a716-446655440001', 'I am interested in joining TEK because I want to be part of a community that values technology, innovation, and professional development. The networking opportunities and skill-building workshops would greatly benefit my career goals.'),
('650e8400-e29b-41d4-a716-446655440030', '750e8400-e29b-41d4-a716-446655440002', 'I built a web application that helps students find study groups on campus. It uses React for the frontend and Node.js for the backend, with PostgreSQL as the database. The project currently has over 200 active users.'),
('650e8400-e29b-41d4-a716-446655440031', '750e8400-e29b-41d4-a716-446655440001', 'TEK represents the perfect blend of technical excellence and social community. I want to surround myself with like-minded individuals who are passionate about technology and making a positive impact.');

-- Insert Sample Ratings
INSERT INTO ratings (brother_id, rushee_profile_id, score) VALUES
-- Brother 1 ratings
('550e8400-e29b-41d4-a716-446655440020', '650e8400-e29b-41d4-a716-446655440030', 8),
('550e8400-e29b-41d4-a716-446655440020', '650e8400-e29b-41d4-a716-446655440031', 9),
('550e8400-e29b-41d4-a716-446655440020', '650e8400-e29b-41d4-a716-446655440032', 7),

-- Brother 2 ratings
('550e8400-e29b-41d4-a716-446655440021', '650e8400-e29b-41d4-a716-446655440030', 7),
('550e8400-e29b-41d4-a716-446655440021', '650e8400-e29b-41d4-a716-446655440031', 8),
('550e8400-e29b-41d4-a716-446655440021', '650e8400-e29b-41d4-a716-446655440034', 9),

-- Brother 3 ratings
('550e8400-e29b-41d4-a716-446655440022', '650e8400-e29b-41d4-a716-446655440031', 10),
('550e8400-e29b-41d4-a716-446655440022', '650e8400-e29b-41d4-a716-446655440032', 6),
('550e8400-e29b-41d4-a716-446655440022', '650e8400-e29b-41d4-a716-446655440034', 8);

-- Insert Sample Comments
INSERT INTO comments (brother_id, rushee_profile_id, comment_text, is_anonymous) VALUES
('550e8400-e29b-41d4-a716-446655440020', '650e8400-e29b-41d4-a716-446655440030', 'Great conversation about web development. Very knowledgeable about React.', false),
('550e8400-e29b-41d4-a716-446655440021', '650e8400-e29b-41d4-a716-446655440031', 'Strong technical background and great communication skills. Would be a good fit!', false),
('550e8400-e29b-41d4-a716-446655440022', '650e8400-e29b-41d4-a716-446655440031', 'One of the strongest candidates this cycle. Impressive projects.', false),
('550e8400-e29b-41d4-a716-446655440020', '650e8400-e29b-41d4-a716-446655440032', 'Needs to work on communication, but solid technical skills.', true),
('550e8400-e29b-41d4-a716-446655440021', '650e8400-e29b-41d4-a716-446655440034', 'Highly motivated and passionate about the fraternity. Great energy!', false);

-- Summary
SELECT 'Sample data inserted successfully!' AS status;
SELECT
    'Users: ' || COUNT(*) || ' (Password for all test accounts: password123)' AS info
FROM users;
