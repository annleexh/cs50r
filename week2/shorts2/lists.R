# create a vector of names
names <- c("Alice", "Bob", "Charlie")

# create a vector of ages
ages <- c(19, 45, 31)

people <- list(names, ages)

# obtain values
people[1] # indexing
people[[1]] # extracting elem from list

people[[1]][1] # extract first elem "Alice"
people[[2]][2] # extract fifth elem "45"

names(people) <- c("names", "ages") # assign row names

people$names # people[[1]]
people$ages # people[[2]]

df <- data.frame(people)
df