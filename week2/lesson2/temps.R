# Rdata to store R data structure
temps <- c(15, -15, 20, -20, 33, 43, 65, 38, 26, 31, 35, 14, 24, 39, 28, 18, 12, 5, 35, 26, 44, 21, 7, 14, 14, 31, 35, 5, 16, 19, 27)
save(temps, file = "temps.RData")

# outliers
temps[c(2, 4, 7)] # get multiple values, give index as inputs
temps[-c(2, 4, 7)] # remove values in these indexes

# relational operators: result -> (T)rue, (F)alse
#1 == : equal to; != : not equal to
#2 >  : greater than; >= : greater than or equal to
#3 <  : less than; <= : less than or equal to

# logical operators: 
#4 & (ampersand) : AND for vectors of logicals; && : for single value 
#5 | (pipe) : OR for vectors of logicals; || : for single value  

# return TRUE/FALSE if condition is fulfilled
temps[temps < 0 | temps > 60] 

# which() -> return indexes that evaluates to TRUE, automatically ignoring NA values
which(temps < 0 | temps > 60) 

# any() -> check if any value outlier, return TRUE/FALSE
any(temps < 0 | temps > 60) 

# all() -> check if all value outlier, return TRUE/FALSE
all(temps < 0 | temps > 60) 

# same output: outliers
temps[(temps <0 | temps > 60)]
temps[which(temps <0 | temps > 60)]

filter <- (temps < 0 | temps > 60) # gives a vector of TRUE and FALSE
temps[filter]

# same output: exclude outliers
temps[!(temps <0 | temps > 60)]
temps[-which(temps <0 | temps > 60)]

filter <- !(temps < 0 | temps > 60) # gives a vector of TRUE and FALSE
temps[filter]

no_outliers <- temps[!(temps < 0 | temps > 60)]
outliers <- temps[(temps < 0 | temps > 60)]

# create and save the data structure
save(no_outliers, file='no_outliers.RData')
save(outliers, file='outliers.RData')