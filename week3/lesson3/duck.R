# loops
#1 repeat
i <- 3
repeat  { # infinite loop
  print('quack!\n')
  i <- i - 1
  if(i == 0) {
    break # exit from loop
  } else {
    next # next iteration of loop
  }
}

#2 while
i <- 1
while (i <= 3) {
  print('quack!\n')
  i <- i - 1
}

#3 for
for (i in 1:3) { # i loop over list
  cat('quack\n')
}