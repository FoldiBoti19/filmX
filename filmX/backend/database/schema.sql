-- FilmX adatbázis – VÁZLAT (a választott adatbázishoz igazítandó)
-- A filmeket és személyeket NEM tároljuk: a TMDB azonosítójukat (film_id) használjuk.

CREATE TABLE felhasznalok (
  id            INT PRIMARY KEY AUTO_INCREMENT,
  nev           VARCHAR(30)  NOT NULL UNIQUE,
  jelszo_hash   VARCHAR(255) NOT NULL,
  bio           VARCHAR(200) DEFAULT '',
  avatar        INT          DEFAULT 0,
  letrehozva    DATETIME     DEFAULT CURRENT_TIMESTAMP
);

-- Fél csillagos értékelés: 0.5 – 5.0
CREATE TABLE ertekelesek (
  felhasznalo_id INT NOT NULL,
  film_id        INT NOT NULL,                 -- TMDB azonosító
  csillag        DECIMAL(2,1) NOT NULL CHECK (csillag BETWEEN 0.5 AND 5),
  PRIMARY KEY (felhasznalo_id, film_id),
  FOREIGN KEY (felhasznalo_id) REFERENCES felhasznalok(id)
);

CREATE TABLE velemenyek (
  id             INT PRIMARY KEY AUTO_INCREMENT,
  felhasznalo_id INT NOT NULL,
  film_id        INT NOT NULL,
  szoveg         VARCHAR(500) NOT NULL,
  letrehozva     DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (felhasznalo_id) REFERENCES felhasznalok(id)
);

CREATE TABLE lista (                            -- megnézendő filmek
  felhasznalo_id INT NOT NULL,
  film_id        INT NOT NULL,
  PRIMARY KEY (felhasznalo_id, film_id),
  FOREIGN KEY (felhasznalo_id) REFERENCES felhasznalok(id)
);

CREATE TABLE baratok (
  kerelmezo_id INT NOT NULL,
  cimzett_id   INT NOT NULL,
  statusz      VARCHAR(12) NOT NULL DEFAULT 'fuggoben',  -- fuggoben / elfogadva
  PRIMARY KEY (kerelmezo_id, cimzett_id),
  FOREIGN KEY (kerelmezo_id) REFERENCES felhasznalok(id),
  FOREIGN KEY (cimzett_id)   REFERENCES felhasznalok(id)
);
