# load csv file
bus <- read.csv("bus.csv")
rail <- read.csv("rail.csv")

# view csv
# View(bus)
# View(rail)

# column names
colnames(bus)
colnames(rail)

# combine df
mbta <- rbind(bus, rail)

# add reliability column
mbta$reliability <- mbta$numerator / mbta$denominator
# View(mbta)

# get user input
route <- readline("Route:")

if (route %in% unique(mbta$route)) {
  # index
  peak_index <- which(mbta$route == route & mbta$peak == 'PEAK')
  offpeak_index <- which(mbta$route == route & mbta$peak == 'OFF_PEAK')
  
  # mean reliability
  peak_mean <- round(mean(mbta$reliability[peak_index]) * 100, digits = 0)
  offpeak_mean <- round(mean(mbta$reliability[offpeak_index]) * 100, digits = 0)
  
  # output
  print(paste0("Route is on Time ", peak_mean, "% of the time during peak hours."))
  print(paste0("Route is on Time ", offpeak_mean, "% of the time during off-peak hours."))
} else {
  print("Please enter a valid route")
}