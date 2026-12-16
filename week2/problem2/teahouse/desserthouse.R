# create df
dessert <- data.frame(
  Light = c("Milk pudding", "Osmanthus jelly"),
  Bold = c("Black sesame paste", "Chendol"),
  row.names = c("Hot", "Cold")
)

flavor <- readline("Flavor (Light/ Bold):")
temp <- readline("Temp (Hot/ Cold):")

valid_flavor <- flavor %in% c("Light", "Bold")
valid_temp <- temp %in% c("Hot", "Cold")

if (!valid_flavor && !valid_temp) {
  print("Please enter a valid Flavor (Light or Bold) and Temp (Hot or Cold).")
} else if (!valid_flavor) {
  print("Invalid flavor. Please choose Flavor: Light or Bold.")
} else if (!valid_temp) {
  print("Invalid temp choice. Please choose Temp : Hot or Cold.")
} else {
  flavor_choice <- which(colnames(dessert) == flavor)
  temp_choice <- which(rownames(dessert) == temp)
  reco <- tolower(dessert[temp_choice, flavor_choice])
  print(paste("You might like", reco))
}