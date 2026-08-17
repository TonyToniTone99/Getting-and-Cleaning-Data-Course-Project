# Codebook

This describes the variables in `tidy_data.txt`, the output of
`run_analysis.R`. The data comes from accelerometer and gyroscope readings
recorded by a Samsung Galaxy S smartphone worn by 30 subjects while
performing 6 activities. Full details on how the raw signals were captured
and processed are in the original documentation:
http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

## Structure

`tidy_data.txt` has 180 rows (30 subjects x 6 activities) and 68 columns.
Each row is the average of every measurement below for one subject doing
one activity. Values are read in with a single space as the separator and
a header row, e.g.:

```r
tidy_data <- read.table("tidy_data.txt", header = TRUE)
```

## Identifier variables

| Variable | Description |
|---|---|
| `subject` | Integer ID (1-30) identifying which volunteer the reading came from |
| `activity` | The activity being performed: `WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, or `LAYING` |

## Measurement variables

Every other column is the **mean, across all readings for that
subject/activity pair, of a mean() or std() measurement from the original
dataset.** All of these values are unitless, normalized to a range of
roughly [-1, 1] (this normalization was already done in the raw data,
before this script touched it).

The variable names follow a pattern that's easier to read once you know
the pieces:

- `time` prefix = signal measured directly in the time domain. `frequency`
  prefix = signal after a Fast Fourier Transform was applied.
- `Body` = motion caused by the body itself. `Gravity` = the component of
  the signal attributed to gravity.
- `Accelerometer` = linear acceleration. `Gyroscope` = angular velocity.
- `Jerk` = rate of change of acceleration or angular velocity (a jerk
  signal).
- `Magnitude` = the three axes (X, Y, Z) combined into a single magnitude
  value using the Euclidean norm. If a variable ends in `X`, `Y`, or `Z`
  instead, it's that individual axis.
- `Mean` / `Std` at the end = whether the original measurement was the
  mean or the standard deviation of the signal.

So, for example, `timeBodyAccelerometerMeanX` is the average value (across
all windows for that subject/activity) of the mean of the body's
acceleration signal, X-axis, in the time domain. `frequencyBodyGyroscopeJerkMagnitudeStd`
is the average of the standard deviation of the magnitude of the body's
angular velocity jerk signal, in the frequency domain.

The 66 measurement columns are:

**Time domain, per-axis (X/Y/Z), body and gravity acceleration and body angular velocity**
- `timeBodyAccelerometerMeanX/Y/Z`, `timeBodyAccelerometerStdX/Y/Z`
- `timeGravityAccelerometerMeanX/Y/Z`, `timeGravityAccelerometerStdX/Y/Z`
- `timeBodyAccelerometerJerkMeanX/Y/Z`, `timeBodyAccelerometerJerkStdX/Y/Z`
- `timeBodyGyroscopeMeanX/Y/Z`, `timeBodyGyroscopeStdX/Y/Z`
- `timeBodyGyroscopeJerkMeanX/Y/Z`, `timeBodyGyroscopeJerkStdX/Y/Z`

**Time domain, magnitude**
- `timeBodyAccelerometerMagnitudeMean/Std`
- `timeGravityAccelerometerMagnitudeMean/Std`
- `timeBodyAccelerometerJerkMagnitudeMean/Std`
- `timeBodyGyroscopeMagnitudeMean/Std`
- `timeBodyGyroscopeJerkMagnitudeMean/Std`

**Frequency domain, per-axis (X/Y/Z)**
- `frequencyBodyAccelerometerMeanX/Y/Z`, `frequencyBodyAccelerometerStdX/Y/Z`
- `frequencyBodyAccelerometerJerkMeanX/Y/Z`, `frequencyBodyAccelerometerJerkStdX/Y/Z`
- `frequencyBodyGyroscopeMeanX/Y/Z`, `frequencyBodyGyroscopeStdX/Y/Z`

**Frequency domain, magnitude**
- `frequencyBodyAccelerometerMagnitudeMean/Std`
- `frequencyBodyAccelerometerJerkMagnitudeMean/Std`
- `frequencyBodyGyroscopeMagnitudeMean/Std`
- `frequencyBodyGyroscopeJerkMagnitudeMean/Std`

## Where these came from

The original dataset had 561 measurements per observation. This tidy
dataset keeps only the 66 that represent a mean() or standard deviation
(std()) of a signal - everything else (max, min, energy, correlation
between axes, frequency-domain skewness/kurtosis, angle measurements,
etc.) was dropped in step 2 of `run_analysis.R`. Each value in this final
table is the average of one of those 66 measurements, taken across all the
individual recording windows belonging to one subject doing one activity.
