-- Number of moons per planet
SELECT p.name, COUNT(m.moon_id) AS moons
FROM planet p
LEFT JOIN moon m USING (planet_id)
GROUP BY p.name
ORDER BY moons DESC;

-- Number of planets per star
SELECT s.name, COUNT(p.planet_id) AS planets
FROM star s
LEFT JOIN planet p USING (star_id)
GROUP BY s.name
ORDER BY planets DESC;

-- Largest moon
SELECT name, diameter FROM moon ORDER BY diameter DESC LIMIT 1;

-- Full hierarchy in one table
SELECT g.name AS galaxy, s.name AS star, p.name AS planet, m.name AS moon
FROM galaxy g
JOIN star s USING (galaxy_id)
JOIN planet p USING (star_id)
JOIN moon m USING (planet_id);
