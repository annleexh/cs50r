temps <- c(60, 55, 50, 60, 60, 55, 65, 60, 60)

# matrix(df, nrow = x, ncol = y)
weather <- matrix(
  temps, 
  nrow = 3,
  ncol = 3
)

weather
weather[1, ] # 1st row
weather[, 1] # 1st col

# array(df, dim = length(data))
load("temps.Rdata")
temps

weather <- array(
  temps, 
  dim = c(3, 3, 3)
)

weather[, , 1] #1st matrix
weather[, 1, 1] #1st col of 1st matrix
weather[1, , 1] #1st row of 1st matrix