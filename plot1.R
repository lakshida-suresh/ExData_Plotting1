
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

# Create Plot 1 and save it as a PNG file
png("plot1.png", width = 480, height = 480)

hist(
  data$Global_active_power,
  col = "red",
  main = "Global Active Power",
  xlab = "Global Active Power (kilowatts)",
  ylab = "Frequency"
)

dev.off()

