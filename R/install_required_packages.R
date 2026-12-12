#
# Szükséges R-csomagok telepítése
#

# A projekt futtatásához szükséges csomagok telepítése
install.packages(
  c("tidyverse", # Adatok kezelése
    "tidyquant", # Adatok kezelése, pénzügy
    "ggplot2", # Adatok megjelenítése
    "here", # Elérési út
    "moments", # Statisztikai tesztek
    "ppcor", # Parciális korreláció
    "gt", # Táblázat
    "ecb", # ECB adatok letöltése
    "broom", # Statisztikai tesztek, adatkezelés
    "car", # Lineáris regresszió, tesztek
    "lmtest", # Lineáris regresszió
    "sandwich", # Lineáris regresszió Robosztus paraméterbecslés
    "modelsummary", # Lineáris regresszió eredményének táblázata
    "pandoc", # Táblázat word-be mentése
    "flextable" # Táblázat formázás
    )
)