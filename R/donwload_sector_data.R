#
# Szektor ETF adatok letöltése
#


# Szükséges könyvtárak betöltése
library(here)
library(tidyverse)
library(tidyquant)

source(here::here("R", "common.R"))


# Amerikai szektor ETF-adatok letöltése
data_sector_us <- tq_get(sector_dict_us$symbol,
                         from = start_date,
                         to = end_date,
                         get = "stock.prices") |> 
  select(symbol, date, adjusted) |> 
  drop_na()

# Az adatok mentése CSV-fájlba
write_csv(data_sector_us,
          here::here(common_paths$path_raw_us, "sector_us.csv"))

# Európai szektor ETF-adatok letöltése
data_sector_eu <- tq_get(sector_dict_eu$symbol,
                         from = start_date,
                         to = end_date,
                         get = "stock.prices") |> 
  select(symbol, date, adjusted) |> 
  drop_na()

# Az adatok mentése CSV-fájlba
write_csv(data_sector_eu,
          here::here(common_paths$path_raw_eu, "sector_eu.csv"))


# Az amerikai szektorok havi hozamainak kiszámítása
data_sector_us_returns <- data_sector_us |>
  group_by(symbol) |>
  tq_transmute(select     = adjusted,
               mutate_fun = periodReturn,
               period     = "monthly",
               col_rename = "rs") |>
  ungroup() |> 
  mutate(ym = floor_date(date, 'month')) |> 
  select(ym, symbol, rs) |> 
  drop_na()

# Az amerikai havi hozamok mentése CSV-fájlba
write_csv(data_sector_us_returns,
          here::here(common_paths$path_processed_us,
                     "sector_us_monthly_returns.csv"))

# Az európai szektorok havi hozamainak kiszámítása
data_sector_eu_returns <- data_sector_eu |>
  group_by(symbol) |>
  tq_transmute(select     = adjusted,
               mutate_fun = periodReturn,
               period     = "monthly",
               col_rename = "rs") |>
  ungroup() |> 
  mutate(ym = floor_date(date, 'month')) |> 
  select(ym, symbol, rs) |> 
  drop_na()

# Az európai havi hozamok mentése CSV-fájlba
write_csv(data_sector_eu_returns,
          here::here(common_paths$path_processed_eu,
                     "sector_eu_monthly_returns.csv"))
