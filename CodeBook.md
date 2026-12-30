## Data source
data from  30 people doing walking, walking upstairs, walking downstairs, sitting, standing, and lying on a Samsung Galaxy S using accelerometer and gyroscope rotation.
http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones
## Variables
subject: Volunteer ID (1–30).
activity: Activity name.
other 66 columns average value for each person and active pair across a select mean to standard deviation measurements from a dataset.
kept as raw units psychology units because the orginal fact were normal rather than kept as raw units they have no unit the source files 
already scaled the numbers fixed between -1 and 1.
## Cleaning steps
merges the training and test set into the one table.Keeps only the measurements for the mean and standard deviation replace activity numbers with 
descriptive activity names labels the columns with clear readable names and save a tidy dataset with the average of each variable per activity and volunteer. 
