# Backend (még üres)

Ide kerül a szerver és az adatbázis-kapcsolat.
A javasolt mappaszerkezet (ha Node.js + Express lesz, de bármilyen nyelvhez átvehető):

```
backend/
├── src/
│   ├── config/        beállítások, adatbázis-kapcsolat
│   ├── routes/        végpontok (URL → controller)
│   ├── controllers/   a kérések kiszolgálása
│   ├── models/        adatbázis-műveletek (felhasználó, értékelés...)
│   └── middleware/    pl. belépés ellenőrzése (token)
├── database/
│   └── schema.sql     az adatbázis tervezett táblái (vázlat)
├── .env.example       a szükséges környezeti változók
└── README.md
```

## Első teendők

1. Technológia kiválasztása (Node/Express, PHP, ASP.NET...).
2. Adatbázis kiválasztása, a `database/schema.sql` véglegesítése.
3. A `docs/API.md`-ben leírt végpontok elkészítése.
4. A TMDB kulcs átköltöztetése a frontendről ide (`.env`), majd a frontend `src/api.ts` átállítása a saját végpontokra.
