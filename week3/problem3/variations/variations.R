random_character <- function() {
  # sample(x, size, replace = FALSE, prob = NULL) -> in this case: x = letters, size = 1
  # letters: vector of 26 lowercase letters a–z
  
  # return a random letter
  return(sample(letters, 1))
}

print_sequence <- function(length) {
  # print a random sequence of specified length
  for (i in (1: length)) {
    cat(random_character(), sep = "")
    
    # suspend execution for a specified interval (seconds)
    Sys.sleep(0.25)
  }
}

print_sequence(20)