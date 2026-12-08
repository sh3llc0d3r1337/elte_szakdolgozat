#
# Benchmark adatok letöltése
#


# Szükséges könyvtárak betöltése
library(here)
library(tidyverse)
library(tidyquant)

source(here::here("R", "common.R"))


# S&P500 adatok letöltése 
data_benchmark_us <- tq_get(c("^GSPC"),
                            from = start_date,
                            to = end_date,
                            get = "stock.prices") |> 
  select(symbol, date, adjusted) |> 
  drop_na()

# Adatok mentése csv formátumban
write_csv(data_benchmark_us,
          here::here(common_paths$path_raw_us, "benchmark_us.csv"))

# STOXX Europe 600 adatok letöltése
data_benchmark_eu <- tq_get(c("^STOXX"),
                            from = start_date,
                            to = end_date,
                            get = "stock.prices") |> 
  select(symbol, date, adjusted) |> 
  drop_na()

# Adatok mentése csv formátumban
write_csv(data_benchmark_eu,
          here::here(common_paths$path_raw_eu, "benchmark_eu.csv"))


# Havi hozamok számítása az S&P500 adatokból
data_benchmark_us_returns <- data_benchmark_us |>
  group_by(symbol) |>
  tq_transmute(select     = adjusted,
               mutate_fun = periodReturn,
               period     = "monthly",
               col_rename = "rm") |>
  ungroup() |> 
  mutate(ym = floor_date(date, 'month')) |> 
  select(ym, symbol, rm) |> 
  drop_na()

# Adatok mentése csv formátumban
write_csv(data_benchmark_us_returns,
          here::here(common_paths$path_processed_us,
                     "benchmark_us_monthly_returns.csv"))

# Havi hozamok számítása a STOXX Europe 600 adatokból
data_benchmark_eu_returns <- data_benchmark_eu |>
  group_by(symbol) |>
  tq_transmute(select     = adjusted,
               mutate_fun = periodReturn,
               period     = "monthly",
               col_rename = "rm") |>
  ungroup() |> 
  mutate(ym = floor_date(date, 'month')) |> 
  select(ym, symbol, rm) |> 
  drop_na()

# Adatok mentése csv formátumban
write_csv(data_benchmark_eu_returns,
          here::here(common_paths$path_processed_eu,
                     "benchmark_eu_monthly_returns.csv"))
