
# Szektor ETF adatok letöltése


library(here)
library(tidyverse)
library(tidyquant)

source(here::here("R", "common.R"))


# Download sector us data
data_sector_us <- tq_get(sector_dict_us$symbol,
                         from = start_date,
                         to = end_date,
                         get = "stock.prices") |> 
  select(symbol, date, adjusted) |> 
  drop_na()

write_csv(data_sector_us,
          here::here(common_paths$path_raw_us, "sector_us.csv"))

# Download sector eu data
data_sector_eu <- tq_get(sector_dict_eu$symbol,
                         from = start_date,
                         to = end_date,
                         get = "stock.prices") |> 
  select(symbol, date, adjusted) |> 
  drop_na()

write_csv(data_sector_eu,
          here::here(common_paths$path_raw_eu, "sector_eu.csv"))



# Calculate monthly returns

# Calculate returns of sector us data
data_sector_us_returns <- data_sector_us |>
  group_by(symbol) |>
  tq_transmute(select     = adjusted,
               mutate_fun = periodReturn,
               period     = "monthly",
               col_rename = "returns") |>
  ungroup()

write_csv(data_sector_us_returns,
          here::here(common_paths$path_processed_us,
                     "sector_us_monthly_returns.csv"))

# Calculate returns of sector eu data
data_sector_eu_returns <- data_sector_eu |>
  group_by(symbol) |>
  tq_transmute(select     = adjusted,
               mutate_fun = periodReturn,
               period     = "monthly",
               col_rename = "returns") |>
  ungroup()

write_csv(data_sector_eu_returns,
          here::here(common_paths$path_processed_eu,
                     "sector_eu_monthly_returns.csv"))


