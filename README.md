# Getting and Cleaning Data - Course Project

This repo contains `run_analysis.R`, a script that takes the raw UCI HAR
(Human Activity Recognition Using Smartphones) dataset and turns it into a
tidy summary dataset.

## Data source

The raw data used by this script comes from here:

https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip

Download and unzip it, then update the file paths at the top of
`run_analysis.R` to point to wherever you extracted the `UCI HAR Dataset`
folder on your machine.

More info on the original study and how the data was collected:
http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

## What the script does

The raw data is split into a training set and a test set, and within each of
those, the subject IDs, activity labels, and 561 feature measurements are
stored in separate files. `run_analysis.R` pulls all of that together and
cleans it up in five steps:

**1. Merge the training and test sets**
`X_train.txt`/`X_test.txt` hold the 561 measurements, and
`subject_train.txt`/`subject_test.txt` and `y_train.txt`/`y_test.txt` hold
the subject ID and activity code for each row. Subject, activity, and the
561 measurements are bound together column-wise for each set, then the
training and test sets are stacked row-wise into one combined data set of
10,299 observations.

**2. Keep only the mean and standard deviation columns**
Of the 561 measurements, only the ones that represent a mean() or std() are
kept (66 columns total). Everything else - min, max, energy, frequency
skewness, etc. - gets dropped.

**3. Use real activity names**
The activity column originally just has codes 1-6. Those get replaced with
the actual activity names (WALKING, SITTING, LAYING, etc.) using
`activity_labels.txt`.

**4. Clean up the column names**
The raw feature names are things like `tBodyAcc-mean()-X`, which aren't
very readable. These get expanded into something clearer, e.g.
`timeBodyAccelerometerMeanX`. Abbreviations get spelled out (t -> time,
f -> frequency, Acc -> Accelerometer, Gyro -> Gyroscope, Mag -> Magnitude),
and leftover parentheses/dashes are stripped out.

**5. Create the tidy summary data set**
The last step groups the data by subject and activity and calculates the
average of each of the 66 measurement columns for every subject/activity
combination. Since there are 30 subjects and 6 activities, this produces a
final tidy data set with 180 rows. This is written out to `tidy_data.txt`.

## How to run it

Open `run_analysis.R`, update the file path at the top to point to your
local copy of the `UCI HAR Dataset` folder, then either source the whole
file:

```r
source("run_analysis.R")
```

or run it line by line in RStudio. It requires the `dplyr` package (the
script installs it if you don't already have it).

Once it finishes, you'll have a `tidy_data.txt` file in the dataset folder.
You can read it back in with:

```r
tidy_data <- read.table("tidy_data.txt", header = TRUE)
```

See `CODEBOOK.md` for a description of every variable in the final tidy
data set.
