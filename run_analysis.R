# run_analysis.R (alternative version)

url  <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zipf <- "UCI_HAR_Dataset.zip"
root <- "UCI HAR Dataset"

if (!file.exists(root)) {
  if (!file.exists(zipf)) download.file(url, zipf, mode = "wb")
  unzip(zipf)
}

read_block <- function(set) {
  x <- read.table(file.path(root, set, paste0("X_", set, ".txt")))
  y <- read.table(file.path(root, set, paste0("y_", set, ".txt")))
  s <- read.table(file.path(root, set, paste0("subject_", set, ".txt")))
  list(x = x, y = y, s = s)
}

features <- read.table(file.path(root, "features.txt"), stringsAsFactors = FALSE)
names_raw <- features$V2

keep <- grepl("mean\\(\\)|std\\(\\)", names_raw)
keep_names <- names_raw[keep]

clean_names <- function(n) {
  n <- gsub("\\(\\)", "", n)
  n <- gsub("-", "_", n)
  n <- gsub(",", "_", n)
  n <- gsub("BodyBody", "Body", n)
  n <- gsub("^t", "time_", n)
  n <- gsub("^f", "freq_", n)
  n <- gsub("Acc", "Accel", n)
  n <- gsub("Gyro", "Gyro", n)
  n <- gsub("Mag", "Mag", n)
  n <- gsub("_+", "_", n)
  n <- gsub("_$", "", n)
  tolower(n)
}

activity_labels <- read.table(file.path(root, "activity_labels.txt"), stringsAsFactors = FALSE)
colnames(activity_labels) <- c("activity_id", "activity")

tr <- read_block("train")
te <- read_block("test")

X <- rbind(tr$x, te$x)[, keep]
colnames(X) <- clean_names(keep_names)

subject <- rbind(tr$s, te$s)
colnames(subject) <- "subject"

activity_id <- rbind(tr$y, te$y)
colnames(activity_id) <- "activity_id"

merged <- cbind(subject, activity_id, X)
merged <- merge(merged, activity_labels, by = "activity_id", all.x = TRUE)
merged$activity <- as.character(merged$activity)

tidy <- merged[, c("subject", "activity", setdiff(names(merged), c("subject", "activity", "activity_id")))]
tidy <- tidy[order(tidy$subject, tidy$activity), ]

avg <- aggregate(. ~ subject + activity, data = tidy, FUN = mean)
avg <- avg[order(avg$subject, avg$activity), ]

write.table(avg, "tidy_data_avg_by_subject_activity.txt", row.names = FALSE)
