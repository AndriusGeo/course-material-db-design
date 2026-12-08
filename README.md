# GIS duomenų bazių projektavimo dalyko praktinė medžiaga ir pavyzdžiai

## Apie dalyką

Dalykas skirtas magistro kurso studentams, turintiems GIS taikymo pagrindus. Duomenų bazių projektavimo pagrinduose studentai mokinami projektuoti, kurti ir valdyti duomenų bazes geografiniams uždaviniams spręsti.

Baigę dalykai studentai turėtų: suprasti skirtingus duomenų tipus, modelius, geografinių duomenų specifiką, jų saugojimo ir naudojimo logiką; suprasti, kaip veikia duomenų bazės; susipažinti su pagrindinėmis duomenų bazių charakteristikomis, technologine raida; susipažinti su duomenų bazių modeliavimo pagrindais; mokėti projektuoti duomenų bazes atliekant reikalavimų analizę, koncepcinio modelio sudarymą, duomenų bazių norminimą ir duomenų bazių fizinių specifikacijų gerinimą; mokėti kurti duomenų bazes naudojant projektavimo aplinką ir SQL užklausų kalbą, atsižvelgiant į duomenų bazių kūrimo gerąją praktiką; mokėti taikyti SQL užklausų kalbą duomenų geografinei analizei; suprasti kaip yra kuriamos ir kam taikomos duomenų bazių funkcijos; mokėti integruoti sukurtas duomenų bazes į GIS darbastalio aplinkas; suprasti dbvs administravimo pagrindus.

## Apie šią repozitoriją

Šioje repozitorijoje talpinama įvairi medžiaga, skirta dalyko dėstymui, praktinėms užduotimis atlikti. Su visa kurso medžiaga, teorine jos dalimis, užduotimis studentai gali susipažinti Vilniaus universiteto Virtualioje mokymosi aplinkoje.

## Repozitorijos turinys

| Aplankas                                             | Turinys                                                                                       | Aprašymas                                                    |
| ---------------------------------------------------- | --------------------------------------------------------------------------------------------- | ------------------------------------------------------------ |
| [infra/](infra/)                                     | Docker aplinka: PostgreSQL + PostGIS, pgAdmin, Metabase                                       | [Aplinkos diegimas](infra/README.md)                         |
| [db/migration/](db/migration/)                       | Kurso duomenų bazės `sklypu_valdymas` struktūra, funkcijos ir trigeriai (SQL skriptai)        | -                                                            |
| [examples-sql/](examples-sql/)                       | SQL pavyzdžiai                                                                                | [Lentelių jungimas naudojant join](examples-sql/simple-joins-using-sql.md) |
| [examples-geometry-types/](examples-geometry-types/) | Geometrijos tipų pavyzdžiai GeoJSON formatu                                                   | -                                                            |
| [qgis/](qgis/)                                       | QGIS projektas, prijungtas prie kurso duomenų bazės                                           | -                                                            |
| [metabase/](metabase/)                               | Metabase dashboard'o kūrimas                                                                  | [Metabase dashboard'as](metabase/README.md)                  |
