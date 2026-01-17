#
# --- Check local working copy
#
source("src/utils/runRevisionForBatch.r", chdir = TRUE)
source("src/utils/csvCreation.r", chdir = TRUE)

# set default working dir to FarmDyn QM root
setwd("../../")

# get list of batch files to run
batchFiles <- list.files("gui\\", pattern=glob2rx("batch_Execution_Stable*.txt"))

# loop over revisions and run batch file
if (length(batchFiles) > 1) {
  for (batchFile in seq_along(batchFiles)) {
    batchName <- sub(pattern = "(.*)\\..*$", replacement = "\\1", basename(batchFile))
    revNum <- runRevisionForBatch(null, batchName, batchFile, TRUE)
    csvCreation(revNum, batchName,TRUE)
  }
} else {
  batchName <- sub(pattern = "(.*)\\..*$", replacement = "\\1", basename(batchFiles))
  revNum <- runRevisionForBatch(null, batchName, batchFiles, TRUE)
  csvCreation(revNum, batchName,TRUE)
}
