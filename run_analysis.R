# Load libraries
library(dplyr)

# Load data
features <- read.table("features.txt")
activity_labels <- read.table("activity_labels.txt")

X_train <- read.table("train/X_train.txt")
y_train <- read.table("train/y_train.txt")
subject_train <- read.table("train/subject_train.txt")

X_test <- read.table("test/X_test.txt")
y_test <- read.table("test/y_test.txt")
subject_test <- read.table("test/subject_test.txt")
train_data <- cbind(subject_train, y_train, X_train)
test_data <- cbind(subject_test, y_test, X_test)
full_data <- rbind(train_data, test_data)
colnames(full_data) <- c("Subject", "Activity", features$V2)
library(dplyr)

tidy_data <- full_data %>%
  select(Subject, Activity, contains("mean"), contains("std"))
tidy_data$Activity <- factor(tidy_data$Activity,
                             levels = activity_labels$V1,
                             labels = activity_labels$V2)
names(tidy_data) <- gsub("-", "", names(tidy_data))
names(tidy_data) <- gsub("\\(\\)", "", names(tidy_data))
names(tidy_data) <- gsub("mean", "Mean", names(tidy_data))
names(tidy_data) <- gsub("std", "STD", names(tidy_data))
final_data <- tidy_data %>%
  group_by(Subject, Activity) %>%
  summarise_all(mean)
write.table(final_data, "tidy_data.txt", row.names = FALSE)
