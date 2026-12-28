# yearly growth of visitors
calculate_growth_rate <- function(years, visitors) {
  latest_idx <- which(years == max(years))
  first_idx <- which(years == min(years))
  
  visitors_diff <- visitors[latest_idx] - visitors[first_idx]
  years_diff <- years[latest_idx] - years[first_idx]
  
  avg_yearly_growth <- visitors_diff / years_diff
  return(avg_yearly_growth)
}

# predicted no. of visitors in given year
predict_visitors <- function(years, visitors, year) {
  latest_idx <- which(years == max(years))
  latest_yr <- years[latest_idx]
  latest_visitors <- visitors[latest_idx]
  predicted_yearly_visitors <- latest_visitors + (year - latest_yr) * calculate_growth_rate(years, visitors)
  return(predicted_yearly_visitors)
}

visitors <- read.csv("visitors.csv")
year <- as.integer(readline("Year: "))
predicted_visitors <- predict_visitors(visitors$year, visitors$visitors, year)
cat(paste0(predicted_visitors, " million visitors\n"))