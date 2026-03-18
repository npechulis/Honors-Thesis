library(dplyr)
library(dplyr)
library(lubridate)


### DATA CLEANING

load("boastLogs.RData")
data <- boastLogs
data$`Correct Response` <- ifelse(
  data$`Correct Response` == "", 
  "",
  as.integer(data$`Correct Response` == "true")
)

#data <- data %>%
  #filter(Activity %in% c("Max_Likelihood_Est", "Matching_Distributions", "Inference_for_Means", "Bias_and_Reliability", "Hypothesis_Testing_Game"))

# just bias and reliability
data <- data %>%
  filter(Activity %in% c("Bias_and_Reliability"))


data <- data %>%
  filter(year(timestamp) %in% c(2025, 2026))


### Preliminary Testing

library(rjags)

# create activity and feedback style fields
data$activity_style <- NA
data$activity_style[data$Activity %in% c("Matching_Distributions", "Hypothesis_Testing_Game")] <- "Minigame"
data$activity_style[data$Activity %in% c("Maximum_Likelihood_Estimation", "Bias_and_Reliability")] <- "Interactive Challenge"
data$activity_style[data$Activity %in% c("Inference_for_Means")] <- "Quiz"

activity <- as.character(data$Activity)
data$feedback_style <- NA
data$feedback_style[data$Activity %in% c("Matching_Distributions", "Maximum_Likelihood_Estimation")] <- "Optional Hint"
data$feedback_style[data$Activity %in% c("Hypothesis_Testing_Game", "Inference_for_Means", "Bias_and_Reliability")] <- "Right/Wrong"










