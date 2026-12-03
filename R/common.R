
library(tidyverse)


start_date = "2008-01-01"
end_date = Sys.Date()


common_paths <- list(
  path_output = "output",

  path_raw_us = "data/raw/us",
  path_raw_eu = "data/raw/eu",
  
  path_processed_us = "data/processed/us",
  path_processed_eu = "data/processed/eu",
  
  path_strategy_us = "data/strategy/us",
  path_strategy_eu = "data/strategy/eu"
)

paths <- c(common_paths$path_output,
           common_paths$path_raw_us,
           common_paths$path_raw_eu,
           common_paths$path_processed_us,
           common_paths$path_processed_eu,
           common_paths$path_strategy_us,
           common_paths$path_strategy_eu)


# Create missing subfolders
for (path in paths) {
  path_full <- here::here(path)
  if (!dir.exists(path_full)) {
    dir.create(path_full, recursive = TRUE)
  }
}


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
                     "Közművek", "Ingatlanpiac")
)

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
                     "Ipari Javak & Szolgáltatások", "Építőipar", "Nyersanyagok",
                     "Vegyipar", "Energia", "Közművek")
)


#' #' Create missing subfolders
#' #' 
#' create_missing_subfolders <- function() {
#'   paths <- c(path_raw_us, path_raw_eu, path_processed_us, path_processed_eu)
#'   for(p in paths) {
#'     path <- here::here(p)
#'     if (!dir.exists(path)) {
#'       dir.create(path, recursive = TRUE)
#'     }
#'   }
#' }




#' Get the name of the sector by symbol
#'
#' @param symbol symbol of the sector
#' @param us US if TRUE else EU
#' @return Name of the sector
get_sectorname <- function(symbol, us = TRUE) {
  symbol <- toupper(symbol)

  # Get the index of the symbol
  if (us) {
    idx <- match(symbol, toupper(sector_dict_us$symbol))
    return(sector_dict_us$sector_name_hu[idx])
  } else {
    idx <- match(symbol, toupper(sector_dict_eu$symbol))
    return(sector_dict_eu$sector_name_hu[idx])
  }
}
