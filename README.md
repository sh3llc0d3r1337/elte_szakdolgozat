# ELTE szakdolgozat

Az ELTE szakdolgozat projekt témája szektor rotációs stratégiák teljesítményének vizsgálata amerikai és európai piacokon.  
Az alkalmazás elsősorban R és R Markdown technológiára épül. Az alkalmazás letölti az árfolyam és egyéb szükséges adatokat, elvégzi az előkészítést, majd végrehajtja az elemzést. Az elemzés a következő dolgokat számolja ki minden stratégiára:

* évesített hozam- és szórás adatok
* Sharpe-ráta
* CAPM modell szerinti alfa és béta
* Fama & French 5 faktoros modell szerinti alfa és béták


## Fájlstruktúra

```text
elte_szakdolgozat/
├── R/
│   ├── common.R
│   ├── donwload_FF5_data.R
│   ├── donwload_benchmark_data.R
│   ├── donwload_interest_rate_data.R
│   ├── donwload_sector_data.R
│   ├── import_data.R
│   ├── install_required_packages.R
│   └── visuals.R
├── notebooks/
│   ├── Analízis/
│   │   ├── 01 Hozam és volatilitás.Rmd
│   │   └── 02 Korreláció.Rmd
│   └── Stratégia/
│       ├── Stratégia-Benchmark.Rmd
│       └── Stratégia-Relative Strength.Rmd
├── data/
│   ├── raw/
│   │   ├── us/
│   │   └── eu/
│   └── processed/
│       ├── us/
│       └── eu/
├── output/
├── .gitignore
├── R.Rproj
└── README.md
```

## R-fájlok

| Fájl | Rövid leírás |
| --- | --- |
| `R/common.R` | A közös dátum-, könyvtár- és szektordefiníciókat, valamint a közös segédfüggvényeket tartalmazza. |
| `R/donwload_FF5_data.R` | Letölt és feldolgoz Fama-French 5-faktoros adatokat az amerikai és európai piacokra. |
| `R/donwload_benchmark_data.R` | Letölt S&P500 és STOXX Europe 600 benchmarkadatokat, majd havi hozamokká alakítja őket. |
| `R/donwload_interest_rate_data.R` | Letölt amerikai kincstárjegy- és európai 3 hónapos Euribor-adatokat, majd havi hozamokat készít belőlük. |
| `R/donwload_sector_data.R` | Letölt amerikai és európai szektor ETF-adatokat, és kiszámítja a havi hozamadatokat. |
| `R/import_data.R` | A nyers, előkészített és Fama-French adatfájlokat listás struktúrába importáló függvényeket tartalmazza. |
| `R/install_required_packages.R` | Telepíti a projekt futtatásához szükséges R-csomagokat. |
| `R/visuals.R` | A korrelációs mátrixokhoz és egyéb diagramokhoz használt egyéni ggplot témákat definiálja. |

## R Markdown notebookok

| Fájl | Rövid leírás |
| --- | --- |
| `notebooks/Analízis/01 Hozam és volatilitás.Rmd` | Szektorok és benchmarkok hozamának, volatilitásának és az ezekhez tartozó táblázatoknak az elemzése. |
| `notebooks/Analízis/02 Korreláció.Rmd` | Szektorok korrelációs és parciális korrelációs mátrixának, hierarchikus rendezésének és megjelenítésének elemzése. |
| `notebooks/Stratégia/Stratégia-Benchmark.Rmd` | A kiválasztott benchmark index havi hozamindexének számítása és megjelenítése. |
| `notebooks/Stratégia/Stratégia-Relative Strength.Rmd` | A relative strength portfólióstratégia implementálása, teljesítménymérése és CAPM, illetve Fama-French modellel történő tesztelése. |

## Adatok és kimenetek

| Útvonal | Rövid leírás |
| --- | --- |
| `data/raw/us/` | Az amerikai nyers piaci, benchmark, szektor- és faktoradatokat tartalmazza. |
| `data/raw/eu/` | Az európai nyers piaci, benchmark, szektor- és Euribor-adatokat tartalmazza. |
| `data/processed/us/` | Az amerikai havi hozamok és egyéb feldolgozott adatok helye. |
| `data/processed/eu/` | Az európai havi hozamok és egyéb feldolgozott adatok helye. |
| `output/` | Az elemzésekből készült táblázatok, képek és egyéb exportált kimenetek helye. |

## Projektfájlok

- `.gitignore`: kizárja a helyi R-munkamenetfájlokat, ideiglenes fájlokat és a generált adat- vagy kimeneti fájlokat.
- `R.Rproj`: az RStudio projekt beállításait tartalmazza.
- `README.md`: a projekt áttekintését és fájlstruktúráját írja le.