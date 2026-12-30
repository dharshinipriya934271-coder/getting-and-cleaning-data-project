# getting-and-cleaning-data-project
## Data
we used data from 30 volunteers in the walking, walking upstairs, walking downstairs, sitting, standing, and lying the Samsung Galaxy S using accelerometer and gyroscope rotation.
## What the script does
merges the training and test set into the one table.replace activity numbers with descriptive activity names labels the columns with clear readable names and save a tidy dataset with the average of each variable per activity and volunteer.
Keeps only the measurements for the mean and standard deviation
## How to run
download and unzip the UCI HAR dataset in your R working directory. run_analysis.R in the same working directory.run the script in R. source("run_analysis.R")
## Output
tidy_data.txt A tidy  180 rows and 68 columns dataset containing the average each selected mean and standard deviation measurement for every volunteer and activity the 
data <- read.table("tidy_data.txt", header = TRUE)
