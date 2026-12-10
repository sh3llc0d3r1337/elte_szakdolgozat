#
# Kamat adatok letöltése
#


# Szükséges könyvtárak betöltése
library(here)
library(tidyverse)
library(tidyquant)
library(ecb)

source(here::here("R", "common.R"))


# Az amerikai 13 hetes kincstárjegy hozamának letöltése
data_treasury_yield_daily <- tq_get(c("^IRX"),
                                    from = start_date,
                                    to = end_date,
                                    get = "stock.prices") |> 
  select(symbol, date, adjusted) |> 
  drop_na()

# Havi adatok számítása a napi hozamokból
data_treasury_yield_monthly <- data_treasury_yield_daily |> 
  mutate(
    # 1. Évesített százalékból napi effektív/diszkrét hozam (252 kereskedési nappal)
    r_yearly = adjusted / 100,
    r_daily = (1 + r_yearly)^(1 / 252) - 1
  ) |> 
  # Hónap és év szerinti csoportosítás
  mutate(ym = floor_date(date, "month")) |> 
  group_by(ym) |> 
  summarise(
    # 2. Havi kumulált hozam összekapcsolása a hónap napjaiból
    rf = prod(1 + r_daily) - 1
  ) |> 
  ungroup()

# Az amerikai havi hozamok mentése CSV-fájlba
write_csv(data_treasury_yield_monthly,
          here::here(common_paths$path_raw_us,
                     "treasury_yield_us_monthly.csv"))



# Havi 3 hónapos Euribor lekérése az EKB SDMX adatbázisából
euribor_ecb_raw <- get_data(
  "FM.M.U2.EUR.RT.MM.EURIBOR3MD_.HSTA",
  filter = list(startPeriod = "2008-01")
)

# A havi Euribor-adatok átalakítása és kiszámítása
data_euribor_3m_monthly <- euribor_ecb_raw |>
  transmute(
    ym = as.Date(paste0(obstime, "-01")),
    rf_annual_pct = as.numeric(obsvalue),
    rf_annual = rf_annual_pct / 100,
    rf = (1 + rf_annual)^(1 / 12) - 1
  ) |>
  select(ym, rf) |>
  arrange(ym)

# Az európai havi hozamok mentése CSV-fájlba
write_csv(data_euribor_3m_monthly,
          here::here(common_paths$path_raw_eu,
                     "3meuribor_eu_monthly.csv"))
