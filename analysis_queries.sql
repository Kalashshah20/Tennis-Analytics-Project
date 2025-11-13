-- PROJECT: Game Analytics - Unlocking Tennis Data
-- PHASE 3: DATA ANALYSIS QUERIES

USE tennis_analytics;

-- ==========================================
-- PART A: COMPETITION ANALYSIS
-- ==========================================

-- 1) List all competitions along with their category name [cite: 29]
SELECT c.competition_name, cat.category_name 
FROM Competitions c 
JOIN Categories cat ON c.category_id = cat.category_id;

-- 2) Count the number of competitions in each category [cite: 30]
SELECT cat.category_name, COUNT(c.competition_id) AS competition_count
FROM Categories cat 
JOIN Competitions c ON cat.category_id = c.category_id 
GROUP BY cat.category_name;

-- 3) Find all competitions of type 'doubles' [cite: 31]
SELECT * FROM Competitions 
WHERE type = 'doubles';

-- 4) Get competitions that belong to a specific category (e.g., ITF Men) [cite: 32]
SELECT c.competition_name 
FROM Competitions c
JOIN Categories cat ON c.category_id = cat.category_id
WHERE cat.category_name = 'ITF Men';

-- 5) Identify parent competitions and their sub-competitions [cite: 33]
SELECT parent.competition_name AS Parent_Competition, child.competition_name AS Sub_Competition
FROM Competitions child
JOIN Competitions parent ON child.parent_id = parent.competition_id;

-- 6) Analyze the distribution of competition types by category [cite: 34]
SELECT cat.category_name, c.type, COUNT(*) AS type_count
FROM Competitions c 
JOIN Categories cat ON c.category_id = cat.category_id 
GROUP BY cat.category_name, c.type;

-- 7) List all competitions with no parent (top-level competitions) [cite: 35]
SELECT competition_name 
FROM Competitions 
WHERE parent_id IS NULL;

-- ==========================================
-- PART B: COMPLEX & VENUE ANALYSIS
-- ==========================================

-- 1) List all venues along with their associated complex name [cite: 47]
SELECT v.venue_name, c.complex_name 
FROM Venues v 
JOIN Complexes c ON v.complex_id = c.complex_id;

-- 2) Count the number of venues in each complex [cite: 48]
SELECT c.complex_name, COUNT(v.venue_id) AS venue_count
FROM Complexes c 
JOIN Venues v ON c.complex_id = v.complex_id 
GROUP BY c.complex_name;

-- 3) Get details of venues in a specific country (e.g., Chile or France) [cite: 49]
SELECT * FROM Venues 
WHERE country_name = 'France'; 

-- 4) Identify all venues and their timezones [cite: 50]
SELECT venue_name, timezone FROM Venues;

-- 5) Find complexes that have more than one venue [cite: 51]
SELECT c.complex_name, COUNT(v.venue_id) as venue_count
FROM Complexes c 
JOIN Venues v ON c.complex_id = v.complex_id 
GROUP BY c.complex_name 
HAVING COUNT(v.venue_id) > 1;

-- 6) List venues grouped by country [cite: 52]
SELECT country_name, COUNT(*) as total_venues 
FROM Venues 
GROUP BY country_name 
ORDER BY total_venues DESC;

-- 7) Find all venues for a specific complex (e.g., Nacional) [cite: 53]
SELECT v.venue_name 
FROM Venues v
JOIN Complexes c ON v.complex_id = c.complex_id
WHERE c.complex_name LIKE '%Nacional%';

-- ==========================================
-- PART C: RANKINGS ANALYSIS
-- ==========================================

-- 1) Get all competitors with their rank and points [cite: 64]
SELECT c.name, r.rank_position, r.points 
FROM Competitors c 
JOIN Competitor_Rankings r ON c.competitor_id = r.competitor_id;

-- 2) Find competitors ranked in the top 5 [cite: 65]
SELECT c.name, r.rank_position 
FROM Competitors c 
JOIN Competitor_Rankings r ON c.competitor_id = r.competitor_id 
WHERE r.rank_position <= 5
ORDER BY r.rank_position ASC;

-- 3) List competitors with no rank movement (stable rank) [cite: 66]
SELECT c.name, r.movement 
FROM Competitors c 
JOIN Competitor_Rankings r ON c.competitor_id = r.competitor_id 
WHERE r.movement = 0;

-- 4) Get the total points of competitors from a specific country [cite: 67]
SELECT c.country, SUM(r.points) AS total_points
FROM Competitor_Rankings r 
JOIN Competitors c ON r.competitor_id = c.competitor_id 
WHERE c.country = 'Croatia';

-- 5) Count the number of competitors per country [cite: 68]
SELECT country, COUNT(*) AS competitor_count 
FROM Competitors 
GROUP BY country
ORDER BY competitor_count DESC;

-- 6) Find competitors with the highest points in the current week [cite: 69]
SELECT c.name, r.points 
FROM Competitors c 
JOIN Competitor_Rankings r ON c.competitor_id = r.competitor_id 
ORDER BY r.points DESC 
LIMIT 1;

