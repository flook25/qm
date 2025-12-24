## I choose the c_m,c_mk since it a short-term data "Thirty consecutively manufactured units"

## Given data
target <- 9.00
usl <- 9.25
lsl <- 8.75
s_mean <- 9.10
sd <- 0.06


## Calculate the cm = telerance band / nature spred

c_m <- (usl-lsl)/ (6*sd) ## c_m according to the standard is safty to proceed


## Calculate the cmk = min(usl-x_bar/3sd, lsl-x_bar/3sd )

c_mk <- min((usl-s_mean)/(3*sd), (s_mean-lsl)/(3*sd)) ## it is not saft to produce

