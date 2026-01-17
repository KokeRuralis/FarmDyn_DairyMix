csvCreation <- function(revNum, batchName, isLocal = FALSE) {
  # --- (1) set working directory to root dir
  # setwd("N:\\agpo\\work1\\FarmDyn_QM\\")

  # --- (2) get a list of all .gdx files that begin with res_, the variables nFiles and dat are used for storage and the way R does loops
  gdxFiles <- list.files("results/expFarms/", pattern=glob2rx("res_*.gdx"))
  nFiles <- length(gdxFiles)
  dat <- list()
   
  # --- (3) Loop through gdx files resulting from batch execution
  for (i in seq_along(gdxFiles)) {
    fileName <- gsub("res_", "", tools::file_path_sans_ext(gdxFiles[i]))
    dat[[i]] <- rgdx.param(file.path("results/expFarms/", gdxFiles[i]), "p_sumres", names = c("d1","d2"), compress="true");
    dat[[i]]$d3 <- dat[[i]]$d2
    dat[[i]]$d2 <- dat[[i]]$d1
    dat[[i]]$d1 <- rep(fileName, nrow(dat[[i]]))
    colnames(dat[[i]]) <- c("scenario", "variable", revNum)
  }

  
  # --- (4) if CSV results file doesn't exists, create a new one just with the results from the above run
  if (length(gdxFiles) == 0){
    return(message("No GDX files were found in the results folder, probably there were some compilation errors."))
  } else if (!file.exists(file.path("N:/em/work1/FarmDyn/FarmDyn_QM/QM", paste(batchName, "_combined.csv", sep=""), fsep = .Platform$file.sep))) {
    if (isLocal) {
      return(message(paste("Didn't find old results in the QM folder, make sure to run server check first.", sep=" ")))
    } else {
      write.csv2(do.call("rbind", lapply(dat, as.data.frame)), file = file.path("QM", paste(batchName, "_combined.csv", sep=""), fsep = .Platform$file.sep), row.names = FALSE, na = "")      
    }
  } else {
    # else, load existing file with QM results (from default server location) and merge with the new results
    QM_file <- read.csv2(file.path("N:/em/work1/FarmDyn/FarmDyn_QM/QM", paste(batchName, "_combined.csv", sep=""), fsep = .Platform$file.sep))
    oldQMdf <- list(QM_file)

    # --- (5) Merge existing QM file with all loaded results from current revision
    all_data_list <- c(oldQMdf, dat)

    # ---- Merging all data frames by variable scenario
    NewQM <- merge_recurse(all_data_list, all.x = TRUE)

    # ---- Cleaning the table: Order by X, round all numeric values in table & move column "X" in front
    NewQM <- NewQM[order(NewQM$scenario),]
    NewQM %>% mutate_if(is.numeric, round, digits=2)
    NewQM <- NewQM[,c(which(colnames(NewQM)=="scenario"),which(colnames(NewQM)!="scenario"))]

    if (isLocal) {
      write.csv2(NewQM, file = file.path("results", paste(batchName, "_combined.csv", sep=""), fsep = .Platform$file.sep), row.names = FALSE, na = "")      
    } else {
      # --- (6) Save the updated QM file with the new revision to the main QM folder
      write.csv2(NewQM, file = file.path("QM", paste(batchName, "_combined.csv", sep=""), fsep = .Platform$file.sep), row.names = FALSE, na = "")
  
      # --- also save a copy in the revision/batch file folder
      write.csv2(NewQM, file = file.path("QM", revNum, batchName, paste(batchName, "_combined.csv", sep=""), fsep = .Platform$file.sep), row.names = FALSE, na = "")      
    }
  }

}
