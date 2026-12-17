# Celestial Bodies Database

A PostgreSQL relational database of celestial bodies, built for the
freeCodeCamp Relational Database certification.

## Structure

| Table | Rows | Description |
|---|---|---|
| galaxy | 6 | Galaxies, with age and distance from Earth |
| star | 6 | Stars, linked to a galaxy |
| planet | 12 | Planets, linked to a star |
| moon | 20 | Moons, linked to a planet |
| comet | 3 | Comets (standalone table) |

Relationships: `galaxy` → `star` → `planet` → `moon` (each arrow is a foreign key).

## Rebuild the database

```bash
psql --username=postgres < universe.sql
```

The file refers to a role called `freecodecamp`. If you are not in the
freeCodeCamp environment, create it first: `CREATE ROLE freecodecamp LOGIN;`

## Units

- `galaxy.distance_from_earth`: light-years
- `galaxy.age_in_millions_of_years` and `moon.age_in_millions_of_years`: millions of years
- `planet.diameter` and `moon.diameter`: kilometres
- `star.temperature`: kelvin

## Credits

Project brief by freeCodeCamp.
