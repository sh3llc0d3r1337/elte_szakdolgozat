#
# Fama-French 5-faktoros adatok letöltése
#


# Szükséges könyvtárak betöltése
library(here)
library(tidyverse)
library(tidyquant)

source(here::here("R", "common.R"))


# Az amerikai Fama-French-adatok letöltése
# Forrás: https://mba.tuck.dartmouth.edu/pages/faculty/ken.french/data_library.html
url <- "https://mba.tuck.dartmouth.edu/pages/faculty/ken.french/ftp/F-F_Research_Data_5_Factors_2x3_CSV.zip"
temp_zip <- tempfile(fileext = ".zip")
download.file(url, temp_zip, quiet = TRUE)

# Az eredeti CSV-fájl beolvasása a ZIP-fájlból
ff5_raw <- read_csv(
  unz(temp_zip, "F-F_Research_Data_5_Factors_2x3.csv"),
  skip = 3
)

# Adattisztítás: havi adatok szűrése és dátumok formázása
ff5_monthly <- ff5_raw |> 
  rename(date = 1) |> 
  filter(!is.na(date), str_length(date) == 6) |> 
  mutate(
    date = as.Date(ym(date))
  ) |> 
  rename(ym = date) |> 
  mutate(
    across(-ym, ~ as.numeric(.) / 100) # Százalékból tizedestörtbe váltás
  ) |> 
  filter(ym >= start_date)

# Az amerikai adatok mentése CSV-fájlba
write_csv(ff5_monthly,
          here::here(common_paths$path_raw_us, "ff5_us.csv"))


# Az európai Fama-French-adatok letöltése
# Forrás: https://mba.tuck.dartmouth.edu/pages/faculty/ken.french/data_library.html
url <- "https://mba.tuck.dartmouth.edu/pages/faculty/ken.french/ftp/Europe_5_Factors_CSV.zip"
temp_zip <- tempfile(fileext = ".zip")
download.file(url, temp_zip, quiet = TRUE)

# Az eredeti CSV-fájl beolvasása a ZIP-fájlból
ff5_raw <- read_csv(
  unz(temp_zip, "Europe_5_Factors.csv"),
  skip = 3
)

# Adattisztítás: havi adatok szűrése és dátumok formázása
ff5_monthly <- ff5_raw |> 
  rename(date = 1) |> 
  filter(!is.na(date), str_length(date) == 6) |> 
  mutate(
    date = as.Date(ym(date))
  ) |> 
  rename(ym = date) |> 
  mutate(
    across(-ym, ~ as.numeric(.) / 100) # Százalékból tizedestörtbe váltás
  ) |> 
  filter(ym >= start_date)

# Az európai adatok mentése CSV-fájlba
write_csv(ff5_monthly,
          here::here(common_paths$path_raw_eu, "ff5_eu.csv"))


# EURUSD árfolyamok letölése, havi hozamok számítása
eurusd_returns <- tq_get("EURUSD=X",
                         get = "stock.prices",
                         from = start_date,
                         to = end_date) |> 
  tq_transmute(select = adjusted,
               mutate_fun = periodReturn,
               period = "monthly",
               col_rename = "rfx") |> 
  mutate(ym = floor_date(date, 'month')) |> 
  select(ym, rfx) |> 
  drop_na()

# Az EURUSD havi hozamok mentése CSV-fájlba
write_csv(eurusd_returns,
          here::here(common_paths$path_processed_eu,
                     "eurusd_return_monthly.csv"))
