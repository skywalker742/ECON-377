#Swirl Lesson 15 Gus McLellan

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
15
data(cars)

?cars

head(cars)

plot(cars)

help(plot)


plot(x = cars$speed, y = cars$dist)

plot(x = cars$dist, y = cars$speed)

plot(x = cars$speed, y = cars$dist, xlab = "Speed")

plot(x = cars$speed, y = cars$dist, ylab = "Stopping Distance")

plot(x = cars$speed, y = cars$dist, xlab = "Speed",  ylab = "Stopping Distance")

plot(cars, sub = "My Plot Subtitle")

plot(cars, col = 2)

plot(cars, xlim = c(10, 15))

plot(cars, pch = 2)     

data(mtcars)

play()

nxt()

help(boxplot)

boxplot(mpg ~ cyl, data = mtcars)

hist(mtcars$mpg)

1
