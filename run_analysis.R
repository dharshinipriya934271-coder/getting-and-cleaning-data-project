data_dir <- "UCI HAR Dataset"

# Download and unzip the data if it is not already here
if (!dir.exists(data_dir)) {
  url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
  download.file(url, "dataset.zip", mode = "wb")
  unzip("dataset.zip")
}

read_file <- function(...) read.table(file.path(data_dir, ...))

features   <- read_file("features.txt")
activities <- read_file("activity_labels.txt")

# Step 1: merge the training and test sets
read_set <- function(set) {
  cbind(
    read_file(set, paste0("subject_", set, ".txt")),
    read_file(set, paste0("y_", set, ".txt")),
    read_file(set, paste0("X_", set, ".txt"))
  )
}
merged <- rbind(read_set("train"), read_set("test"))
names(merged) <- c("subject", "activity", features[, 2])

# Step 2: keep only the mean() and std() measurements
keep <- grep("mean\\(\\)|std\\(\\)", features[, 2])
selected <- merged[, c(1, 2, keep + 2)]

# Step 3: use descriptive activity names
selected$activity <- factor(selected$activity,
                            levels = activities[, 1],
                            labels = activities[, 2])

# Step 4: use descriptive variable names
vars <- names(selected)
vars <- sub("^t", "Time", vars)
vars <- sub("^f", "Frequency", vars)
vars <- gsub("BodyBody", "Body", vars)
vars <- gsub("Acc", "Accelerometer", vars)
vars <- gsub("Gyro", "Gyroscope", vars)
vars <- gsub("Mag", "Magnitude", vars)
vars <- gsub("-mean\\(\\)", "Mean", vars)
vars <- gsub("-std\\(\\)", "StandardDeviation", vars)
vars <- gsub("-", "", vars)
names(selected) <- vars

# Step 5: average of each variable for each activity and subject
tidy <- aggregate(. ~ subject + activity, data = selected, FUN = mean)
tidy <- tidy[order(tidy$subject, tidy$activity), ]

write.table(tidy, "tidy_data.txt", row.names = FALSE)
