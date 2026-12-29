# Relációs SQL / MySQL lekérdezés-gyűjtemény

Tanulmányi és gyakorlati MySQL lekérdezések 4 különböző relációs adatbázis-sémára, témakörönként külön mappába és egy-egy `.sql` fájlba rendezve (összesen **30 lekérdezés**).

## Mappastruktúra

```text
.
├── asztalitenisz/
│   └── lekerdezesek.sql      # 8 lekérdezés
├── forum/
│   └── lekerdezesek.sql      # 9 lekérdezés
├── ingatlankozvetito/
│   └── lekerdezesek.sql      # 5 lekérdezés
└── nyiltnap/
    └── lekerdezesek.sql      # 8 lekérdezés
```

## Gyakorolt SQL-elemek
- **`asztalitenisz` (8):** `JOIN`, `WHERE`, `DISTINCT`, `ORDER BY`, `LIMIT`, `IF`, `GROUP BY`, `HAVING`, `COUNT`, `MAX`/`MIN`, `IN` alkérdezés.
- **`forum` (9):** `JOIN`, `LEFT JOIN`, `LIKE`, `CONCAT`, `COUNT(DISTINCT ...)`, `GROUP BY`, `HAVING`, többszintű alkérdezések.
- **`ingatlankozvetito` (5):** `DISTINCT`, `JOIN`, `SUM`, `MAX`/`MIN`, `YEAR`.
- **`nyiltnap` (8):** N:M kapcsolótáblás `JOIN` és `LEFT JOIN`, prefix szűrés (`LIKE "9%"`), `GROUP BY`, `HAVING`, skalár alkérdezés.
