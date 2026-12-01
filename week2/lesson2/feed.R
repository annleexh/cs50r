# read and clean data
chicks <- read.csv("chicks.csv")
chicks <- subset(chicks, !is.na(weight))

# determine feed options
# unique() -> return only the distinct values in the order they first appear
feed_options <- unique(chicks$feed) 

# format options
formated_options <- paste0(1:length(feed_options), ". ", feed_options)
formated_options

# same as formatted_options
# cat("1.", feed_options[1], "\n")
# cat("2.", feed_options[2], "\n")
# cat("3.", feed_options[3], "\n")
# cat("4.", feed_options[4], "\n")
# cat("5.", feed_options[5], "\n")
# cat("6.", feed_options[6], "\n")

# escape characters
#1 \n : the escape sequence used inside cat() to insert a line break
#2 \t : the escape sequence used inside char. strings to insert a horizontal tab (e.g., "Column1\tColumn2")

# prompt user with options
# cat() -> concatenate and print text w/o " " or index numbers, \n : insert a line break
cat(formated_options, sep ="\n")
feed_choice <- as.integer(readline("Feed type:")) 

# conditionals : if, else if, else
# handle invalid input
if (feed_choice < 1 || feed_choice > 6) { # || single value not vector
  cat("Invalid choice.")
} else {
  # print selected option
  selected_feed <- feed_options[feed_choice]
  print(subset(chicks, feed == selected_feed))
}