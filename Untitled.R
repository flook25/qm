
N <- ((40 * 1000)/60) / (3.14*10)

## feed rate
f_r <- N * 0.20


A <- 20*0.5* (tan(90-118/2))


# The 'pi' constant is built into R.
# The result of (90 - 118/2) is 31 degrees.
A <- 20 * 0.5 * tan((90 - 118/2) * (pi / 180))