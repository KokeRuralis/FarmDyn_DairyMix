replaceOutputDirBatch <- function(filepath) {
  # read the batch file into memory
  batchFile = readLines(filepath, -1)
  # get the home folder of the current user, bc we have read/write access there
  userProfile = Sys.getenv(x = c("userprofile"))
  # add qmTemp to the home folder path (will be the directory where all results of the QM will be temp. stored)
  qmTempDir = file.path(userProfile, "qmTemp")
  
  # loop through lines of the batch file until the "output dir" lines is found,
  # then replace with our new output file path.
  # remove gurobi as a solver option because we currently don't have a license -> use CPLEX instead
  for (i in 1:length(batchFile)){
    if(grepl("output dir =", batchFile[i])) {
      batchFile[i] = paste("output dir = ", qmTempDir, sep = "")
    } else if (grepl("Solver = GUROBI", batchFile[i])) {
      batchFile[i] = "Solver = CPLEX"
    }
  }
  
  # write the changes to the batch file and return our new output dir to the 
  # calling process
  writeLines(batchFile,filepath)
  return(qmTempDir)
}

