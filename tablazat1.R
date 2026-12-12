library(tidyverse)
library(modelsummary)
library(gt)
library(flextable)

# 1. Adatok létrehozása soronként olvasható tribble formátumban
eredmenyek <- tribble(
  ~Portfólió, ~`Éves hozam\n(%)`, ~`Szórás\n(%)`, ~`Sharpe-ráta`, ~`Alfa (CAPM)\n(%)`,
  "Benchmark",                 9.02, 15.67, 0.55, "",
  "Relative strength top3",   11.70, 15.66, 0.71, "2.96",
  "Relative strength median",  9.24, 15.69, 0.56, "0.19",
  "Dual Momentum",             9.78, 13.32, 0.67, "3.06"
)

# 2. Megjelenítés akadémiai stílusban
datasummary_df(
  eredmenyek,
  output = "flextable"
) |> 
  font(fontname = "Times New Roman", part = "all") |>
  fontsize(size = 10, part = "all") |>
  autofit()

#save_as_docx(ft, path = "ket_soros_fejlec.docx")
