#
# Diagramtémák
#


theme_thesis_basic <- function() {
  theme_minimal() %+replace% 
  theme(
    # A jelmagyarázat a diagram alján jelenik meg
    legend.position = "bottom",
    # A főcím középre igazítása és kiemelése
    plot.title = element_text(face = "bold", size = 14, hjust = 0.5),
    # Az alcím középre igazítása
    plot.subtitle = element_text(size = 12, hjust = 0.5)
  )
}

theme_thesis_corrmatrix <- function() {
  theme_minimal() %+replace% 
  theme(
    # A vízszintes tengely címkéinek elforgatása
    axis.text.x = element_text(angle = 45, vjust = 1, hjust = 1, face = "bold"),
    # A függőleges tengely címkéinek kiemelése
    axis.text.y = element_text(face = "bold"),
    panel.grid.major = element_blank(),
    panel.border = element_blank(),
    panel.background = element_blank(),
    axis.ticks = element_blank(),
    plot.title = element_text(face = "bold", size = 14, hjust = 0.5),
    plot.subtitle = element_text(hjust = 0.5, size = 10, color = "gray30")
  )
}
