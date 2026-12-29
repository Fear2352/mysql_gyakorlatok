SELECT nev FROM diakok WHERE telepules = "Barnamalom"

SELECT datum, terem, orasorszam FROM orak WHERE targy = "angol" ORDER BY datum, orasorszam

SELECT csoport, targy, datum FROM orak WHERE csoport LIKE "9%" AND (targy = "matematika" OR targy = "fizika") ORDER BY targy

SELECT telepules, COUNT(id) as szamlalo FROM diakok GROUP BY telepules ORDER BY szamlalo DESC

SELECT DISTINCT targy FROM orak ORDER BY targy

SELECT diakok.nev, diakok.email, diakok.telefon FROM diakok JOIN kapcsolo ON diakok.id = kapcsolo.diakid JOIN orak ON kapcsolo.oraid = orak.id WHERE orak.tanar = "Angol Anna" AND orak.datum = "2028.11.10"

SELECT nev FROM diakok WHERE (SELECT telepules FROM diakok WHERE nev = "Majer Melinda") = telepules AND nev != "Majer Melinda"

SELECT orak.datum, orak.orasorszam, orak.targy, orak.tanar, (orak.ferohely - COUNT(kapcsolo.diakid)) as szabad FROM orak LEFT JOIN kapcsolo ON orak.id = kapcsolo.oraid GROUP BY orak.datum, orak.orasorszam, orak.targy, orak.tanar HAVING szabad > 0 ORDER BY szabad DESC