#!/usr/bin/env Rscript
# This is some code to read pressure, temperature and height in the atmosphere.

# Read in the csv data file. Note this is my name so as to be clear with other csvs

profile<-read.csv("data/tutorial_7.csv")

# now get the information in the csv

str(profile)

# The summary gives us some more information like means 

summary(profile)

# They want a plot of the data with height on the x axis and pressure on the y axis

plot(height_km~temperature, data=profile,
  main="Temperature over height",
  xlab="Height/km",
  ylab="Temperature (degrees C)",
  type="l",
  col="red")

# the pressure data only goes to 30 km so we need to limit the y-axis to a bit more than this

plot(height_km~temperature, data=profile, type="l",
  ylim=c(0,35),
  main="Temperature over height",
  xlab="Height/km",
  ylab="Temperature (degrees C)",
  col="red")

# The tropopause is where you get a cutoff between the troposphere and stratosphere so put a line in for it

## First create the data object tropopause with the value you have identified from the data   
tropopause<-15

## Next recreate the plot of height_km against temperature from the previous code chunk.
plot(height_km~temperature, data=profile, type="l",
  ylim=c(0,35),
  main="Temperature over height",
  xlab="Height/km",
  ylab="Temperature (degrees C)",
  col="red")


## Finally use abline() to add a line representing tropopause to the plot.
abline(h=tropopause,col="green")

# Assume we are really interested in the troposphere and want to ignore all the stratosphere.
# This snippet creates a new data object which takes our tropopause variable as the upper limit

troposphere<-profile[profile$height_km<=tropopause, ] 

troposphere


# Now lets create a plot of the tropopshere object with height on the x axis so a reverse of what we have above.
plot(temperature~height_km, data=troposphere, type="l",
  #ylim=c(0,35),
  main="Temperature over height",
  ylab="Temperature/deg C",
  xlab="height/km",
  col="red")

# This data is supposed to be a straight line so we can plot it with a line of best fit

# This give us our best fit line
troposphere.lm<-lm(temperature~height_km, data=troposphere)

# Now do a plot with the line. Note we take the line instruction out of the plot
plot(temperature~height_km, data=troposphere,
  #ylim=c(0,35),
  main="Temperature over height",
  ylab="Temperature/deg C",
  xlab="height/km",
  col="red")
abline(troposphere.lm, col="green")

# We can, theoretically then come up with the equation to describe the line The coefficients gives us the intercept 
treoposphere.lm$coefficients

# The intercept is the intercept on the y axis or b while the height_km value is the slope of the line so a in our y = ax + b

# The next bit shows us how to do a plot with logs on one of the axes. The X-axis in this case
# The first plot is just to show the log line on a linear graph

plot(height_km~pressure,data=profile, type="l", 
     xlab="Pressure (hPa)", ylab="Height (km)")

# Now we make the x-axis log
plot(height_km~pressure, data=profile, type="l", log="x",
     xlab="Pressure (hPa)", ylab="Height (km)")

