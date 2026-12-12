#
# Diagramtémák
#


theme_thesis <- function() {
  theme_minimal(base_size = 12) +
    theme(
      # Címek és tengelyfeliratok
      plot.title = element_blank(),
      plot.subtitle = element_blank(),
      plot.caption = element_blank(),
      axis.title = element_text(face = "bold", size = 10),
      
      # Rácsvonalak
      panel.grid.minor = element_line(color = "gray88", linewidth = 0.3, linetype = "dashed"),
      panel.grid.major.x = element_line(color = "gray80", linewidth = 0.5, linetype = "solid"),
      panel.grid.major.y = element_line(color = "gray80", linewidth = 0.5, linetype = "solid"),
      
      # Jelmagyarázat
      legend.position = "top",
      legend.title = element_blank(),
      
      # Tengelyvonalak hozzáadása
      axis.line.x = element_line(color = "gray40", linewidth = 0.5),
      axis.line.y = element_line(color = "gray40", linewidth = 0.5)
    )
}
