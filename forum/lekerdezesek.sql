SELECT hirfolyam.megnevezes, felhasznalo.veznev, felhasznalo.utonev, felhasznalo.email 
FROM hirfolyam 
JOIN felhasznalo ON hirfolyam.moderator = felhasznalo.id

SELECT tartalom FROM uzenet WHERE 
tartalom LIKE "%bike%" OR tartalom LIKE "%bicikli%"

SELECT veznev, utonev FROM felhasznalo 
GROUP BY veznev, utonev 
HAVING COUNT(*) > 1
ORDER BY veznev, utonev

SELECT hirfolyam.megnevezes, COUNT(uzenet.id) AS uzenetek FROM hirfolyam
JOIN uzenet ON hirfolyam.id = uzenet.h_id
GROUP BY hirfolyam.megnevezes
ORDER BY uzenetek DESC

SELECT felhasznalo.veznev, felhasznalo.utonev, uzenet.tartalom, uzenet.kuldido FROM felhasznalo
JOIN uzenet ON felhasznalo.id = uzenet.f_id
JOIN hirfolyam ON uzenet.tartalom LIKE CONCAT('%', hirfolyam.megnevezes, '%')

SELECT COUNT(DISTINCT uzenet.f_id) AS felhasznalok FROM uzenet

SELECT felhasznalo.veznev, felhasznalo.utonev FROM felhasznalo
LEFT JOIN uzenet ON uzenet.f_id = felhasznalo.id
WHERE felhasznalo.utolso < "2010.01.01"

SELECT felhasznalo.veznev, felhasznalo.utonev, COUNT(uzenet.f_id)
FROM felhasznalo
JOIN uzenet ON felhasznalo.id = uzenet.f_id
JOIN hirfolyam ON uzenet.h_id = hirfolyam.id
WHERE hirfolyam.megnevezes = "e-bike" AND uzenet.kuldido >= "12:00"
AND uzenet.kuldido <= "16:00"
GROUP BY felhasznalo.veznev, felhasznalo.utonev

SELECT uzenet.kuldido FROM uzenet
WHERE uzenet.f_id IN
(SELECT uzenet.f_id FROM uzenet WHERE uzenet.kuldido = 
( SELECT MIN(kuldido) FROM uzenet )) 
ORDER BY uzenet.kuldido DESC
LIMIT 1;