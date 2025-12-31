# Code Book

## Data Source

Human Activity Recognition Using Smartphones Dataset  
UCI Machine Learning Repository  

http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

The data were collected from accelerometer and gyroscope sensors
embedded in a Samsung Galaxy S smartphone.

## Original Files Used

- `features.txt` – names of the measured variables
- `activity_labels.txt` – mapping of activity IDs to activity names
- `X_train.txt`, `X_test.txt` – sensor measurements
- `y_train.txt`, `y_test.txt` – activity identifiers
- `subject_train.txt`, `subject_test.txt` – subject identifiers

## Variables in the Tidy Dataset

### Identifiers

- `subject`  
  Integer identifier for the subject who performed the activity  
  Values range from 1 to 30.

- `activity`  
  Descriptive name of the activity performed:
  - WALKING
  - WALKING_UPSTAIRS
  - WALKING_DOWNSTAIRS
  - SITTING
  - STANDING
  - LAYING

### Measurement Variables

Only measurements containing **mean()** or **std()** in the original
dataset were retained.

These variables represent:
- time-domain and frequency-domain signals
- accelerometer and gyroscope measurements
- signal magnitudes

Variable names were cleaned and standardized:
- prefixes `t` and `f` were expanded to `time_` and `freq_`
- abbreviations were made more readable (e.g. Acc → Accel)
- special characters such as parentheses and hyphens were removed
- all variable names were converted to lowercase

Each measurement variable represents the **average value** for a given
subject and activity.

## Transformations Performed

The following steps were performed in `analysis.R`:

1. Downloaded and unzipped the dataset if it was not already present
2. Read training and test datasets separately
3. Merged training and test datasets into one dataset
4. Extracted only measurements on the mean and standard deviation
5. Replaced activity IDs with descriptive activity names
6. Cleaned variable names to improve readability
7. Created a second tidy dataset by calculating the average of each
   variable for each subject and each activity
