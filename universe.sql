-- Starter schema for FCC: Celestial Bodies Database
-- NOTE: Run inside FCC environment. After passing all tests, export with:
-- pg_dump -cC --inserts -U freecodecamp universe > universe.sql

-- Create and connect (do in psql, not here):
-- CREATE DATABASE universe;
-- \c universe

-- Tables (add required columns and constraints per FCC user stories)
CREATE TABLE IF NOT EXISTS galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL
  -- add more columns: type, age_in_millions_of_years, is_spherical BOOLEAN, etc.
);

CREATE TABLE IF NOT EXISTS star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id)
  -- add age, etc.
);

CREATE TABLE IF NOT EXISTS planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  star_id INT NOT NULL REFERENCES star(star_id)
  -- add distance_from_earth NUMERIC, has_life BOOLEAN, etc.
);

CREATE TABLE IF NOT EXISTS moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  planet_id INT NOT NULL REFERENCES planet(planet_id)
  -- add radius INT, etc.
);

-- Fifth table example
CREATE TABLE IF NOT EXISTS space_object (
  space_object_id SERIAL PRIMARY KEY,
  name VARCHAR(100) UNIQUE NOT NULL,
  description TEXT
);

-- TODO: Populate with rows to satisfy minimum counts for each table.
-- TODO: Ensure NOT NULL, CHECK, and types (INT, NUMERIC, TEXT, BOOLEAN) per FCC tests.
