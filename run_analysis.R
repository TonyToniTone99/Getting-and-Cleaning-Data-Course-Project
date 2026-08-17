#Getting and Cleaning Data Course Project

#install dplyr package
install.packages("dplyr")

library(dplyr)


#Read supporting files

#Train data
y_train <- read.table("C:/Antonio RStudio/Week 4 Quiz/Assignment/getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/train/y_train.txt", header = FALSE,
                      col.names = "activity")
x_train <- read.table("C:/Antonio RStudio/Week 4 Quiz/Assignment/getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/train/X_train.txt")

subject_train <- read.table("C:/Antonio RStudio/Week 4 Quiz/Assignment/getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/train/subject_train.txt", header = FALSE, col.names = "subject")


#Test data
y_test <- read.table("C:/Antonio RStudio/Week 4 Quiz/Assignment/getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/test/y_test.txt", header = FALSE,
                     col.names = "activity")
x_test <- read.table("C:/Antonio RStudio/Week 4 Quiz/Assignment/getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/test/X_test.txt")

subject_test <- read.table("C:/Antonio RStudio/Week 4 Quiz/Assignment/getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/test/subject_test.txt",
header = FALSE, col.names = "subject")


#Activity labels
activity_labels <- read.table("C:/Antonio RStudio/Week 4 Quiz/Assignment/getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/activity_labels.txt",  header = FALSE,
                              col.names = c("code", "activity_name"),
                              stringsAsFactors = FALSE)


#Features (column) names 
features <- read.table("C:/Antonio RStudio/Week 4 Quiz/Assignment/getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/features.txt",  header = FALSE,
                       col.names = c("index", "feature_name"),
                       stringsAsFactors = FALSE)


#Label feature columns prior to merging
names(x_train) <- features$feature_name
names(x_test)  <- features$feature_name


#Question 1 Merge training and test sets to create one data set

#Merge test and train data sets with their activity and subjects respectivly 
full_train <- cbind(subject_train, y_train, x_train)
full_test <- cbind(subject_test, y_test, x_test)

#Merge both data sets to one
data_full <- rbind(full_train, full_test)


#Question 2 Extracts only the measurements on the mean and standard deviation for each measurement

#Find which feature columns contain mean or std
mean_std_cols <- grep("mean\\(\\)|std\\(\\)", names(data_full))

#Keep subject, activity, and only the mead/std feature columns
extracted_data <- data_full[, c(which(names(data_full) %in%
                                          c("subject", "activity")),
                                  mean_std_cols)]


# Question 3 Uses descriptive activity names to name the activities in the data set

extracted_data$activity <- activity_labels$activity_name[
  match(extracted_data$activity, activity_labels$code)
]


# Questions 4 Appropriately labels the data set with descriptive variable names
names(extracted_data) <- gsub("^t", "time", names(extracted_data))
names(extracted_data) <- gsub("^f", "frequency", names(extracted_data))
names(extracted_data) <- gsub("Acc", "Accelerometer", names(extracted_data))
names(extracted_data) <- gsub("Gyro", "Gyroscope", names(extracted_data))
names(extracted_data) <- gsub("Mag", "Magnitude", names(extracted_data))
names(extracted_data) <- gsub("BodyBody", "Body", names(extracted_data))
names(extracted_data) <- gsub("-mean\\(\\)", "Mean", names(extracted_data))
names(extracted_data) <- gsub("-std\\(\\)", "Std", names(extracted_data))
names(extracted_data) <- gsub("-freq\\(\\)", "Freq", names(extracted_data))
names(extracted_data) <- gsub("-", "", names(extracted_data))



#Question 5 From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject
tidy_data <- extracted_data %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")


write.table(tidy_data, "C:/Antonio RStudio/Week 4 Quiz/Assignment/getdata_projectfiles_UCI HAR Dataset/UCI HAR Dataset/tidy_data.txt", row.names = FALSE)
