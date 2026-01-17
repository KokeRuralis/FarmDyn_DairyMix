#
# --- Check a (new) batch file for n-last revisions (specified in command line)
#
source("src/utils/runRevisionForBatch.r", chdir = TRUE)
source("src/utils/csvCreation.r", chdir = TRUE)

# set default working dir to FarmDyn QM root
setwd("../../")

# get batch filename for later use
batchFile <- args[2]
batchName <- sub(pattern = "(.*)\\..*$", replacement = "\\1", basename(args[2]))

# create vector with n-last revisions
howManyOldRevs <- as.integer(args[1])
latestRev <- as.integer(system2("svn", args = c("info", "--show-item=revision", "-r", "HEAD"), stdout = TRUE, wait = TRUE))
startingRev <- latestRev - howManyOldRevs

# loop over revisions and run batch file
for (revNum in seq.int(startingRev, latestRev)) {
  output <- runRevisionForBatch(revNum, batchName, batchFile)
  if (output != "done") {
    csvCreation(revNum, batchName)
  }
}
