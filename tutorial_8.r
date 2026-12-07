#!/usr/bin/env Rscript

# This is the code from tutorial 8
humidity <- read.csv("data/humidity.csv")

# Check the file contents
str(humidity)

# They have us import the file and convert the date/time string to DateTime format
# This code does the same
# note the use of read_csv which allows us to do the formatting.

library(readr)
library(readr)
humidity <- read_csv("data/humidity.csv", 
    col_types = cols(date_time = col_datetime(format = "%d/%m/%Y %H:%M")))

# now if we do a str it is different
str(humiditys)

str(humidity)

# summarise it 
summary(humidity)

# Get some stats stuff on the temperature data
mean(humidity$Tair)
sd(humidity$Tair)
length(humidity$Tair)

# Now we do same for humidity
mean(humidity$RelHum)
sd(humidity$Relhum)
length(humidity$RelHum)

# Now we do a bit of maths to get relative humidity

# First do the saturation pressure. We add a column called Psat to the csv
# The exp uses e 
humidity$Psat <- 6.108*exp(17.27*humidity$Tair/(humidity$Tair+237.3))

# Now we calculate the vapour pressure based on the equation:
# p_v = rh/100 x p_s

humidity$Pvap <- humidity$RelHum/(100*humidity$Psat)

# Now we do basic stats on Pvap
mean(humidity$Pvap)
sd(humidity$Pvap)
length(humidity$Pvap)

# Copied code for the graphs
# time series plot of air temperature
plot(Tair~date_time, data = humidity, type="l", col="darkred",
     xlab="Date (2025)", ylab="Air Temperature (degrees C)")

# time series plot of relative humidity
plot(RelHum~date_time, data = humidity, type="l", col="blue",
     xlab="Date (2025)", ylab="Relative humidity (%)")

# There is a relationship between the two plots and this code crates a scatter to compare them.
plot(RelHum~Tair, data = humidity, 
     xlab="Temperature (degrees C)", ylab="Relative humidity (%)")