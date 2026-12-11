# 7COM1079 Team Research and Development Project - Group report (ds139)
# Dataset : Real Time Space Mission Dataset (Kaggle) - space_missions1.csv

# =============================================================================

library(tidyverse)

# ---- Data Loading 
missions <- read_csv("space_missions1.csv", show_col_types = FALSE)


cat("Rows:", nrow(missions), " Columns:", ncol(missions), "\n")
glimpse(missions)

# 2. Prepare the two variables used in the RQ 
# Independent variable : RocketStatus  (nominal: Active / Retired)
# Dependent variable   : MissionStatus (nominal: 1 = success, 0 = failure)

missions <- missions %>%
  mutate(
    RocketStatus  = factor(RocketStatus, levels = c("Active", "Retired")),
    MissionResult = factor(if_else(MissionStatus == 1, "Success", "Failure"),
                           levels = c("Success", "Failure"))
  )

cat("\nMissing values - RocketStatus:", sum(is.na(missions$RocketStatus)),
    " MissionResult:", sum(is.na(missions$MissionResult)), "\n")
