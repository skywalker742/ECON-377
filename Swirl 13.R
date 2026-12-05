#Swirl Lesson 13 Gus McLellan

install.packages('swirl')

library(swirl) # Do once everytime you start session

install_course_github('isaaccloh', '377_swirl')

#starting up swirl 

swirl()
Macg

#Continuing to Lesson
1 

#Getting Going
1

#Getting Started
1

#Select lesson
13

?sample
sample(1:6, 4, replace = TRUE)
sample(1:6, 4, replace = TRUE)

sample(1:20, 10)

LETTERS
sample(LETTERS)

flips <- sample(c(0,1), 100, replace = TRUE, prob = c(0.3, 0.7))
flips
sum(flips)

?rbinom

rbinom(1, size = 100, prob = 0.7)

flips2 <- rbinom(n = 100, size = 1, prob = 0.7)
flips2

sum(flips2)

?rnorm

rnorm(10)

rnorm(10, mean = 100, sd = 25)

?rpois()

rpois(5, 10)

my_pois <- replicate(100, rpois(5, 10))

my_pois

cm <- colMeans(my_pois)

hist(cm)

1
