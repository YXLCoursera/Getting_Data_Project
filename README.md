# Getting and Cleaning Data Course Project

This repository contains the R script and output files for the Coursera
**Getting and Cleaning Data** course project.

The goal of the project is to prepare tidy data that can be used for
later analysis using the UCI Human Activity Recognition dataset.

## Files in this repository

- `run_analysis.R`  
  R script that:
  - downloads and unzips the UCI HAR dataset (if needed)
  - merges training and test datasets
  - extracts mean and standard deviation measurements
  - applies descriptive activity names
  - cleans variable names
  - creates a tidy dataset with the average of each variable for each
    subject and activity

- `tidy_data_avg_by_subject_activity.txt`  
  Final tidy dataset containing the average of each measurement variable
  for each activity and each subject.

- `CodeBook.md`  
  Describes the data source, variables, and transformations performed.

## How to run the analysis

1. Open `analysis.R` in RStudio
2. Set the working directory to the folder containing the script
3. Run the script
4. The file `tidy_data_avg_by_subject_activity.txt` will be generated
   in the working directory
