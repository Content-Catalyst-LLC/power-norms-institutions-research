# Legitimacy, Sanctions, and Institutional Code Summaries
#
# Educational R workflow using synthetic institutional coding data.
# This supports interpretive organization; it does not replace ethnographic
# context, participant categories, consent, or ethical judgment.

coding_data <- data.frame(
  excerpt_id = c("I001", "I001", "I002", "I002", "I003", "I003", "I004", "I004"),
  code = c("legitimacy", "ritual_authority", "informal_norm", "sanction", "rule_practice_gap", "gatekeeping", "trust", "mistrust"),
  institutional_setting = c(
    "synthetic_court",
    "synthetic_court",
    "synthetic_workplace",
    "synthetic_workplace",
    "synthetic_school",
    "synthetic_school",
    "synthetic_clinic",
    "synthetic_clinic"
  ),
  stringsAsFactors = FALSE
)

code_counts <- as.data.frame(table(coding_data$code))
names(code_counts) <- c("code", "count")

setting_counts <- as.data.frame(table(coding_data$institutional_setting))
names(setting_counts) <- c("institutional_setting", "count")

dir.create("articles/authority-legitimacy-moral-foundations-of-order/outputs", recursive = TRUE, showWarnings = FALSE)

write.csv(
  code_counts,
  "articles/authority-legitimacy-moral-foundations-of-order/outputs/institutional_code_counts.csv",
  row.names = FALSE
)

write.csv(
  setting_counts,
  "articles/authority-legitimacy-moral-foundations-of-order/outputs/institutional_setting_counts.csv",
  row.names = FALSE
)

png("articles/authority-legitimacy-moral-foundations-of-order/outputs/institutional_code_counts.png", width = 900, height = 600)
barplot(
  code_counts$count,
  names.arg = code_counts$code,
  las = 2,
  main = "Synthetic Institutional Code Summary",
  ylab = "Count"
)
dev.off()
