CodeBook

Overview:
This dataset contains data collected from the accelerometers of the Samsung Galaxy S smartphone.

Variables:

- Subject:
  Identifier of the subject who performed the activity (range: 1 to 30)

- Activity:
  Type of activity performed:
  WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING

- Feature Variables:
  All remaining variables are measurements of mean and standard deviation of signals captured from sensors.

Transformations:

1. Merged the training and test datasets to create one dataset
2. Extracted only the measurements on mean and standard deviation
3. Replaced activity IDs with descriptive activity names
4. Renamed variables to make them more readable (removed symbols like '-', '()')
5. Created a second tidy dataset with the average of each variable for each activity and each subject