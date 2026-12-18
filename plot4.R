data <- read.table("household_power_consumption.txt", header=TRUE, sep=";", na.strings="?")
data <- data[data$Date %in% c("1/2/2007","2/2/2007"),]
data$DateTime <- strptime(paste(data$Date, data$Time), "%d/%m/%Y %H:%M:%S")

png("plot4.png", width=480, height=480)
par(mfrow=c(2,2))
plot(data$DateTime, as.numeric(data$Global_active_power), type="l", xlab="", ylab="Global Active Power")
plot(data$DateTime, as.numeric(data$Voltage), type="l", xlab="datetime", ylab="Voltage")
plot(data$DateTime, as.numeric(data$Sub_metering_1), type="l", xlab="", ylab="Energy sub metering")
lines(data$DateTime, as.numeric(data$Sub_metering_2), col="red")
lines(data$DateTime, as.numeric(data$Sub_metering_3), col="blue")
legend("topright", lty=1, col=c("black","red","blue"), legend=c("Sub_metering_1","Sub_metering_2","Sub_metering_3"), bty="n")
plot(data$DateTime, as.numeric(data$Global_reactive_power), type="l", xlab="datetime", ylab="Global_reactive_power")
dev.off()