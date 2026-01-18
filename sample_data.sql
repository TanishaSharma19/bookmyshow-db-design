USE bookmyshow;

-- Insert Theatre
INSERT INTO theatre (theatre_name, city)
VALUES ('PVR Cinemas', 'Delhi');

-- Insert Screens
INSERT INTO screen (theatre_id, screen_name)
VALUES 
(1, 'Screen 1'),
(1, 'Screen 2');

-- Insert Movies
INSERT INTO movie (movie_name, language, duration_minutes)
VALUES
('Inception', 'English', 148),
('3 Idiots', 'Hindi', 170);

-- Insert Shows
INSERT INTO show_details (movie_id, screen_id)
VALUES
(1, 1),
(2, 2);

-- Insert Show Timings
INSERT INTO show_timing (show_id, show_date, show_time)
VALUES
(1, '2026-01-20', '10:00:00'),
(1, '2026-01-20', '14:00:00'),
(2, '2026-01-20', '18:00:00');
