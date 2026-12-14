# FilmX – API-leírás (a frontend és a backend közös szerződése)

Alap cím: `http://localhost:3000/api`
A 🔒 jelű végpontokhoz belépés kell (`Authorization: Bearer <token>`).

## Filmek és személyek (a backend a TMDB-t hívja a saját kulcsával)

| Metódus | Végpont | Leírás |
|---|---|---|
| GET | `/filmek/nepszeru` | népszerű filmek |
| GET | `/filmek/kereses?q=` | filmkeresés cím alapján |
| GET | `/filmek/:id/szereplok` | rendezők és főbb szereplők |
| GET | `/szemelyek/kereses?q=` | színészek és rendezők keresése |

## Felhasználók

| Metódus | Végpont | Leírás |
|---|---|---|
| POST | `/regisztracio` | `{ nev, jelszo }` |
| POST | `/belepes` | `{ nev, jelszo }` → token |
| GET 🔒 | `/profil` | saját adatok, statisztika |
| PUT 🔒 | `/profil` | `{ nev, bio, avatar }` |
| GET | `/tagok?q=` | tagok keresése |

## Értékelés, lista, vélemények

| Metódus | Végpont | Leírás |
|---|---|---|
| GET 🔒 | `/ertekelesek` | saját értékelések (film_id → csillag) |
| PUT 🔒 | `/filmek/:id/ertekeles` | `{ csillag }` (0.5 – 5, fél lépésekkel) |
| DELETE 🔒 | `/filmek/:id/ertekeles` | értékelés törlése |
| GET 🔒 | `/lista` | megnézendő filmek |
| PUT / DELETE 🔒 | `/lista/:filmId` | hozzáadás / törlés |
| GET | `/filmek/:id/velemenyek` | vélemények |
| POST 🔒 | `/filmek/:id/velemenyek` | `{ szoveg }` |

## Barátok

| Metódus | Végpont | Leírás |
|---|---|---|
| GET 🔒 | `/baratok` | barátok listája |
| POST 🔒 | `/baratok/:id` | barátkérés küldése |
| PUT 🔒 | `/baratok/:id` | kérés elfogadása |
| DELETE 🔒 | `/baratok/:id` | barát törlése / kérés visszavonása |

## Hibaformátum (javaslat)

    { "uzenet": "Hibás felhasználónév vagy jelszó" }
