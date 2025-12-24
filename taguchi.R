## Taguchis's Loss function

A_0 <- 60 #Loss
delta_0 <- 200 # function limit

k <- A_0 / delta_0^2

## minimize wear smaller better

shot_blast <- c(90, 130, 50, 40, 80, 80, 70, 50)
sandpaper <- c(30, 50, 50 , 40, 40, 20, 10, 40)

sum_of_squares_value_c1 <- sum(shot_blast^2)
sum_of_squares_value_c2 <- sum(sandpaper^2)
n <- 8

## MSD for case is sum_of_squares_value / sample size

msd_c1 <- sum_of_squares_value_c1 / 8
msd_c2 <- sum_of_squares_value_c2 / 8


## find the average loss
L_a1 <- k * msd_c1
L_a2 <- k * msd_c2

print(L_a1)
print(L_a2)



## hi 
print("hi")
