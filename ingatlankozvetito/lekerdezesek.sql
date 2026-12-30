SELECT DISTINCT kozterulet FROM ingatlan ORDER BY kozterulet

SELECT ingatlan.hazszam, hirdetes.ar FROM ingatlan JOIN hirdetes ON ingatlan.id = hirdetes.ingatlanid WHERE kozterulet = "Angyal utca"

SELECT SUM(ar*0.015) FROM hirdetes WHERE allapot = "eladva" AND YEAR(datum) = "2021"

SELECT MAX(ar)/MIN(ar) FROM hirdetes

SELECT ingatlan.kozterulet, ingatlan.hazszam, hirdetes.datum FROM ingatlan JOIN hirdetes ON ingatlan.id = hirdetes.ingatlanid WHERE hirdetes.allapot <> 'eladva'  ORDER BY hirdetes.datum LIMIT 1
