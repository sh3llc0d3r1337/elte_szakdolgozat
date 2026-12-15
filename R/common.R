#
# Általánosan használt dolgok
#


# Szükséges könyvtárak betöltése
library(tidyverse)


# Az elemzés kezdő és befejező dátuma
start_date = "2008-01-01"
end_date = "2026-01-01"


# A projekt könyvtárainak elérési útjai
common_paths <- list(
  path_output = "output",
  
  path_model = "model",
  path_portfolio_return_us = "portfolio_return/us",
  path_portfolio_return_eu = "portfolio_return/eu",
  
  path_raw_us = "data/raw/us",
  path_raw_eu = "data/raw/eu",
  
  path_processed_us = "data/processed/us",
  path_processed_eu = "data/processed/eu",
  
  path_strategy_us = "data/strategy/us",
  path_strategy_eu = "data/strategy/eu"
)

# Az összes létrehozandó könyvtár összegyűjtése
paths <- c(common_paths$path_output,
           common_paths$path_model,
           common_paths$path_portfolio_return_us,
           common_paths$path_portfolio_return_eu,
           common_paths$path_raw_us,
           common_paths$path_raw_eu,
           common_paths$path_processed_us,
           common_paths$path_processed_eu,
           common_paths$path_strategy_us,
           common_paths$path_strategy_eu)


# A hiányzó könyvtárak létrehozása
for (path in paths) {
  path_full <- here::here(path)
  if (!dir.exists(path_full)) {
    dir.create(path_full, recursive = TRUE)
  }
}


# Az amerikai szektorok szimbólumai és nevei
sector_dict_us <- tibble(
  symbol = c("XLE", "XLB", "XLI", "XLY", "XLP", "XLV", "XLF", "XLK", "XLC", "XLU", "XLRE"),
  sector_name_us = c("Energy", "Materials", "Industrials", "Consumer Discretionary",
                     "Consumer Staples", "Health Care", "Financials",
                     "Information Technology", "Communication Services",
                     "Utilities", "Real Estate"),
  sector_name_hu = c("Energia", "Alapanyagok", "Ipari vállalatok",
                     "Nem-létszükségleti fogyasztási cikkek",
                     "Alapvető fogyasztási cikkek", "Egészségügy", "Pénzügyek",
                     "Információs technológia", "Kommunikációs szolgáltatások",
                     "Közmüvek", "Ingatlanpiac")
)

# Az európai szektorok szimbólumai és nevei
sector_dict_eu <- tibble(
  symbol = c("EXV3.DE", "EXV2.DE", "EXV4.DE",
             "EXV1.DE", "EXH2.DE", "EXH5.DE",
             "EXI5.DE", "EXV5.DE", "EXV9.DE",
             "EXH8.DE", "EXH6.DE", "EXH3.DE",
             "EXH4.DE", "EXV8.DE", "EXV6.DE",
             "EXV7.DE", "EXH1.DE", "EXH9.DE"),
  sector_name_us = c("Technology", "Telecommunications", "Health Care",
                     "Banks", "Financial services", "Insurance",
                     "Real estate", "Automobiles & Parts", "Travel & Leisure",
                     "Retail", "Media", "Food & Beverage",
                     "Industrial Goods & Services", "Construction & Materials", "Basic Resources",
                     "Chemicals", "Energy", "Utilities"),
  sector_name_hu = c("Technológia", "Telekommunikáció", "Egészségügy",
                     "Bankok", "Pénzügyi szolgáltatások", "Biztosítás",
                     "Ingatlan", "Autoipar", "Utazás",
                     "Kiskereskedelem", "Média", "Étel és ital",
                     "Ipari Javak & Szolgáltatások", "Építöipar", "Nyersanyagok",
                     "Vegyipar", "Energia", "Közmüvek")
)


#' Szektor nevének lekérdezése szimbólum alapján
#'
#' @param symbol A szektor tőzsdei szimbóluma
#' @param us TRUE esetén az amerikai, FALSE esetén az európai szektortábla használata
#' @return A szektor magyar neve
get_sectorname <- function(symbol, us = TRUE) {
  # A szimbólum egységesítése kis- és nagybetűre való tekintet nélkül
  symbol <- toupper(symbol)

  # A szimbólum indexének megkeresése és a magyar név visszaadása
  if (us) {
    idx <- match(symbol, toupper(sector_dict_us$symbol))
    return(sector_dict_us$sector_name_hu[idx])
  } else {
    idx <- match(symbol, toupper(sector_dict_eu$symbol))
    return(sector_dict_eu$sector_name_hu[idx])
  }
}
