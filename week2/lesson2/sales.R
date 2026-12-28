Q1 <- read.csv('Q1.csv')
Q1$quarter <- "Q1" # add column labelling each row as Q1's data "Q1" bfr combining

Q2 <- read.csv('Q2.csv')
Q2$quarter <- "Q2" 

Q3 <- read.csv('Q3.csv')
Q3$quarter <- "Q3" 

Q4 <- read.csv('Q4.csv')
Q4$quarter <- "Q4" 

# rbind() -> row-bind / stack rows (Eg. Q1 top, Q2 below, etc.)
sales <- rbind(Q1, Q2, Q3, Q4)

colnames(sales)

# ifelse(test, yes, no) -> test : logical exp., yes : label if TRUE, no : label if FALSE
sales$value <- ifelse(sales$sale_amount > 100, "High Value", "Regular")
View(sales)