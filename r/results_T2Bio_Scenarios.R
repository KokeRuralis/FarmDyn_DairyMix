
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

     
    igdx("C://GAMS//33")
    #igdx("N://soft//GAMS28.3")

# --- (1) Specify path to gdx files from current revision and revision number

    setwd("C://Users//X201//OneDrive//Documents//Work_Exchange//FARMDYN_a//trunk//results//expFarms")
#    setwd("C://Users//tkuhn//OneDrive//Documents//Work_Exchange//FARMDYN_OD_2//trunk//results//expFarms") 
#     setwd("C://Users//tkuhn//Desktop//FarmDyn_a//trunk//results//expFarms")
     
# --- (2) Load all relevant gdx files (NEEDS CHANGES WHEN CHANGING THE QM SCENARIOS)

# --- (1) 162
    
        # ---- 162_calibration
    
        T2B_162_calibration <- rgdx.param("res_162_Calibration.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
        T2B_162_calibration$d2  <- paste("162_", T2B_162_calibration$d2)
        T2B_162_calibration$d1 <- NULL
        colnames(T2B_162_calibration) <- c("Farm","Calibration")
  
        # --- 162_baseline

        T2B_162_baseline <- rgdx.param("res_162_baseline.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
        T2B_162_baseline$d2  <- paste("162_", T2B_162_baseline$d2)
        T2B_162_baseline$d1 <- NULL
        colnames(T2B_162_baseline) <- c("Farm","Baseline")
        
        # --- 162_AUM
      
        T2B_162_AUM <- rgdx.param("res_162_AUM.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
        T2B_162_AUM$d2  <- paste("162_", T2B_162_AUM$d2)
        T2B_162_AUM$d1 <- NULL
        colnames(T2B_162_AUM) <- c("Farm","AUM")
        
        # --- 162_DueV
        
        T2B_162_DueV <- rgdx.param("res_162_DueV.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
        T2B_162_DueV$d2  <- paste("162_", T2B_162_DueV$d2)
        T2B_162_DueV$d1 <- NULL
        colnames(T2B_162_DueV) <- c("Farm","DueV_2020")

        
        
# --- (1) 162NC
        

        # --- 162NC_baseline
        
        T2B_162NC_baseline <- rgdx.param("res_162NC_baseline.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
        T2B_162NC_baseline$d2  <- paste("162NC_", T2B_162NC_baseline$d2)
        T2B_162NC_baseline$d1 <- NULL
        colnames(T2B_162NC_baseline) <- c("Farm","Baseline")
        
        # --- 162NC_AUM
        
        T2B_162NC_AUM <- rgdx.param("res_162NC_AUM.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
        T2B_162NC_AUM$d2  <- paste("162NC_", T2B_162NC_AUM$d2)
        T2B_162NC_AUM$d1 <- NULL
        colnames(T2B_162NC_AUM) <- c("Farm","AUM")
        
        # --- 162NC_DueV
        
        T2B_162NC_DueV <- rgdx.param("res_162NC_DueV.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
        T2B_162NC_DueV$d2  <- paste("162NC_", T2B_162NC_DueV$d2)
        T2B_162NC_DueV$d1 <- NULL
        colnames(T2B_162NC_DueV) <- c("Farm","DueV_2020")       
        
        
        
        
        
        
                
# ---- (2) 166
        
        # --- 166_calibration
        
#        T2B_166_calibration <- rgdx.param("res_166_calibration.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
#        T2B_166_calibration$d1  <- paste("166_", T2B_166_calibration$d1)
#        colnames(T2B_166_calibration) <- c("Farm","Calibration")
        
        # --- 166_baseline
        
 #       T2B_166_baseline <- rgdx.param("res_166_baseline.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
  #      T2B_166_baseline$d1  <- paste("166_", T2B_166_baseline$d1)
   #     colnames(T2B_166_baseline) <- c("Farm","Baseline")
        
        # --- 166_AUM
        
#        T2B_166_AUM <- rgdx.param("res_166_AUM.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
 #       T2B_166_AUM$d1  <- paste("166_", T2B_166_AUM$d1)
  #      colnames(T2B_166_AUM) <- c("Farm","AUM")
        
        # --- 166_DueV
        
#        T2B_166_DueV <- rgdx.param("res_166_DueV.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
 #       T2B_166_DueV$d1  <- paste("166_", T2B_166_DueV$d1)
  #      colnames(T2B_166_DueV) <- c("Farm","DueV_2020")
        
# --- (3) 450        
        
        # --- 450_baseline
        
#        T2B_450_baseline <- rgdx.param("res_450_baseline.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
 #       T2B_450_baseline$d1  <- paste("450_", T2B_450_baseline$d1)
  #      colnames(T2B_450_baseline) <- c("Farm","Baseline")
        
        # --- 450_AUM
        
#        T2B_450_AUM <- rgdx.param("res_450_AUM.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
 #       T2B_450_AUM$d1  <- paste("450_", T2B_450_AUM$d1)
  #      colnames(T2B_450_AUM) <- c("Farm","AUM")
        
        # --- 450_DueV
        
#        T2B_450_DueV <- rgdx.param("res_450_DueV.gdx","p_sumResT2B",names=c("d1","d2"),compress="true");
 #       T2B_450_DueV$d1  <- paste("450_", T2B_450_DueV$d1)
  #      colnames(T2B_450_DueV) <- c("Farm","DueV_2020")

 
# --- Select which farms and scenarios should be assessed and compared in summary csv file
        
        all_data0       <- list(  T2B_162_calibration
   #                               ,T2B_166_calibration
                                #   ,T2B_450_baseline
                                )
      
        
          newresults0        <- do.call("rbind", all_data0)  
        
        
          all_data1        <- list(  T2B_162_baseline,
                                     T2B_162NC_baseline
    #                              ,T2B_166_baseline
     #                             ,T2B_450_baseline
                                      )
        
        newresults        <- do.call("rbind", all_data1)  
        
#        newresults <- merge_recurse(all_data1, by="Farm", all.x = TRUE)
      
           all_data2        <- list(  T2B_162_AUM,
                                      T2B_162NC_AUM
      #                             ,T2B_166_AUM
       #                            ,T2B_450_AUM
                                    )
        
         newresults2        <- do.call("rbind", all_data2)  
        
    
        all_data         <- list( newresults0
                                 ,newresults
                                 ,newresults2 
                                 ,T2B_162_DueV
                                 ,T2B_162NC_DueV
        #                         ,T2B_166_DueV
         #                        ,T2B_450_DueV
                                      )

  
# --- All farm results into data frame

   Final_Results <- merge_recurse(  all_data, by="Farm", all.x = TRUE)
        

  
# ---- Cleaning the table: Order by X, round all numeric values in table & move column "X" in front 
 
  Final_Results <- Final_Results[order(Final_Results$Farm),] 
  Final_Results[is.na(Final_Results)] <- 0
  Final_Results[,-1] <- round(Final_Results[,-1],2)
  

# --- (5) Save the data file

#    write.csv(Final_Results, file = "C://Users//X201//OneDrive//Documents//Work_Exchange//21_02_26_PapExt.csv", row.names=FALSE)
  
     write.csv(Final_Results, file = "C://Users/tkuhn//OneDrive//Documents//Work_Exchange//21_05_06_PapExt.csv", row.names=FALSE)
   
   
   
   
   
   
   
# --- (7) Load existing file, combine it with new results and delete unwanted "X" in column names
  
#  OldData <- read.csv("N://em//work1//FarmDyn//FarmDyn_Kuhn//19_11_13_T2B_1.csv",sep=";")
  
#  CombinedOldNew <- merge(  OldData, Final_Results, by="scenario", all.x = TRUE)
  
#  names(CombinedOldNew) <- gsub(pattern ="X", replacement="", x=names(CombinedOldNew))
    
# --- (8) Save combination of old and new results
  
#  write.csv(CombinedOldNew, file = "N://em//work1//FarmDyn//FarmDyn_Kuhn//19_11_13_T2B_1.csv", row.names=FALSE)
  
  
  
  
