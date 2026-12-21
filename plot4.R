# Read the household power consumption data
data <- read.table(
  "household_power_consumption.txt",
  header = TRUE,
  sep = ";",
  na.strings = "?",
  stringsAsFactors = FALSE
)

# Select data for 1 February and 2 February 2007
data$Date <- as.Date(data$Date, format = "%d/%m/%Y")
data <- subset(
  data,
  Date >= as.Date("2007-02-01") &
    Date <= as.Date("2007-02-02")
)

# Combine Date and Time into one datetime column
data$DateTime <- strptime(
  paste(data$Date, data$Time),
  format = "%Y-%m-%d %H:%M:%S"
)

# Create Plot 4 and save it as a PNG file
png("plot4.png", width = 480, height = 480)

par(mfrow = c(2, 2))

# Top-left
plot(
  data$DateTime,
  data$Global_active_power,
  type = "l",
  xlab = "",
  ylab = "Global Active Power"
)

# Top-right
plot(
  data$DateTime,
  data$Voltage,
  type = "l",
  xlab = "datetime",
  ylab = "Voltage"
)

# Bottom-left
plot(
  data$DateTime,
  data$Sub_metering_1,
  type = "l",
  xlab = "",
  ylab = "Energy sub metering"
)
lines(data$DateTime, data$Sub_metering_2, col = "red")
lines(data$DateTime, data$Sub_metering_3, col = "blue")
legend(
  "topright",
  legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
  col = c("black", "red", "blue"),
  lty = 1,
  bty = "n"
)

# Bottom-right
plot(
  data$DateTime,
  data$Global_reactive_power,
  type = "l",
  xlab = "datetime",
  ylab = "Global_reactive_power"
)

dev.off()