
# Benchmark adatok letöltése


library(here)
library(tidyverse)
library(tidyquant)

source(here::here("R", "common.R"))


# Forrás: https://mba.tuck.dartmouth.edu/pages/faculty/ken.french/data_library.html

# US FF5 data

url <- "https://mba.tuck.dartmouth.edu/pages/faculty/ken.french/ftp/F-F_Research_Data_5_Factors_2x3_CSV.zip"
temp_zip <- tempfile(fileext = ".zip")
download.file(url, temp_zip, quiet = TRUE)

ff5_raw <- read_csv(
  unz(temp_zip, "F-F_Research_Data_5_Factors_2x3.csv"),
  skip = 3
)

# Adattisztítás: havi adatok szűrése és dátumok formázása
ff5_monthly <- ff5_raw |> 
  rename(date = 1) |> 
  filter(!is.na(date), str_length(date) == 6) |> 
  mutate(
    date = ym(date),
    across(-date, ~ as.numeric(.) / 100) # Százalékból tizedestörtbe váltás
  ) |> 
  filter(date >= start_date)

write_csv(ff5_monthly,
          here::here(common_paths$path_raw_us, "ff5_us.csv"))


# EU FF5 data

url <- "https://mba.tuck.dartmouth.edu/pages/faculty/ken.french/ftp/Europe_5_Factors_CSV.zip"
temp_zip <- tempfile(fileext = ".zip")
download.file(url, temp_zip, quiet = TRUE)

ff5_raw <- read_csv(
  unz(temp_zip, "Europe_5_Factors.csv"),
  skip = 3
)

# Adattisztítás: havi adatok szűrése és dátumok formázása
ff5_monthly <- ff5_raw |> 
  rename(date = 1) |> 
  filter(!is.na(date), str_length(date) == 6) |> 
  mutate(
    date = ym(date),
    across(-date, ~ as.numeric(.) / 100) # Százalékból tizedestörtbe váltás
  ) |> 
  filter(date >= start_date)

write_csv(ff5_monthly,
          here::here(common_paths$path_raw_eu, "ff5_eu.csv"))
