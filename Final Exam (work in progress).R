## ECN 377 - R RECIPE CARD  |  question type -> the R lines that answer it
## ------------------------------------------------------------------
## How to use: find the kind of question you are asked, copy its recipe, and replace the
## example numbers with the numbers in the question. Sections 7-9 reuse x, y and reg from section 6.
## Round final answers to the hundredths:  round(answer, 2)
## Add your own recipes at the bottom as the course goes on.
## ------------------------------------------------------------------
install.packages("wooldridge")
library(wooldridge)


## ================= 1. SAMPLE STATISTICS (data you are given) =================
x <- c(2, 5, 9, 4)                      # type the data as a vector
y <- c(3, 7, 8, 6)
length(x)                               # sample size n
sum(x)                                  # sum of the x's
mean(x)                                 # sample mean  (x-bar)
var(x)                                  # sample variance  (divides by n - 1)
sd(x)                                   # sample standard deviation = sqrt(var(x))
cov(x, y)                               # sample covariance
cor(x, y)                               # sample correlation (between -1 and 1, no units)

## Correlation from pieces:  cor = cov / (sd_x * sd_y)
sxy <- 6
sx <- 3                                 # careful: is this a standard deviation ...
vy <- 16                                # ... or a variance? sd = sqrt(variance)
sxy / (sx * sqrt(vy))

## A vector of n numbers: the first is a, the other n - 1 all equal b
n <- 12
a <- 30
b <- 6
(a + (n - 1) * b) / n                   # sample mean


## ================= 2. LINES, CHANGES, PERCENTS =================
## y = b0 + b1*x1 + b2*x2:  change in y = b1*(change in x1) + b2*(change in x2)
## (the intercept never matters for a CHANGE, and a FALL is a negative change)
b1 <- 2.5
b2 <- -1.2
b1 * 3 + b2 * (-5)                      # x1 rises by 3, x2 falls by 5

## Percent change vs percentage-point change
old <- 4.2
new <- 5.1
100 * (new - old) / old                 # percent change  (21.43)
new - old                               # percentage-point change  (0.9)


## ================= 3. A RANDOM VARIABLE FROM A PROBABILITY TABLE =================
# EX X has the probability table below. Find Var(3X − 5). (round to the hundredths)
#x	0	1	2	3
#P(X = x)	0.1	0.4	0.3	0.2

xv <- c(0, 1, 2, 3)                      # values X can take
p <- c(0.1, 0.4, 0.3, 0.2)               # their probabilities (must sum to 1)
EX <- sum(p * xv)                        # E[X]
EX2 <- sum(p * xv^2)                     # E[X^2]
VarX <- EX2 - EX^2                       # Var(X) = E[X^2] - (E[X])^2

VarX * 3^2                               # Multiply by the Leading Term squared



sqrt(VarX)                              # sd(X) (To find Standard Deviation)

## Conditional versions: same recipe, using the probabilities GIVEN X = x
yv <- c(10, 20, 40)
pc <- c(0.5, 0.3, 0.2)
EYx <- sum(pc * yv)                     # E[Y | X = x]
sum(pc * yv^2) - EYx^2                  # Var(Y | X = x)


## ================= 4. RULES FOR E, Var, Cov (no data needed) =================
EX <- 2
EX2 <- 13
a <- 3
b <- -4
a * EX + b                              # E[aX + b] = a E[X] + b          (the MEAN)
a^2 * (EX2 - EX^2)                      # Var(aX + b) = a^2 Var(X)         (b drops out)
abs(a) * sqrt(EX2 - EX^2)               # sd(aX + b) = |a| sd(X)           (not the mean!)

VarX <- 4
VarY <- 9
CovXY <- -1.5
a <- 2
c2 <- -1                                # coefficient on Y: "2X - Y" means c2 = -1
a^2 * VarX + c2^2 * VarY + 2 * a * c2 * CovXY   # Var(aX + c2*Y)  (watch the signs)


## ================= 5. TWO RANDOM VARIABLES FROM A JOINT TABLE =================
## Population formulas WEIGHT BY THE PROBABILITIES. cor(xv, yv) would ignore them: wrong here.
xv <- c(1, 2, 3, 6)
yv <- c(3, 4, 8, 9)
p <- c(0.1, 0.4, 0.3, 0.2)
EX <- sum(p * xv)
EY <- sum(p * yv)
CovXY <- sum(p * xv * yv) - EX * EY     # Cov = E[XY] - E[X]E[Y]
VarX <- sum(p * xv^2) - EX^2
VarY <- sum(p * yv^2) - EY^2
CovXY / sqrt(VarX * VarY)               # (This gives Cor(X, Y))
CovXY / VarX                            # This gives population regression slope beta1


## ================= 6. OLS BY HAND (a small sample) =================
x <- c(1, 3, 4, 6, 8)
y <- c(2, 5, 4, 9, 10)
b1 <- cov(x, y) / var(x)                # slope = cov(x, y) / var(x)
b0 <- mean(y) - b1 * mean(x)            # intercept = ybar - b1 * xbar
reg <- lm(y ~ x)                        # same numbers from lm()
reg$coefficients

## From summary numbers instead of data
r <- 0.6
sx <- 2
sy <- 5
r * sy / sx                             # slope = cor * sd_y / sd_x  (= cov / var_x)


## ================= 7. PREDICTION, CHANGE, RESIDUALS  (uses x, y, reg from section 6) =================
b0 <- reg$coefficients[[1]]             # save the estimates as plain numbers (do not round them yet)
b1 <- reg$coefficients[[2]]             # [[ ]] drops the label, so results do not print as "(Intercept)"
b0 + b1 * 6                             # predicted y at x = 6  (fitted value)
b1 * 4                                  # predicted CHANGE in y when x rises by 4
reg$fitted.values[3]                    # fitted value of observation 3
reg$residuals[3]                        # residual of observation 3 = actual - fitted
y[3] - (b0 + b1 * x[3])                 # the same residual, by hand


## ================= 8. OLS PROPERTIES (answers you can give without computing) =================
sum(reg$residuals)                      # always 0  (R may print something like -8.7e-15: that IS 0)
sum(x * reg$residuals)                  # always 0
b0 + b1 * mean(x)                       # (xbar, ybar) is on the OLS line: this equals mean(y)
-sum(c(1.2, -0.5, 2.1, -1.4))           # missing residual = minus the sum of the others
## OLS = the line with the SMALLEST sum of squared residuals (least squares)


## ================= 9. SST, SSE, SSR, R^2  (uses y, reg from section 6) =================
SST <- sum((y - mean(y))^2)             # total variation
SSR <- sum(reg$residuals^2)             # unexplained
SSE <- SST - SSR                        # explained
SSE / SST                               # R^2 = 1 - SSR / SST
summary(reg)$r.squared                  # check
100 * summary(reg)$r.squared            # "what percentage is explained?" -> a percent

## From summary numbers instead of data
n <- 25
s2y <- 16
(n - 1) * s2y                           # SST = (n - 1) * sample variance of y
SSE0 <- 90
R20 <- 0.3
SSE0 / R20 - SSE0                       # SSR, from SSE and R^2  (SST = SSE / R^2)


## ================= 10. REAL DATA (wooldridge) =================
data("wage1")
nrow(wage1)                             # sample size
mean(wage1$wage)                        # a column with $
reg1 <- lm(wage ~ tenure, data = wage1) # y ~ x, data = the dataset
reg1$coefficients
reg1$residuals[2]                       # residual of the worker in row 2
mean(wage1$wage[wage1$educ == 12])      # average wage among workers with educ = 12


## ================= 11. UNITS OF MEASUREMENT =================
data("ceosal1")
reg2 <- lm(salary ~ roe, data = ceosal1)               # salary in $1000s
reg2$coefficients                                      # before: 963.19 and 18.50
ceosal1$salarydol <- 1000 * ceosal1$salary             # y times c:  b0 and b1 times c
lm(salarydol ~ roe, data = ceosal1)$coefficients
ceosal1$roedec <- ceosal1$roe / 100                    # x times c:  b1 divided by c, b0 same
lm(salary ~ roedec, data = ceosal1)$coefficients
## R^2 does not change when units change


## ================= 12. LOGS (Table 2.3) =================
reg3 <- lm(log(wage) ~ educ, data = wage1)             # log-level
100 * reg3$coefficients[[2]]            # % change in wage from +1 year of educ
reg4 <- lm(log(salary) ~ log(sales), data = ceosal1)   # log-log
reg4$coefficients[[2]]                  # elasticity: % change in salary from +1% sales
reg5 <- lm(salary ~ log(sales), data = ceosal1)        # level-log
reg5$coefficients[[2]] / 100            # change in salary ($1000s) from +1% sales
##   level-level:  change in y   = b1 * (change in x)
##   log-level:    % change in y = 100 * b1 * (change in x)
##   level-log:    change in y   = (b1 / 100) * (% change in x)
##   log-log:      % change in y = b1 * (% change in x)


## ================= MY RECIPES (add your own below) =================
# E[X] = 5 and E[X²] = 34. Find the standard deviation of -5X + 7. (round to the hundredths)

EX = 5
EX2 = 34
VarX <- EX2 - EX^2                      # Var(X) = E[X^2] - (E[X])^2
sqrt(VarX)                              # sd(X)  Mulitply by the term in front of the X value (5 in example)



# Given Var(X) = 10, Var(Y) = 7, and Cov(X,Y) = -2.8. Find Var(4x + 2Y)

VarX <- 11                        
VarY <- 11
CovXY <- -9.5
a <- 4
b <- 4                         
a^2 * VarX + (b^2) * VarY + 2 * a * b * CovXY   


# Sample Correlation between x and y

S_xy = 2
S_x = 4
S_y2 = 4
S_y = sqrt(S_y2)
S_xy / (S_x * S_y) 


#Find the OLS Residuals                       #cov(x,y) / var(x)
x = c(1,2,3,4,11)
y = c(1,6,9,13,8)
reg = lm(y ~ x)                               #Might have to change the regression to y ~ x or x ~ y
reg$residuals[5]



# Last Residual -> All Residuals sum to zero so add all of them up and then that's your number (negative)

2 + 0.9 - 0.2 - 0.6

# Given SSE, and R2. Find the sum of squared residuals SSR
SSE = 203
R2 = 0.2
SST = SSE / R2        # SSR, from SSE and R^2  (SST = SSE / R^2) Then lets us find SSR // SSR = SST - SSE
SST

SSR = SST - SSE
SSR

#Under SLR1–SLR5, the error standard deviation is σ = 5. A sample has the five x values (2,6,8,9,10). Find sd(β̂1). (round to the hundredths) 
x = c(1,2,3,5,9)
sigma = 6
SST_x = sum((x - mean(x))^2)
sigma/sqrt(SST_x)
round(sigma/sqrt(SST_x),2)

#Error of Variance (Sigma hat squared)
SSR = 41
n = 13
sigma_hat2 = SSR / (n - 2)
sigma_hat2

#Finding residual
library(wooldridge)
data(wage1)
reg = lm(wage ~ tenure, data = wage1)
reg$residuals[32]

#A simple regression on n = 17 observations has 
#SSR = 257 and SSTx = 67. Find the standard error 
#se(β̂1). (round to the hundredths)

#se(β̂1)= sigma_hat /sqrt(SST_x)
n = 21
SSR = 577
SST_x = 119
sigma_hat = sqrt(SSR / (n - 2))
se = sigma_hat / sqrt(SST_x)
round(se, 2)

library(wooldridge)
data(wage1)
reg=lm(wage ~ tenure, data = wage1)
reg$residuals[49]
round(reg$residuals[49],2)

data(ceosal1)
reg = lm(log(salary) ~ roe, data = ceosal1)
reg$coefficients
100 * reg$coefficients * 3



x = c(6,11,43)
y = c(.4, .4, .2)

4 * sum(x*y) + 1


data("ceosal1")
reg = lm(log(salary) ~ roe, data = ceosal1)
100 * reg$coefficients * 10


data(ceosal1)
reg = lm(salary ~ log(sales), data = ceosal1)
(reg$coefficients / 100) * 12

data(wage1)
reg = lm(wage ~ educ + exper + tenure, data = wage1)
se(reg)


sqrt(206 / 26) / sqrt(38)

data(wage1)
reg = lm(wage ~ educ + exper + tenure, data = wage1)
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b2 = reg$coefficients[3]
b3 = reg$coefficients[4]

b0 + b1 * 15 + b4 * 22 + b3 * 1

data(wage1)
reg = lm(wage ~ educ + exper + tenure, data = wage1)
b1 = reg$coefficients[2]
b1 * 4


sigma = sqrt (396 / 14)
sigma / sqrt(75)
round(sigma / sqrt(75),2)

sigma_hat = 10.7
SST_x = (25-1) * 1.3^2
se = sigma_hat / sqrt(SST_x)
round(se,2)

#Under SLR1–SLR5, a regression has sd(β̂1) = 0.8.
#If the sample were 9 times as large, with x spread out the same way
#(so SSTx is also 9 times as large), what would sd(β̂1) be? (round to the hundredths)

#sd = sigma / sqrt(SST_x)
sd = 0.8
SST_x = 9 #Is 9 times larger
sqrt(SST_x)
sd / sqrt(SST_x)
round(sd / sqrt(SST_x), 2)

#Under SLR1–SLR5, a regression has sd(β̂1) = 0.8.
#If the sample were 9 times as large, with x spread out the same way
#(so SSTx is also 9 times as large), what would sd(β̂1) be? (round to the hundredths)



library("wooldridge")
data(wage1)
reg = lm(wage ~ educ + exper + tenure, data = wage1)
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b2 = reg$coefficients[3]
b3 = reg$coefficients[4]

round(b0 + b1 * 13 + b2 * 8 + b3 * 9, 2)

round(b2 * 6,2)

11/sqrt(114)
round(11/sqrt(114),2)


data(wage1)
reg = lm(log(wage) ~ educ + exper + tenure, data = wage1)
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b2 = reg$coefficients[3]
b3 = reg$coefficients[4]

round((b1 * 3 + b3 * 5) * 100, 2)

data(wage1) 
reg = lm(log(wage) ~ educ + exper + tenure, data = wage1)      
b = reg$coefficients
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b2 = reg$coefficients[3]
b3 = reg$coefficients[4]

exp( b0 + b1 * 12 + b2 * 12 + b3 * 1)
round(exp( b0 + b1 * 12 + b2 * 12 + b3 * 1),2)


data(wage1) 
reg = lm(wage ~ educ + exper + tenure, data = wage1)      
b = reg$coefficients
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b2 = reg$coefficients[3]
b3 = reg$coefficients[4]

b0 + b1 *11 + b2 * 23 + b3 * 11


-2.67 - (1.94 * 0.75)

#Ommited Variables Bias
data(hprice1)
MLR = lm(price ~ sqrft + lotsize, data = hprice1)
SLR = lm(lotsize ~ sqrft, data = hprice1)

MLR$coefficients["lotsize"] * SLR$coefficients["sqrft"] 




data(gpa1)
MLR = lm(colGPA ~ ACT + hsGPA, data = gpa1)
SLR = lm(hsGPA ~ ACT, data = gpa1)

MLR$coefficients["hsGPA"] * SLR$coefficients["ACT"]


data("bwght")
MLR = lm(bwght ~ cigs + faminc, data = bwght)
SLR = lm(bwght ~ cigs, data = bwght)

SLR$coefficients["cigs"] - MLR$coefficients["cigs"]


#Data: gpa1 (colGPA = college GPA; ACT = ACT score; hsGPA = high-school GPA).
#A simple regression of colGPA on ACT leaves out hsGPA. Compute β̂2δ̃1
#The hsGPA coefficient from the multiple regression times the ACT slope 
#from regressing the omitted variable on the included one. 
#(Round to four decimal places)
data(gpa1)
MLR = lm(colGPA ~ ACT + hsGPA, data = gpa1)
SLR = lm(hsGPA ~ ACT, data = gpa1)

MLR$coefficients["hsGPA"] * SLR$coefficients["ACT"]
round(MLR$coefficients["hsGPA"] * SLR$coefficients["ACT"], 4)


data(hprice1)
MLR = lm(price ~ sqrft + lotsize, data = hprice1)
SLR = lm(lotsize ~ sqrft, data = hprice1)

MLR$coefficients["lotsize"] * SLR$coefficients["sqrft"]
round(MLR$coefficients["lotsize"] * SLR$coefficients["sqrft"], 4)


data(wage1)
reg = lm(wage ~ educ + exper + tenure, data = wage1)
summary(reg)

data(wage1)
reg = lm(wage ~ exper, data = wage1)
round(reg$residuals[56], 2)


xv = c(4,5,8,9)
yv = c(9,5,5,2)
p = c(.2, .3, .4, .1)

EX <- sum(p * xv)
EY <- sum(p * yv)
CovXY <- sum(p * xv * yv) - EX * EY     # Cov = E[XY] - E[X]E[Y]
VarX <- sum(p * xv^2) - EX^2
VarY <- sum(p * yv^2) - EY^2
CovXY / sqrt(VarX * VarY)               # Cor(X, Y) (This gives Cor(X, Y))
CovXY / VarX                            # This gives population regression slope beta1


#Find sse(Bhat_j)

sigma_hat = 4.4
SST_j = 301
R2_j = 0.66

sigma_hat / sqrt(SST_j * (1 - R2_j))
round( sigma_hat / sqrt(SST_j * (1 - R2_j)), 2)



#Degress of Freedom
data(hprice1)
reg <- lm(price ~ sqrft + bdrms + lotsize, data = hprice1)
summary(reg)$sigma
summary(reg)$coefficients
summary(reg)

nrow(hprice1) 

#Compute the standard error of the regression
data(hprice1)
SSR <- sum(reg$residuals^2)
sigma_hat <- sqrt(SSR / 84)
sigma_hat     

#Find SSR
#Data: hprice1 (price = house price in thousands of dollars; 
#sqrft = size of the house in square feet; bdrms = number of bedrooms; 
#lotsize = size of the lot in square feet). Using the same regression reg, 
#compute the standard error of the regression, sigma_hat = sqrt(SSR/df) . 
#(round to the hundredths)
#Hint: SSR <- sum(reg$residuals^2), then sigma_hat <- sqrt(SSR / 84).
reg = lm(price ~ sqrft + bdrms + lotsize, data = hprice1)
SSR <- sum(reg$residuals^2)
sigma_hat <- sqrt(SSR / 84)
round (sigma_hat,2)

#Find SST_j
#Data: hprice1 (price = house price in thousands of dollars; 
#sqrft = size of the house in square feet; bdrms = number of bedrooms; 
#lotsize = size of the lot in square feet). 
#Compute SST_j for X_j = bdrms, the total variation of bdrms 
#around its mean. (round to the hundredths)
#Hint: SST_j <- sum((hprice1$bdrms - mean(hprice1$bdrms))^2).

data(hprice1)
SST_j <- sum((hprice1$bdrms - mean(hprice1$bdrms))^2)
round(SST_j, 2)

#Find R2_j
#Data: hprice1 (price = house price in thousands of dollars; 
#sqrft = size of the house in square feet; bdrms = number of bedrooms; 
#lotsize = size of the lot in square feet). Compute Rj^2 for Xj = bdrms: 
#the R^2 from regressing bdrms on the other independent variables. 
#(round to the hundredths)
#Hint: R2_j <- summary(lm(bdrms ~ sqrft + lotsize, data = hprice1))$r.squared. 
#The dependent variable price is not in this regression.


R2_j <- summary(lm(bdrms ~ sqrft + lotsize, data = hprice1))$r.squared
R2_j
round(R2_j,2)

#se(Bj_hat)
#Data: hprice1 (price = house price in thousands of dollars; 
#sqrft = size of the house in square feet; bdrms = number of bedrooms; 
#lotsize = size of the lot in square feet). 
#Put the pieces together: 
#compute se(Bj_hat) = sigma_hat / sqrt(SSTj * (1-Rj^2))
#for the bdrms coefficient. (round to the hundredths)
#Hint: use the unrounded objects from problems 9-11: 
#sigma_hat / sqrt(SST_j * (1 - R2_j)).

#Look at easier way underneath

data(hprice1)
reg = lm(price ~ sqrft + bdrms + lotsize, data = hprice1)
SSR <- sum(reg$residuals^2)
sigma_hat <- sqrt(SSR / 84)
SST_j <- sum((hprice1$bdrms - mean(hprice1$bdrms))^2)
R2_j <- summary(lm(bdrms ~ sqrft + lotsize, data = hprice1))$r.squared

se_bj_hat = sigma_hat / sqrt(SST_j * (1 - R2_j))
round(se_bj_hat, 2)

#OR summary(reg)$coefficients[3, 2]

summary(reg)$coefficients[3, 2]
#Look for the bdrms coefficent after hitting summary(reg) -> its the same 9.01


sqrt(1500/62)

#Data: wage1 (wage = average hourly earnings in dollars; exper = years of experience). Regress wage on exper by OLS. What is the OLS residual of the worker in row 53? (round to the hundredths)
data(wage1)
reg = lm(wage ~ exper, data = wage1)
reg$residuals[53]

#Data: ceosal1 (salary = CEO salary in thousands of dollars). What is the sample standard deviation of salary? (round to the hundredths)
data(ceosal1)
library(wooldridge)
sd(ceosal1$salary)


data(wage1)
reg = lm(log(wage) ~ educ + exper + tenure, data = wage1)
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b2 = reg$coefficients[3]
b3 = reg$coefficients[4]

exp(b0 + b1*14 + b2* 23 + b3*7)

# E[X] = 5 and E[X²] = 34. Find the standard deviation of -5X + 7. (round to the hundredths)

EX = 2
EX2 = 13
VarX <- EX2 - EX^2                      # Var(X) = E[X^2] - (E[X])^2
sqrt(VarX)                              # sd(X)


x = c(1,2,8,9,11)
y = c(19,8,7,5,4)

reg = lm(y ~ x)
reg$coefficients[1]

x = c(14,14,8,10,14)
sd(x)

data(wage1)
reg = lm(wage ~ tenure, data = wage1)
b0 = reg$coefficients[1]
b1 = reg$coefficients[1]

old = b1* 15
new = b1* 24
new - old

#Data: wage1. What is the sample mean of wage among workers with exactly 14 years of education? (round to the hundredths)
library(wooldridge) 
mean(wage1$wage[wage1$educ == 14])

#Data: hprice1 (price = house price in thousands of dollars). What is the sample standard deviation of price? (round to the hundredths)
data(hprice1)
sd(hprice1$price)

x = c(2,5,7,8,9,13)
y = c(10,7,12,5,12,12)

reg = lm(y~x)
residuals(reg)
sum(residuals(reg))
round (sum(residuals(reg)), 2)


#X has the probability table below. Find Var(3X − 5). (round to the hundredths)

#x	0	1	2	3
#P(X = x)	0.1	0.4	0.3	0.2

xv <- c(0, 1, 2, 3)                     # values X can take
p <- c(0.1, 0.4, 0.3, 0.2)              # their probabilities (must sum to 1)
EX <- sum(p * xv)                       # E[X]
EX2 <- sum(p * xv^2)                    # E[X^2]
VarX <- EX2 - EX^2                      # Var(X) = E[X^2] - (E[X])^2
3^2 * VarX

100 * (0.00038 * 250 + 0.029 * 1)

round (1.458, 2)

library(wooldridge)
data(ceosal1)
reg = lm(log(salary) ~ roe, data = ceosal1)
b1 = reg$coefficients[2]

(100 * b1) * 15

x = c(1,2,5,8,9,10)
var(x)

5 * var(x)
3 / sqrt(5 * var(x))


data(bwght)
reg = lm(log(bwght) ~ log(faminc), data = bwght)
b1 = reg$coefficients[2]
b1 * -25

data(wage1)
reg = lm(wage ~ educ + exper + tenure, data = wage1)
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b2 = reg$coefficients[3]
b3 = reg$coefficients[4]

data(wage1)
reg = lm(log(wage) ~ educ + exper + tenure, data = wage1)
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b2 = reg$coefficients[3]
b3 = reg$coefficients[4]
(b1 * 100) * 4 + (b2 * 100) * 5

exp( b0 + b1 * 16 + b2 * 4 + b3 * 1)

#Data: hprice1 (price = house price in thousands of dollars; bdrms = number of bedrooms; sqrft = size of the house in square feet). The simple regression of price on bdrms leaves out sqrft. Run the multiple regression lm(price ~ bdrms + sqrft, data = hprice1) and the regression of the omitted variable on the included one, lm(sqrft ~ bdrms, data = hprice1). Compute β̂2·δ̃1: the sqrft coefficient from the multiple regression times the bdrms slope from the second regression.
data(hprice1)
MLR = lm(price ~ bdrms + sqrft, data = hprice1)
SLR = lm(sqrft ~ bdrms, data = hprice1)

MLR$coefficients["sqrft"] * SLR$coefficients["bdrms"] 

library(wooldridge)
data(ceosal1)
reg = lm(log(salary) ~ roe, data = ceosal1)
b1 = reg$coefficients[2]
(100 * b1) * 13


x = c(2,5,5,8,8)
var(x)
6 / sqrt(4*var(x))

data(bwght)
reg = lm(log(bwght) ~ log(faminc), data = bwght)
b1 = reg$coefficients[2]
b1*12

data(wage1)
reg= lm (wage ~ educ + exper + tenure, data = wage1)
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b2 = reg$coefficients[3]
b3 = reg$coefficients[4]

b2*5 

(0.079 * 3 + 0.02 * 1) * 100

reg = lm(log(wage) ~ educ + exper + tenure, data = wage1)
b0 = reg$coefficients[1]
b1 = reg$coefficients[2]
b2 = reg$coefficients[3]
b3 = reg$coefficients[4]

exp(b0 + b1 * 13 + b2 * 6 + b3 * 7)

#After an OLS multiple regression of Y on X1,…,XK (with an intercept) and residuals Ûi = Yi − Ŷi, which statements are always true? Select all that apply.
###ANSWER###
#The sample covariance between the fitted values Ŷ and the residuals is 0.
#The sample average of the residuals is 0.

MLR = lm(price ~ bdrms + sqrft, data = hprice1)
SLR = lm(sqrft ~ bdrms, data = hprice1)

MLR$coefficients["sqrft"] * SLR$coefficients["bdrms"]

#------------------------------------------------------------------------
### NEW EXAM 3 Material from Problem Sets


#Find Critical Value of C at the 5% level
c = qt(0.975, df = 25)
round(c, 2)

#Find Critical Value of C at the 1% level
alpha = .01
c = qt(1 - alpha/2, df = 33)
round(c, 2)

# Find the t-statistic
B_j_hat = 0.24
aj = 0.5 # aj = the value in H0 (***Watch out if aj is negative***)
se_bj_hat = 0.07

t = (B_j_hat - aj) / se_bj_hat
round(t, 2)

#Calculate t-statistic from a data set  (Pull it from summary)
data(sleep75)
reg <- lm(sleep ~ totwrk + educ + age, data = sleep75)
s = summary(reg)$coefficients
t = s[3,3]
t
round(t, 2)


#Find the critical value at 5% (One Sided, Left Tail)
data(sleep75)
reg <- lm(sleep ~ totwrk + educ + age, data = sleep75)
s = summary(reg)$coefficients
alpha = .05
c = qt(alpha, df = reg$df.residual)
round(c, 2)

#Find the t-statistc for the first independent variable
data(discrim)
reg <- lm(log(psoda) ~ prpblck + log(income) + prppov, data = discrim)
s = summary(reg)$coefficients
s
t = s[2,3]
round (t, 2)

reg <- lm(log(psoda) ~ prpblck + log(income) + prppov, data = discrim)
alpha = 0.01
c = qt(1 - alpha/2, df = reg$df.residual)
round (c, 2)

#Find t-statistic for H₀: β₁ = 1
data(hprice1)
reg = lm(log(price) ~ log(assess), data = hprice1)
s = summary(reg)$coefficients     
estimate = s[2,1]
std_error = s[2,2]
aj = 1                             # value in H0
t = (estimate - aj) / std_error
round(t, 2)

###TWO SIDED P VALUES###
B_j_hat = -1.19
se_bj_hat = 1.25
df = 35
c = qt(0.975, df = df)
CI = B_j_hat + c * se_bj_hat
round(CI, 4)


x = c(3,4,7,9,12)
y = c(11,5,12,3,9)

reg = lm(y ~ x)
reg$residuals[1]
round(reg , 2)


data(wage1)
reg = lm(wage ~ educ, data = wage1)
reg$residual[19]
