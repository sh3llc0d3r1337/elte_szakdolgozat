library(tidyverse)


source(here::here("R", "common.R"))


import_raw_data <- function() {
  
  data_sector_us <- read_csv(here::here(common_paths$path_raw_us,
                                        "sector_us.csv"),
                             show_col_types = FALSE)
  data_sector_eu <- read_csv(here::here(common_paths$path_raw_eu,
                                        "sector_eu.csv"),
                             show_col_types = FALSE)

  data_benchmark_us <- read_csv(here::here(common_paths$path_raw_us,
                                           "benchmark_us.csv"),
                                show_col_types = FALSE)
  data_benchmark_eu <- read_csv(here::here(common_paths$path_raw_eu,
                                           "benchmark_eu.csv"),
                                show_col_types = FALSE)

  data_treasury_yield_monthly <- read_csv(here::here(common_paths$path_raw_us,
                                                     "treasury_yield_us_monthly.csv"),
                                          show_col_types = FALSE)
  data_euribor_3m_monthly <- read_csv(here::here(common_paths$path_raw_eu,
                                                 "3meuribor_eu_monthly.csv"),
                                      show_col_types = FALSE)
  
  result_us <- list(
    "sector" = data_sector_us,
    "benchmark" = data_benchmark_us,
    "data_treasury_yield_monthly" = data_treasury_yield_monthly
  )
  
  result_eu <- list(
    "sector" = data_sector_eu,
    "benchmark" = data_benchmark_eu,
    "data_euribor_3m_monthly" = data_euribor_3m_monthly
  )
  
  result <- list(
    "us" = result_us,
    "eu" = result_eu
  )
  
  return(result)
}


import_prepared_data <- function() {

  data_sector_us_monthly_returns <- read_csv(here::here(common_paths$path_processed_us,
                                                        "sector_us_monthly_returns.csv"),
                                             show_col_types = FALSE)
  data_sector_eu_monthly_returns <- read_csv(here::here(common_paths$path_processed_eu,
                                                        "sector_eu_monthly_returns.csv"),
                                             show_col_types = FALSE)
  

  data_benchmark_us_monthly_returns <- read_csv(here::here(common_paths$path_processed_us,
                                                           "benchmark_us_monthly_returns.csv"),
                                                show_col_types = FALSE)
  data_benchmark_eu_monthly_returns <- read_csv(here::here(common_paths$path_processed_eu,
                                                           "benchmark_eu_monthly_returns.csv"),
                                                show_col_types = FALSE)


  result_us <- list(
    "sector_monthly_returns" = data_sector_us_monthly_returns,
    "benchmark_monthly_returns" = data_benchmark_us_monthly_returns
  )

  result_eu <- list(
    "sector_monthly_returns" = data_sector_eu_monthly_returns,
    "benchmark_monthly_returns" = data_benchmark_eu_monthly_returns
  )

  result <- list(
    "us" = result_us,
    "eu" = result_eu
  )
  
  return(result)
}


import_ff5_data <- function() {

  data_ff5_us <- read_csv(here::here(common_paths$path_raw_us,
                                     "ff5_us.csv"),
                          show_col_types = FALSE)
  data_ff5_eu <- read_csv(here::here(common_paths$path_raw_eu,
                                     "ff5_eu.csv"),
                          show_col_types = FALSE)
  
  result_us <- list(
    "data_ff5_us" = data_ff5_us
  )
  
  result_eu <- list(
    "data_ff5_eu" = data_ff5_eu
  )
  
  result <- list(
    "us" = result_us,
    "eu" = result_eu
  )
  
  return(result)
}
