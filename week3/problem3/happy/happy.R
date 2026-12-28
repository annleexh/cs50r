# load all csvs and combine into one df
load_csv <- function(filename) {
  data <- data.frame() # empty df
  
  for (file in filename) {
    year_data <- read.csv(file)
    year_data$score <- round(apply(year_data[, 2:8], MARGIN = 1, FUN = sum), 2) # sum by rows, round to 2 dp
    year_data$year <- sub("\\.csv$", "", basename(file)) # label year in df
    data <- rbind(data, year_data) 
  }
  
  return(data)
}

# prints score/ "data unavailable" based on user's input (country_name)
country_result <- function(country_name, data) {
  
  # check if country_name in df
  if (country_name %in% unique(data$country)) {
    
    # create subset of matching country_name
    country_data <- subset(data, country == country_name)
    
    # format "country_name (year) : score"
    formatted_result <- paste0(country_data$country, "(", country_data$year, "): ", country_data$score)
    
    # print result, sep by new line
    cat(formatted_result , sep = "\n")
  }
  else {
    # sort unique years in ascending order
    years <- sort(unique(data$year))
    
    # format "country_name (years) : data unavailable"
    formatted_result <- paste0(rep(country_name, times = length(years)), "(", years, "): ", rep("data unavailable", times = length(years)))
    
    # print result, sep by new line
    cat(formatted_result , sep = "\n")
  }
}

# char vector of yearly csv to load
csv_files <- c("2020.csv", "2021.csv", "2022.csv", "2023.csv", "2024.csv")

# load and combine all csv into "data"
data <- load_csv(csv_files)

# prompt user; trim spaces, lowercase, then title case input (e.g. "united states" -> "United States")
country <- tools::toTitleCase(tolower(trimws(readline("Country: "))))

# print result for entered country
country_result(country, data)