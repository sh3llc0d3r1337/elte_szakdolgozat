#
# Adatok importálásához használt függvények
#


# Szükséges könyvtárak betöltése
library(tidyverse)

source(here::here("R", "common.R"))


# A nyers adatfájlok importálása a feldolgozás előtti állapotban
import_raw_data <- function() {

  # Az amerikai nyers adatok listába rendezése
  result_us <- list(
    "sector" = read_csv(here::here(common_paths$path_raw_us,
                                   "sector_us.csv"),
                        show_col_types = FALSE),
    "benchmark" = read_csv(here::here(common_paths$path_raw_us,
                                      "benchmark_us.csv"),
                           show_col_types = FALSE)
  )
  
  # Az európai nyers adatok listába rendezése
  result_eu <- list(
    "sector" = read_csv(here::here(common_paths$path_raw_eu,
                                   "sector_eu.csv"),
                        show_col_types = FALSE),
    "benchmark" = read_csv(here::here(common_paths$path_raw_eu,
                                      "benchmark_eu.csv"),
                           show_col_types = FALSE)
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

  # Az amerikai feldolgozott adatok listába rendezése
  result_us <- list(
    "sector_monthly_returns" = read_csv(here::here(common_paths$path_processed_us,
                                                   "sector_us_monthly_returns.csv"),
                                        show_col_types = FALSE),
    "benchmark_monthly_returns" = read_csv(here::here(common_paths$path_processed_us,
                                                      "benchmark_us_monthly_returns.csv"),
                                           show_col_types = FALSE),
    "data_treasury_yield_monthly" = read_csv(here::here(common_paths$path_raw_us,
                                                        "treasury_yield_us_monthly.csv"),
                                             show_col_types = FALSE)
  )

  # Az európai feldolgozott adatok listába rendezése
  result_eu <- list(
    "sector_monthly_returns" = read_csv(here::here(common_paths$path_processed_eu,
                                                   "sector_eu_monthly_returns.csv"),
                                        show_col_types = FALSE),
    "benchmark_monthly_returns" = read_csv(here::here(common_paths$path_processed_eu,
                                                      "benchmark_eu_monthly_returns.csv"),
                                           show_col_types = FALSE),
    "data_euribor_3m_monthly" = read_csv(here::here(common_paths$path_raw_eu,
                                                    "3meuribor_eu_monthly.csv"),
                                         show_col_types = FALSE)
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

  # Az amerikai és európai faktoradatok, valamint az EURUSD havi hozamok egyesítése
  result <- list(
    "data_ff5_us" = read_csv(here::here(common_paths$path_raw_us,
                                        "ff5_us.csv"),
                             show_col_types = FALSE),
    "data_ff5_eu" = read_csv(here::here(common_paths$path_raw_eu,
                                        "ff5_eu.csv"),
                             show_col_types = FALSE),
    "eurusd_monthly_returns" = read_csv(here::here(common_paths$path_processed_eu,
                                                   "eurusd_return_monthly.csv"),
                                        show_col_types = FALSE)
  )
  
  # A betöltött Fama-French-adatok visszaadása
  return(result)
}
