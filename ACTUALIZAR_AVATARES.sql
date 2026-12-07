-- Ejecutar una sola vez en phpMyAdmin, base de datos edu_games
ALTER TABLE usuarios ADD COLUMN avatar VARCHAR(20) NOT NULL DEFAULT '🦸‍♂️' AFTER fecha_nacimiento;
