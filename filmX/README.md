# FilmX

Filmértékelő weboldal: filmek, rendezők, színészek és tagok keresése, értékelés fél csillaggal.

## Felépítés

```
filmX/
├── frontend/   React + TypeScript (Vite) – ez már működik
├── backend/    szerver + adatbázis – még üres, itt kezdődik a munka
└── docs/       közös dokumentumok (API-leírás)
```

## Indítás

**Frontend**

    cd frontend
    npm install
    npm run dev        → http://localhost:5173

A TMDB kulcs a `frontend/.env` fájlban van (nem kerül GitHubra).

**Backend**

Még nincs elkészítve, lásd: `backend/README.md`.

## Csapatmunka

- A frontend és a backend közti "szerződés" a `docs/API.md` fájl. Ha valaki módosít egy végpontot, itt is átírja.
- Titkos adatok (kulcsok, jelszavak) csak `.env` fájlban legyenek, sosem a kódban.
