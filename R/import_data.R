#
# Adatok importálásához használt függvények
#


# Szükséges könyvtárak betöltése
library(tidyverse)

source(here::here("R", "common.R"))


# A nyers adatfájlok importálása a feldolgozás előtti állapotban
import_raw_data <- function() {
  # Amerikai és európai szektoradatok beolvasása
  data_sector_us <- read_csv(here::here(common_paths$path_raw_us,
                                        "sector_us.csv"),
                             show_col_types = FALSE)
  data_sector_eu <- read_csv(here::here(common_paths$path_raw_eu,
                                        "sector_eu.csv"),
                             show_col_types = FALSE)

  # Amerikai és európai benchmark-adatok beolvasása
  data_benchmark_us <- read_csv(here::here(common_paths$path_raw_us,
                                           "benchmark_us.csv"),
                                show_col_types = FALSE)
  data_benchmark_eu <- read_csv(here::here(common_paths$path_raw_eu,
                                           "benchmark_eu.csv"),
                                show_col_types = FALSE)

  # Amerikai kincstárjegy- és európai Euribor-adatok beolvasása
  data_treasury_yield_monthly <- read_csv(here::here(common_paths$path_raw_us,
                                                     "treasury_yield_us_monthly.csv"),
                                          show_col_types = FALSE)
  data_euribor_3m_monthly <- read_csv(here::here(common_paths$path_raw_eu,
                                                 "3meuribor_eu_monthly.csv"),
                                      show_col_types = FALSE)

  # Az amerikai nyers adatok listába rendezése
  result_us <- list(
    "sector" = data_sector_us,
    "benchmark" = data_benchmark_us,
    "data_treasury_yield_monthly" = data_treasury_yield_monthly
  )
  
  # Az európai nyers adatok listába rendezése
  result_eu <- list(
    "sector" = data_sector_eu,
    "benchmark" = data_benchmark_eu,
    "data_euribor_3m_monthly" = data_euribor_3m_monthly
  )
  
  # Az amerikai és európai nyers adatok egyesítése
  result <- list(
    "us" = result_us,
    "eu" = result_eu
  )
  
  # A betöltött nyers adatok visszaadása
  return(result)
}


# A feldolgozott havi hozamadatok importálása
import_prepared_data <- function() {
  # Amerikai és európai szektorhozamok beolvasása
  data_sector_us_monthly_returns <- read_csv(here::here(common_paths$path_processed_us,
                                                        "sector_us_monthly_returns.csv"),
                                             show_col_types = FALSE)
  data_sector_eu_monthly_returns <- read_csv(here::here(common_paths$path_processed_eu,
                                                        "sector_eu_monthly_returns.csv"),
                                             show_col_types = FALSE)
  
  # Amerikai és európai benchmarkhozamok beolvasása
  data_benchmark_us_monthly_returns <- read_csv(here::here(common_paths$path_processed_us,
                                                           "benchmark_us_monthly_returns.csv"),
                                                show_col_types = FALSE)
  data_benchmark_eu_monthly_returns <- read_csv(here::here(common_paths$path_processed_eu,
                                                           "benchmark_eu_monthly_returns.csv"),
                                                show_col_types = FALSE)

  # Az amerikai feldolgozott adatok listába rendezése
  result_us <- list(
    "sector_monthly_returns" = data_sector_us_monthly_returns,
    "benchmark_monthly_returns" = data_benchmark_us_monthly_returns
  )

  # Az európai feldolgozott adatok listába rendezése
  result_eu <- list(
    "sector_monthly_returns" = data_sector_eu_monthly_returns,
    "benchmark_monthly_returns" = data_benchmark_eu_monthly_returns
  )

  # Az amerikai és európai feldolgozott adatok egyesítése
  result <- list(
    "us" = result_us,
    "eu" = result_eu
  )
  
  # A betöltött havi hozamok visszaadása
  return(result)
}


# A Fama-French-faktorok importálása
import_ff5_data <- function() {
  # Amerikai és európai Fama-French-adatok beolvasása
  data_ff5_us <- read_csv(here::here(common_paths$path_raw_us,
                                     "ff5_us.csv"),
                          show_col_types = FALSE)

  data_ff5_eu <- read_csv(here::here(common_paths$path_raw_eu,
                                     "ff5_eu.csv"),
                          show_col_types = FALSE)

  # EURUSD havi hozam adatok beolvasása
  eurusd_returns <- read_csv(here::here(common_paths$path_processed_eu,
                                        "eurusd_return_monthly.csv"),
                             show_col_types = FALSE)
  
  # Az amerikai és európai faktoradatok, valamint az EURUSD havi hozamok egyesítése
  result <- list(
    "data_ff5_us" = data_ff5_us,
    "data_ff5_eu" = data_ff5_eu,
    "eurusd_monthly_returns" = eurusd_returns
  )
  
  # A betöltött Fama-French-adatok visszaadása
  return(result)
}
