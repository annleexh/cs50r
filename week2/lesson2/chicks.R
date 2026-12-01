chicks <- read.csv("chicks.csv")

# variables
nrow(chicks) # 18 rows
ncol(chicks) # 3 columns
colnames(chicks)

# na.rm = TRUE : remove NA value
mean_weight <- mean(chicks$weight, na.rm = TRUE) 
print(paste('The average weight of all chicks:', mean_weight, 'grams'))

casein_chicks <- chicks[c(1,2,3), ] #1 select by rows
casein_chicks <- chicks[1:3, ] #2 select by index
casein_chicks <- chicks[chicks$feed == 'casein',] #3 select by unique value
mean(casein_chicks$weight)

#logical functions: is.infinite, is.na, is.nan, is.null ; result -> (T)rue, (F)alse
# is.na() -> TRUE for na values, else FALSE
filter <- !is.na(chicks$weight) # !is.na() -> FALSE for na values, else TRUE
chicks <- chicks[filter, ]

# which() -> return indexes that evaluates to TRUE, automatically ignoring NA values
which(!is.na(chicks$weight)) 

# subset(df, logical exp., select, drop = FALSE) -> logical exp. : NA are automatically dropped, select : columns to keep or drop
chicks <- subset(chicks, !is.na(weight)) # no $, same output as chicks <- chicks[!is.na(chicks$weight), ]
View(chicks)

soybean_chicks <- subset(chicks, feed == 'soybean')

rownames(chicks) # bfr: not in sequential order
rownames(chicks) <- NULL # aft: reset row indexes sequentially
rownames(chicks)

chicks <- read.csv("chicks.csv")
# as.integer(TRUE) = 1, as.integer(FALSE) = 0 
#total no. of na in dataset
sum(is.na(chicks$weight))