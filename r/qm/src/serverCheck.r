#
# --- Check the latest commit
#
source("src/utils/runRevisionForBatch.r", chdir = TRUE)
source("src/utils/csvCreation.r", chdir = TRUE)

# set default working dir to FarmDyn QM root
setwd("../../")

# get list of batch files to run
batchFiles <- list.files("gui\\", pattern=glob2rx("batch_test_*.txt"))
# remove compilation test from list
batchFiles <- batchFiles[!grepl("batch_test_compilation.txt", batchFiles)]

# loop over revisions and run batch file
for (batchFile in seq_along(batchFiles)) {
  batchName <- sub(pattern = "(.*)\\..*$", replacement = "\\1", basename(batchFile))
  revNum <- runRevisionForBatch("HEAD", batchName, batchFile)
  csvCreation(revNum, batchName)
}