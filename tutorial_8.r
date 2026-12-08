#!/usr/bin/env Rscript
install.packages("readr")

# This is the code from tutorial 8
humidity <- read.csv("/Volumes/kynastonnas/roger/OU/S226/scripts/S226-scripts/data/humidity.csv")

# Check the file contents
str(humidity)

# They have us import the file and convert the date/time string to DateTime format
# This code does the same
# note the use of read_csv which allows us to do the formatting.

library(readr)

humidity <- read_csv("data/humidity.csv", 
    col_types = cols(date_time = col_datetime(format = "%d/%m/%Y %H:%M")))

# now if we do a str it is different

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

# They have us do same for Pvap
plot(Pvap~Tair, data = humidity, 
     xlab="Temperature (degrees C)", ylab="Vapour Pressure")

# Now we do some prettifying called standardising the data using formula
# z = x - mu/rho
# R has a function to do this though

humidity$Tair_std <- scale(humidity$Tair)
humidity$RelHum_std <- scale(humidity$RelHum)
humidity$Pvap_std <-scale(humidity$Pvap)

# Now we plot same
plot(Tair_std~date_time, data = humidity, type="l", col = "darkred", lty=3,lwd=1.5,
     xlab = "Date (2025)", ylab = "Standarised value")

lines(RelHum_std~date_time, data = humidity, col = "blue",lty=2,lwd=1.5)

# Use relative humidity with - value which makes it more useful visually as we can see the 
# inverse relationship between humidity and temperature
plot(Tair_std~date_time, data = humidity, type="l", col = "darkred", lty=3,lwd=1.5,
     xlab = "Date (2025)", ylab = "Standarised value")

lines(-RelHum_std~date_time, data = humidity, col = "blue",lty=2,lwd=1.5)

# Do same for air temperature vs vapour pressure. I am going to cheat though and copy their solution
#plot air temperature. Expand y axis to -3 to 3. 
plot(Tair_std~date_time, data = humidity, type="l", col = "darkred", lty=3,lwd=1.5,
     xlab = "Date (2025)", ylab = "Standarised value", ylim=c(-3,3))

#plot inverse relative humidity
lines(-RelHum_std~date_time, data = humidity, col = "blue",lty=2,lwd=1.5)

#plot vapour pressure
lines(Pvap_std~date_time, data = humidity, col = "orange",lty=1)




