# load csv file
authors <- read.csv("authors.csv")
books <- read.csv("books.csv")

# view csv
View(authors)
View(books)

# column names
colnames(authors)
colnames(books)

# the writer
w_index <- which(books$author == "Mia Morgan")
print(paste("The Writer is looking for:", books$title[w_index]))

# the musician
m_index <- which(books$year == "1613" & books$topic == "Music")
print(paste("The Musician is looking for:", books$title[m_index]))

# the traveler 
t_index <- which((books$author == "Lysandra Silverleaf" | books$author == "Elena Petrova") & books$year == "1775")
print(paste("The Traveler is looking for:", books$title[t_index]))

# the painter
p_index <- which(books$topic == "Art" & (books$pages >= 200 & books$pages <= 300) & (books$year == 1990 | books$year == 1992) & books$year != 1991)
print(paste("The Painter is looking for:", books$title[p_index]))

# the scientist
s_index <- which(grepl("Quantum Mechanics", books$title)) # grepl(pattern, df, ignore.case = FALSE, fixed = FALSE)
print(paste("The Scientist is looking for:", books$title[s_index]))

# the teacher
a_index <- which(authors$hometown == "Zenthia")
a_name <- authors$author[a_index]

t_index <- which(
  (books$author %in% a_name) & # %in% checks whether elem from left vector appear anywhere in thr right vector
  (books$topic == "Education") & 
  (books$year > 1700)
)
t_index
print(paste("The Teacher is looking for:", books$title[t_index]))