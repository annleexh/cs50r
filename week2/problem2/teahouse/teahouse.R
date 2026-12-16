# create df
tea <- data.frame(
  Light = c("Green", "Chamomile"),
  Bold = c("Black", "Rooibos"),
  row.names = c("Yes", "No")
)

View(tea)

flavor <- readline("Flavor (Light/ Bold):")
caffeine <- readline("Caffeine (Yes/ No):")

valid_flavor <- flavor %in% c("Light", "Bold")
valid_caffeine <- caffeine %in% c("Yes", "No")

if (!valid_flavor && !valid_caffeine) {
  print("Please enter a valid Flavor (Light or Bold) and Caffeine (Yes or No).")
} else if (!valid_flavor) {
  print("Invalid flavor. Please choose Flavor: Light or Bold.")
} else if (!valid_caffeine) {
  print("Invalid caffeine choice. Please choose Caffeine: Yes or No.")
} else {
  flavor_choice <- which(colnames(tea) == flavor)
  caffeine_choice <- which(rownames(tea) == caffeine)
  reco <- tolower(tea[caffeine_choice, flavor_choice])
  print(paste("You might like", reco, "tea."))
}