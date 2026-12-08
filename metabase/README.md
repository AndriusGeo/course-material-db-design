# Metabase dashboard'o kūrimas

Ši instrukcija paaiškina bendrus žingsnius: kaip prijungti Metabase prie kurso duomenų bazės, kaip padaryti lenteles ir view'us matomus Metabase ir kaip iš jų sukurti kortelių, diagramų, lentelių bei žemėlapio dashboard'ą.

Prieš pradedant turi veikti aplinka iš [infra/README.md](../infra/README.md) (`docker compose ps` rodo `db` ir `metabase` kaip `running`).

Oficiali dokumentacija: [metabase.com/docs](https://www.metabase.com/docs/latest/).

## 1. Metabase atidarymas ir prijungimas prie duomenų bazės

1. Naršyklėje atidaryti http://localhost:3000.
2. Pirmo paleidimo metu susikurti administratoriaus paskyrą (vardas, el. paštas, slaptažodis, pvz. metabase1). Žingsnį "Add your data" galima praleisti - duomenų bazę pridėsime per administravimą.
3. Viršuje dešinėje paspausti tinklelio ikoną → **Admin** → **Databases** → **Add a database**.
4. Užpildyti laukus:

   | Laukas        | Reikšmė                              |
   | ------------- | ------------------------------------ |
   | Database type | PostgreSQL                           |
   | Display name  | bet koks pavadinimas, pvz. `Sklypai` |
   | Host          | `db`                                 |
   | Port          | `5432`                               |
   | Database name | jūsų duomenų bazės pavadinimas       |
   | Username      | `postgres`                           |
   | Password      | `postgres`                           |

5. Paspausti **Save changes**.

**SVARBU** - Metabase veikia Docker konteineryje, todėl prie duomenų bazės jungiasi per Docker tinklą: host yra serviso pavadinimas `db`, o portas vidinis `5432`. `localhost:5433` čia neveiks (jis skirtas programoms, veikiančioms tiesiogiai Windows sistemoje, pvz. QGIS).

Dokumentacija: [Connecting to PostgreSQL](https://www.metabase.com/docs/latest/databases/connections/postgresql).

## 2. Lentelės ir view'ai

Prijungus duomenų bazę, Metabase mato visas jos lenteles ir view'us.

### 2.1. View'as žemėlapiui

Metabase nemoka atvaizduoti PostGIS `geometry` stulpelio. Žemėlapiui reikia dviejų skaitinių stulpelių - platumos (lat) ir ilgumos (lon) laipsniais (WGS84, EPSG:4326). Mūsų sklypų geometrija saugoma LKS94 (EPSG:3346) metrais, todėl centroidą reikia perprojektuoti su `ST_Transform`.

Pavyzdys (vykdyti pgAdmin):

```sql
create or replace view sklypai_centroid as
select
	s.id,
	s.kadastrinis_nr,
	kp.reiksme as paskirtis,
	ks.reiksme as statusas,
	st_y(st_transform(st_pointonsurface(s.geom), 4326)) as lat,
	st_x(st_transform(st_pointonsurface(s.geom), 4326)) as lon
from sklypai s
left join klasifikatoriai_paskirtys kp on s.paskirties_id = kp.id
left join klasifikatoriai_statusai ks on s.statuso_id = ks.id;
```

### 2.2. Naujo view'o atsiradimas Metabase

Metabase struktūrą sinchronizuoja automatiškai kas valandą. Kad naujai sukurtas view'as atsirastų iš karto:

1. **Admin** → **Databases** → pasirinkti savo duomenų bazę.
2. Paspausti **Sync database schema**.

### 2.3. Stulpelių tipai (metaduomenys)

1. **Admin** → **Table metadata** → savo duomenų bazė → `v_sklypai_centroidai`.
2. Stulpeliui `lat` nustatyti **Semantic type** = `Latitude`, stulpeliui `lon` - `Longitude` (jei Metabase to nepadarė automatiškai).

Dokumentacija: [Syncing and scanning](https://www.metabase.com/docs/latest/databases/sync-scan), [Table metadata](https://www.metabase.com/docs/latest/data-modeling/metadata/metadata-editing).

## 3. Dashboard'o kūrimas

### 3.1. Dashboard'o sukūrimas

1. Viršuje dešinėje paspausti tinklelio ikoną → **Main app**.
2. Viršuje dešinėje paspausti **+ New** → **Dashboard**.
3. Įvesti pavadinimą, pvz. `Sklypų suvestinė`, ir paspausti **Create**.

Kiekviena dashboard'o kortelė yra atskirai išsaugota užklausa. Todėl kiekvienai kortelei: sukuriate užklausą, ją išsaugote ir pridedate į dashboard'ą.

### 3.2. Skaičius: sklypų skaičius

1. **+ New** → **Question**.
2. Pasirinkti savo duomenų bazę → lentelę `Sklypai`.
3. Prie **Summarize** pasirinkti **Count of rows**.
4. **Visualize**. Jei rodomas ne vienas skaičius: apačioje kairėje **Visualization** → **Number**.
5. Viršuje dešinėje **Save**, pavadinimas `Sklypų skaičius`, **Save**.
6. Atidaryti savo dashboard'ą → pieštuko ikona → **+** viršuje dešinėje → pasirinkti `Sklypų skaičius` → **Save**.

### 3.3. Diagrama: sklypų persidengimo dalis

Duomenys - persidengimų lentelė `sklypu_vertinimai`.

1. **+ New** → **Question**.
2. Pasirinkti savo duomenų bazę → lentelę `Sklypu Vertinimai`.
3. Prie **Summarize** pasirinkti **Sum of** → `Persidengimo Dalis`.
4. Prie **by** paspausti **Pick a column to group by** → pasirinkti `Sklypo ID`.
5. **Visualize** → apačioje kairėje **Visualization** → **Bar**.
6. **Save**, pavadinimas `Sklypų persidengimo dalis`, **Save**.
7. Pridėti į dashboard'ą kaip 3.2 skyriaus 6 žingsnyje.

### 3.4. Žemėlapis: sklypų centroidai

1. **+ New** → **Question**.
2. Pasirinkti savo duomenų bazę → `V Sklypai Centroidai`.
3. **Visualize** (be **Summarize**).
4. Apačioje kairėje **Visualization** → **Map**.
5. Krumpliaračio ikona → **Map type** = **Pin map**, platumai pasirinkti `Lat`, ilgumai `Lon`.
6. **Save**, pavadinimas `Sklypų žemėlapis`, **Save**.
7. Pridėti į dashboard'ą kaip 3.2 skyriaus 6 žingsnyje.

### 3.5. Kita dokumentacija

- [Dashboard'ai](https://www.metabase.com/docs/latest/dashboards/introduction)
- [Dashboard'o filtrai](https://www.metabase.com/docs/latest/dashboards/filters)
- [Užklausų konstruktorius (Question)](https://www.metabase.com/docs/latest/questions/query-builder/editor)
- [Lentelė](https://www.metabase.com/docs/latest/questions/visualizations/table)
- [Skaičius](https://www.metabase.com/docs/latest/questions/visualizations/numbers)
- [Žemėlapis](https://www.metabase.com/docs/latest/questions/visualizations/map)
