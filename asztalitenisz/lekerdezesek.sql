SELECT jatekos.nev, bajnok.ev, versenyszam.nev FROM jatekos JOIN bajnok ON jatekos.id = bajnok.jatekos_id JOIN versenyszam ON bajnok.vsz_id = versenyszam.id WHERE jatekos.nev = "Harczi Zsolt"

SELECT bajnok.ev FROM bajnok JOIN versenyszam ON bajnok.vsz_id = versenyszam.id WHERE versenyszam.nev = "vegyes páros" ORDER BY bajnok.ev LIMIT 1

SELECT Count(*), If(neme=0,"nő","férfi") FROM jatekos GROUP BY neme;

SELECT DISTINCT egyesulet.orszag FROM egyesulet JOIN bajnok ON egyesulet.id = bajnok.egyesulet_id WHERE bajnok.ev > 2000 AND egyesulet.orszag <> "Magyarország"

SELECT DISTINCT jatekos.nev FROM jatekos JOIN bajnok ON jatekos.id = bajnok.jatekos_id JOIN egyesulet ON bajnok.egyesulet_id = egyesulet.id WHERE egyesulet.nev = "MTK" ORDER BY jatekos.neme, jatekos.nev

SELECT jatekos.nev, bajnok.ev, versenyszam.nev FROM jatekos JOIN bajnok ON jatekos.id = bajnok.jatekos_id JOIN versenyszam ON bajnok.vsz_id = versenyszam.id GROUP BY jatekos.id HAVING COUNT(jatekos.id) = 1

SELECT jatekos.nev, MAX(bajnok.ev) - MIN(bajnok.ev) AS elteltevek FROM jatekos JOIN bajnok ON jatekos.id = bajnok.jatekos_id GROUP BY jatekos.id HAVING elteltevek >= 10 ORDER BY elteltevek DESC

SELECT DISTINCT jatekos.nev FROM jatekos JOIN bajnok ON jatekos.id = bajnok.jatekos_id JOIN versenyszam ON bajnok.vsz_id = versenyszam.id WHERE versenyszam.nev = "vegyes páros" AND jatekos.nev <> "Pergel Szandra" AND bajnok.ev IN (SELECT bajnok.ev FROM bajnok JOIN versenyszam ON bajnok.vsz_id = versenyszam.id JOIN jatekos ON bajnok.jatekos_id = jatekos.id WHERE jatekos.nev = "Pergel Szandra" AND versenyszam.nev = "vegyes páros")