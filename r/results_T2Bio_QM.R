
##############################################################################################
#
# --- QM for branch Till (Till Kuhn, Januar 2018)
#
##############################################################################################

# ---- Load relevant packages

#install.packages("pkgbuild") # pkgbuild is not available (for R version 3.5.0)
#install.packages("devtools") # make sure you have the latest version from CRAN
#library(devtools) # load package
#devtools::install_github("r-lib/pkgbuild") # install updated version of pkgbuild from GitHub
#library(pkgbuild) # load package
# Setting the PATH for Rtools to read external source packages
#Sys.setenv(PATH = paste("C:/Rtools/bin", Sys.getenv("PATH"), sep=";"))
#Sys.setenv(BINPREF = "C:/Rtools/mingw_$(WIN)/bin/")
#find_rtools() # should be TRUE, assuming you have Rtools 3.5


# install.packages("reshape")
# install.packages("reshape2")
# install.packages("gdxrrw_1.0.2.tar.gz")

  library(reshape)
  library(reshape2)
  library(gdxrrw)

# ---- gdxrrw package requires to define path to gams

  igdx("N:/soft/gams24.7new/24.7")
  
  
# --- NAME OF REVISION/VERSION
  
  Revision <- 1728


# --- (1) Specify path to gdx files from current revision and revision number

#  setwd("N://em//work1//FarmDyn//FarmDyn_Kuhn//dairydyn_2//results//expFarms")
  
  setwd("C://Users//tkuhn//OneDrive//Documents//Work_Exchange//FarmDyn_2//dairydyn//results//expFarms")

  
# --- (2) Load all relevant gdx files (NEEDS CHANGES WHEN CHANGING THE QM SCENARIOS)

  # --- (1) T2B_162_70

  T2B_162_70 <- rgdx.param("res_T2B_162_70_until_2010.gdx","p_sumRes",names=c("d1","d2"),compress="true");
  T2B_162_70$d1  <- paste("T2B_162_70_", T2B_162_70$d1)
  colnames(T2B_162_70) <- c("scenario","TEST")

  # --- (2) T2B_166_135
  
  T2B_166_135 <- rgdx.param("res_T2B_166_135_until_2010.gdx","p_sumRes",names=c("d1","d2"),compress="true");
  T2B_166_135$d1  <- paste("T2B_166_135_", T2B_166_135$d1)
  colnames(T2B_166_135) <- c("scenario","TEST")
  
  # --- (3) T2B_151_125
  
  T2B_151_125 <- rgdx.param("res_T2B_151_125_until_2010.gdx","p_sumRes",names=c("d1","d2"),compress="true");
  T2B_151_125$d1  <- paste("T2B_151_125_", T2B_151_125$d1)
  colnames(T2B_151_125) <- c("scenario","TEST")
  
  # --- (4) T2B_450_125
  
  T2B_450_125 <- rgdx.param("res_T2B_450_125_until_2010.gdx","p_sumRes",names=c("d1","d2"),compress="true");
  T2B_450_125$d1  <- paste("T2B_450_125_", T2B_450_125$d1)
  colnames(T2B_450_125) <- c("scenario","TEST")
  

 
# --- Select which farms should be assessed and compared in summary csv file
  
  all_data        <- list(  T2B_162_70
                           ,T2B_166_135
                           ,T2B_151_125
                           ,T2B_450_125
                            )
  
# --- All farm results for FO 07 into one data frame
  
  NewResults <- do.call("rbind", all_data)  
  
# --- Rename coumuns  
  
  colnames(NewResults) <- c("scenario",Revision) 



# ---- Cleaning the table: Order by X, round all numeric values in table & move column "X" in front 
 
  NewResults <- NewResults[order(NewResults$scenario),] 
  NewResults[is.na(NewResults)] <- 0
  NewResults[,-1] <- round(NewResults[,-1],2)
  

# --- (5) Save the updated QM file with the new revision

   write.csv(NewResults, file = "C://Users//tkuhn//OneDrive//Documents//Work_Exchange//FarmDyn_2\\20_07_08_T2B_1.csv", row.names=FALSE)
  
  
# --- (7) Load existing file, combine it with new results and delete unwanted "X" in column names
  
  OldData <- read.csv("N://em//work1//FarmDyn//FarmDyn_Kuhn//19_11_13_T2B_1.csv",sep=";")
  
  CombinedOldNew <- merge(  OldData, NewResults, by="scenario", all.x = TRUE)
  
  names(CombinedOldNew) <- gsub(pattern ="X", replacement="", x=names(CombinedOldNew))
    
# --- (8) Save combination of old and new results
  
  write.csv(CombinedOldNew, file = "N://em//work1//FarmDyn//FarmDyn_Kuhn//19_11_13_T2B_1.csv", row.names=FALSE)
  
  
  
  
