# load csv
votes <- read.csv('votes.csv')

View(votes)

colnames(votes)
rownames(votes)

#1 by candidates
total_votes <- c() # empty vector
for (candidate in rownames(votes)) {
  total_votes[candidate] <- sum(votes[candidate, ])
}

print(total_votes)

#2 by method
total_votes <- c() # empty vector
for (method in colnames(votes)) {
  total_votes[method] <- sum(votes[, method])
}

print(total_votes)

# functional programming
# apply(df, MARGIN = x, FUN = sum); where x is 1: rows, 2: cols
votes <- read.csv('votes.csv')
by_candidate <- apply(votes, MARGIN = 1, FUN = sum) # sum by row
by_method <- apply(votes, MARGIN = 2, FUN = sum) # sum by col

# sort(df, decreasing = FALSE, na.last = NA)
sort(by_candidate, decreasing = TRUE)