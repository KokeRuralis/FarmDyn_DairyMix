source("replaceOutputDir.r", chdir = TRUE)

runRevisionForBatch <- function(revNum, batchName, batchFile,isLocal = FALSE) {
  # --- (1) update the working copy to the the specified revision
  if (isLocal) {
    curRev <- system2("svn", args = c("info", "--show-item", "revision"), stdout = TRUE, wait = TRUE)
  } else {
    if (is.integer(revNum) | revNum == "HEAD") {
      system2("svn", args = c("up", paste("-r", revNum, sep = "")), stdout = TRUE, wait = TRUE)
      curRev <- system2("svn", args = c("info", "--show-item", "revision"), stdout = TRUE, wait = TRUE)
    } else if (revNum == !"WorkingCopy") {
      return(message(paste("Invalid revision number", revNum, "entered as function argument", sep=" ")))
    }
  }


  # --- (2) create a folder for the results in the QM if not a local execution
  #         if it already exists, check if it contains files -> in that case don't execute batch again
  if (!isLocal) {
    revNumDir <- file.path("QM", revNum, batchName, fsep = .Platform$file.sep)
    if(dir.exists(revNumDir)) {
      filesRevDir <- list.files(revNumDir, recursive = TRUE)
      if (length(filesRevDir) > 0) {
        return("done")
      }
    } else {
      dir.create(revNumDir, showWarnings = FALSE, recursive = TRUE)
    }
  }

  # --- (3) clean up results from previous runs
  unlink("results/expFarms/*")

  # --- (4) first, change the output directory in the batch file to a directory where we know we
  #         have read/write access and it's consistent
  #         Then, clean up (or first create) the output directory so we don't copy old results later
  #         Afterwards, run the batch file

  # Navigate into the GUI folder
  setwd("gui/")
  outputDir <- replaceOutputDirBatch(batchFile)

  # --- clean up previous results from output dir if it exists
  if (dir.exists(outputDir)) {
    unlink(file.path(outputDir, "*", fsep = .Platform$file.sep), recursive = TRUE)
  } else {
    dir.create(outputDir, showWarnings = FALSE)
  }

  # --- run batch file in GAMS
  system2("java", args=c("-Xmx1G", "-Xverify:none","-XX:+UseParallelGC", "-XX:PermSize=20M","-XX:MaxNewSize=32M","-XX:NewSize=32M","-Djava.library.path=jars", "-classpath", "jars/gig.jar", "de.capri.ggig.BatchExecution", "dairydyn.ini", "dairydyn_default.xml", batchFile), stdout = TRUE, stderr= TRUE, wait = TRUE, minimized = TRUE)

  # --- (5) copy results to according QM Revision folder if not on localCheck
  # Go back to main FarmDyn folder
  setwd("../")
  if(!isLocal) {
    resultsDir <- file.path("results", "expFarms", fsep = .Platform$file.sep)
    listBatchResults <- list.files(resultsDir, full.names=T)
    file.copy(from=listBatchResults, to=revNumDir)

    # --- also copy all results from output dir to results dir
    if (dir.exists(outputDir)) {
      listOutputs <- list.dirs(outputDir, full.names=T, recursive = FALSE)
      file.copy(from=listOutputs, to=revNumDir, recursive = TRUE)
    }
  }

  return(curRev)
}
