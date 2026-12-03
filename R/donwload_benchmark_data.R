
# Benchmark adatok letöltése


library(here)
library(tidyverse)
library(tidyquant)

source(here::here("R", "common.R"))


# Download benchmark us data
data_benchmark_us <- tq_get(c("^GSPC"),
                            from = start_date,
                            to = end_date,
                            get = "stock.prices") |> 
  select(symbol, date, adjusted) |> 
  drop_na()

write_csv(data_benchmark_us,
          here::here(common_paths$path_raw_us, "benchmark_us.csv"))

# Download benchmark eu data
data_benchmark_eu <- tq_get(c("^STOXX"),
                            from = start_date,
                            to = end_date,
                            get = "stock.prices") |> 
  select(symbol, date, adjusted) |> 
  drop_na()

write_csv(data_benchmark_eu,
          here::here(common_paths$path_raw_eu, "benchmark_eu.csv"))


# Calculate monthly returns

# Calculate returns of benchmark us data
data_benchmark_us_returns <- data_benchmark_us |>
  group_by(symbol) |>
  tq_transmute(select     = adjusted,
               mutate_fun = periodReturn,
               period     = "monthly",
               col_rename = "rm") |>
  ungroup()

write_csv(data_benchmark_us_returns,
          here::here(common_paths$path_processed_us,
                     "benchmark_us_monthly_returns.csv"))

# Calculate returns of benchmark eu data
data_benchmark_eu_returns <- data_benchmark_eu |>
  group_by(symbol) |>
  tq_transmute(select     = adjusted,
               mutate_fun = periodReturn,
               period     = "monthly",
               col_rename = "rm") |>
  ungroup()

write_csv(data_benchmark_eu_returns,
          here::here(common_paths$path_processed_eu,
                     "benchmark_eu_monthly_returns.csv"))
