#1 define function
get_votes <- function() {
  votes <- as.integer(readline("Enter votes: "))
  return(votes)
}

mario <- get_votes()
peach <- get_votes()
bowser <- get_votes()

total <- sum(mario, peach, bowser)
cat("Total votes:", total)

#2 add prompt in function
get_votes <- function(prompt = "Enter votes: ") { # default: enter votes
  votes <- as.integer(readline(prompt))
  # remove return(votes) as function() by default returns last computed value
}

mario <- get_votes(prompt = "Mario: ") # mario overrides enter votes
peach <- get_votes(prompt = "Peach: ")
bowser <- get_votes(prompt = "Bowser: ")

total <- sum(mario, peach, bowser)
cat("Total votes: ", total)

# scope
#1 global envt. : mario, peach, bowser, total; get_votes function is viewed as a black box
#2 get_votes : votes, prompt *only defined in the scope of get_votes function

#3 suppressWarnings: avoid warning outputs
get_votes <- function(prompt = "Enter votes: ") {
  votes <- suppressWarnings(as.integer(readline(prompt)))
  if (is.na(votes)) {
    return(0)
  }
  else {
    return(votes)
  }
}

mario <- get_votes(prompt = "Mario: ")
peach <- get_votes(prompt = "Peach: ")
bowser <- get_votes(prompt = "Bowser: ")

total <- sum(mario, peach, bowser)
cat("Total votes: ", total)

#4 if else
get_votes <- function(prompt = "Enter votes: ") {
  votes <- suppressWarnings(as.integer(readline(prompt)))
  ifelse(is.na(votes), 0, votes)
}

mario <- get_votes(prompt = "Mario: ")
peach <- get_votes(prompt = "Peach: ")
bowser <- get_votes(prompt = "Bowser: ")

total <- sum(mario, peach, bowser)
cat("Total votes: ", total)

#6 repeat loop
get_votes <- function(prompt = "Enter votes: ") {
  repeat {
    votes <- suppressWarnings(as.integer(readline(prompt)))
    if (!is.na(votes)) { # if votes is NOT na
      return(votes) # by default breaks out of loop
    }
  }
}

total <- 0
for (i in c("mario", "peach", "bowser")) {
  votes <- get_votes(prompt = paste0(i, ": "))
  total <- total + votes
}

cat("Total votes:", total)