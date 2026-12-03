
# Kamat adatok letöltése


library(here)
library(tidyverse)
library(tidyquant)
library(ecb)

source(here::here("R", "common.R"))


# Download us treasury yield data
data_treasury_yield_daily <- tq_get(c("^IRX"),
                                    from = start_date,
                                    to = end_date,
                                    get = "stock.prices") |> 
  select(symbol, date, adjusted) |> 
  drop_na()

# Calculate monthly data
data_treasury_yield_monthly <- data_treasury_yield_daily %>%
  mutate(
    # 1. Évesített százalékból napi effektív/diszkrét hozam (252 kereskedési nappal)
    r_yearly = adjusted / 100,
    r_daily = (1 + r_yearly)^(1 / 252) - 1
  ) %>%
  # Hónap és év szerinti csoportosítás
  mutate(year_month = floor_date(date, "month")) %>%
  group_by(year_month) %>%
  summarise(
    # 2. Havi kumulált hozam összekapcsolása a hónap napjaiból
    rf = prod(1 + r_daily) - 1
  ) %>%
  ungroup()

write_csv(data_treasury_yield_monthly,
          here::here(common_paths$path_raw_us,
                     "treasury_yield_us_monthly.csv"))



# Download eu 3-month EURIBOR data

# Havi 3 hónapos Euribor lekérése az EKB SDMX adatbázisából
euribor_ecb_raw <- get_data(
  "FM.M.U2.EUR.RT.MM.EURIBOR3MD_.HSTA",
  filter = list(startPeriod = "2008-01")
)

data_euribor_3m_monthly <- euribor_ecb_raw |> 
  transmute(
    year_month = as.Date(paste0(obstime, "-01")),
    rf_annual_pct = as.numeric(obsvalue),
    rf_annual = rf_annual_pct / 100,
    rf = (1 + rf_annual)^(1 / 12) - 1
  ) |> 
  select(year_month, rf) |> 
  arrange(year_month)

write_csv(data_euribor_3m_monthly,
          here::here(common_paths$path_raw_eu,
                     "3meuribor_eu_monthly.csv"))












