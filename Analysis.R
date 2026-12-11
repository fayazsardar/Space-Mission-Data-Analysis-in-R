# 7COM1079 Team Research and Development Project - Group report (ds139)
# Dataset : Real Time Space Mission Dataset (Kaggle) - space_missions1.csv

# =============================================================================

library(tidyverse)

# ---- Data Loading 
missions <- read_csv("space_missions1.csv", show_col_types = FALSE)


cat("Rows:", nrow(missions), " Columns:", ncol(missions), "\n")
glimpse(missions)
