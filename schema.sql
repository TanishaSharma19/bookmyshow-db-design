-- Create Database Schema for BookMyShow Application
CREATE DATABASE IF NOT EXISTS bookmyshow;
USE bookmyshow;
-- Theatre Table
CREATE TABLE theatre (
    theatre_id INT AUTO_INCREMENT PRIMARY KEY,
    theatre_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- Screen Table
CREATE TABLE screen (
    screen_id INT AUTO_INCREMENT PRIMARY KEY,
    theatre_id INT NOT NULL,
    screen_name VARCHAR(50),
    FOREIGN KEY (theatre_id) REFERENCES theatre(theatre_id)
);

-- Movie Table
CREATE TABLE movie (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_name VARCHAR(100) NOT NULL,
    language VARCHAR(30),
    duration_minutes INT
);

-- Show Table (Movie running on a screen)
CREATE TABLE show_details (
    show_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    screen_id INT NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movie(movie_id),
    FOREIGN KEY (screen_id) REFERENCES screen(screen_id)
);

-- Show Timing Table
CREATE TABLE show_timing (
    show_timing_id INT AUTO_INCREMENT PRIMARY KEY,
    show_id INT NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    FOREIGN KEY (show_id) REFERENCES show_details(show_id)
);