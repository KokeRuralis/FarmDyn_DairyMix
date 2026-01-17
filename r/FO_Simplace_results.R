
##############################################################################################
#
# --- QM for branch Till (Till Kuhn, Januar 2018)
#
##############################################################################################

# ---- Load relevant packages

# install.packages("reshape")
# install.packages("reshape2")
# install.packages("gdxrrw_1.0.2.tar.gz")

  library(reshape)
  library(reshape2)
  library(gdxrrw)

# ---- gdxrrw package requires to define path to gams

  igdx("N:/soft/gams24.7new/24.7")


# --- (1) Specify path to gdx files from current revision and revision number

  setwd("N://em//work1//FarmDyn//FarmDyn_Kuhn//dairydyn//results//expFarms")

  
# --- (2) Load all relevant gdx files (NEEDS CHANGES WHEN CHANGING THE QM SCENARIOS)
  
# --- (1) 450_50-100_2-3_BR_07, 450_50-100_2-3_BR_07
  
   # A1BR_450_07 <- rgdx.param("res_1_450_50-100_2-3_BR_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A1BR_450_07$d1  <- paste("1_450_50-100_2-3_BR_ ", A1BR_450_07$d1)
   # colnames(A1BR_450_07) <- c("scenario","FO07")
   # 
   # A1BR_450_17 <- rgdx.param("res_1_450_50-100_2-3_BR_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A1BR_450_17$d1  <- paste("1_450_50-100_2-3_BR_ ", A1BR_450_17$d1)
   # colnames(A1BR_450_17) <- c("scenario","FO17")
  
# --- (1) 450_50-100_2-3_SIM_07, 450_50-100_2-3_SIM_17
  
   # A1_450_07 <- rgdx.param("res_1_450_50-100_2-3_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A1_450_07$d1  <- paste("1_450_50-100_2-3_SIM_ ", A1_450_07$d1)
   # colnames(A1_450_07) <- c("scenario","FO07")
   # 
   # A1_450_17 <- rgdx.param("res_1_450_50-100_2-3_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A1_450_17$d1  <- paste("1_450_50-100_2-3_SIM_ ", A1_450_17$d1)
   # colnames(A1_450_17) <- c("scenario","FO17")
   
# --- (2)  450_50-100_1-2_SIM_07, 450_50-100_1-2_SIM_17

   # A2_450_07 <- rgdx.param("res_2_450_50-100_1-2_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A2_450_07$d1  <- paste("2_450_50-100_1-2_SIM_ ", A2_450_07$d1)
   # colnames(A2_450_07) <- c("scenario","FO07")
   # 
   # A2_450_17 <- rgdx.param("res_2_450_50-100_1-2_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A2_450_17$d1  <- paste("2_450_50-100_1-2_SIM_ ", A2_450_17$d1)
   # colnames(A2_450_17) <- c("scenario","FO17") 

    
# --- (3) 450_o100_1-2_SIM_07; 450_o100_1-2_SIM_17

     # A3_450_07 <- rgdx.param("res_3_450_o100_1-2_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
     # A3_450_07$d1  <- paste("3_450_o100_1-2_SIM_ ", A3_450_07$d1)
     # colnames(A3_450_07) <- c("scenario","FO07")
     # 
     # A3_450_17 <- rgdx.param("res_3_450_o100_1-2_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
     # A3_450_17$d1  <- paste("3_450_o100_1-2_SIM_ ", A3_450_17$d1)
     # colnames(A3_450_17) <- c("scenario","FO17")

# --- (4) 512_50-100_1_2_SIM_07 ; 512_50-100_1_2_SIM_17

   A4_512_07 <- rgdx.param("res_4_512_50-100_1_2_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A4_512_07$d1  <- paste("4_512_50-100_1_2_SIM_ ", A4_512_07$d1)
   colnames(A4_512_07) <- c("scenario","FO07")

   A4_512_17 <- rgdx.param("res_4_512_50-100_1_2_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A4_512_17$d1  <- paste("4_512_50-100_1_2_SIM_ ", A4_512_17$d1)
   colnames(A4_512_17) <- c("scenario","FO17")

# # --- (5) 512_50-100_2_3_SIM_07; 512_50-100_2_3_SIM_17
#
   A5_512_07 <- rgdx.param("res_5_512_50-100_2_3_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A5_512_07$d1  <- paste("5_512_50-100_2_3_SIM_ ", A5_512_07$d1)
   colnames(A5_512_07) <- c("scenario","FO07")

   A5_512_17 <- rgdx.param("res_5_512_50-100_2_3_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A5_512_17$d1  <- paste("5_512_50-100_2_3_SIM_ ", A5_512_17$d1)
   colnames(A5_512_17) <- c("scenario","FO17")

# --- (6) 512_20-50_o3_BR_07; 512_20-50_o3_BR_17

   # A6BR_512_07 <- rgdx.param("res_6_512_20-50_o3_BR_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A6BR_512_07$d1  <- paste("6_512_20-50_o3_BR_ ", A6BR_512_07$d1)
   # colnames(A6BR_512_07) <- c("scenario","FO07")
   # 
   # A6BR_512_17 <- rgdx.param("res_6_512_20-50_o3_BR_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A6BR_512_17$d1  <- paste("6_512_20-50_o3_BR_ ", A6BR_512_17$d1)
   # colnames(A6BR_512_17) <- c("scenario","FO17")

# --- (6) 512_20-50_o3_SIM_07; 512_20-50_o3_SIM_17

   A6_512_07 <- rgdx.param("res_6_512_20-50_o3_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A6_512_07$d1  <- paste("6_512_20-50_o3_SIM_ ", A6_512_07$d1)
   colnames(A6_512_07) <- c("scenario","FO07")

   A6_512_17 <- rgdx.param("res_6_512_20-50_o3_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A6_512_17$d1  <- paste("6_512_20-50_o3_SIM_ ", A6_512_17$d1)
   colnames(A6_512_17) <- c("scenario","FO17")

# --- (6) 512_20-50_o3_SSB_07; 512_20-50_o3_SSB_17
   
   # A6SSB_512_07 <- rgdx.param("res_6_512_20-50_o3_SSB_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A6SSB_512_07$d1  <- paste("6_512_20-50_o3_SSB_ ", A6SSB_512_07$d1)
   # colnames(A6SSB_512_07) <- c("scenario","FO07")
   # 
   # A6SSB_512_17 <- rgdx.param("res_6_512_20-50_o3_SSB_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A6SSB_512_17$d1  <- paste("6_512_20-50_o3_SSB_ ", A6SSB_512_17$d1)
   # colnames(A6SSB_512_17) <- c("scenario","FO17")

# # --- (7) 511_20-50_o3_SIM_07 ; 511_20-50_o3_SIM_17 
#   
#   A7_511_07 <- rgdx.param("res_7_511_20-50_o3_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
#   A7_511_07$d1  <- paste("7_511_20-50_o3_SIM_ ", A7_511_07$d1)
#   colnames(A7_511_07) <- c("scenario","FO07")
#   
#   A7_511_17 <- rgdx.param("res_7_511_20-50_o3_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
#   A7_511_17$d1  <- paste("7_511_20-50_o3_SIM_ ", A7_511_17$d1)
#   colnames(A7_511_17) <- c("scenario","FO17")

   
# # --- (9) 512_Biogas_BR_07 ; 512_Biogas_BR_07 
#   
#   A9BR_Biogas_07 <- rgdx.param("res_9_512_Biogas_BR_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
#   A9BR_Biogas_07$d1  <- paste("9_512_Biogas_BR_ ", A9BR_Biogas_07$d1)
#   colnames(A9BR_Biogas_07) <- c("scenario","FO07")
#   
#   A9BR_Biogas_17 <- rgdx.param("res_9_512_Biogas_BR_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
#   A9BR_Biogas_17$d1  <- paste("9_512_Biogas_BR_ ", A9BR_Biogas_17$d1)
#   colnames(A9BR_Biogas_17) <- c("scenario","FO17")
#   
# # --- (9) 512_Biogas_SIM_07 ; 512_Biogas_SIM_17
#   
#   A9_Biogas_07 <- rgdx.param("res_9_512_Biogas_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
#   A9_Biogas_07$d1  <- paste("9_512_Biogas_SIM_ ", A9_Biogas_07$d1)
#   colnames(A9_Biogas_07) <- c("scenario","FO07")
#   
#   A9_Biogas_17 <- rgdx.param("res_9_512_Biogas_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
#   A9_Biogas_17$d1  <- paste("9_512_Biogas_SIM_ ", A9_Biogas_17$d1)
#   colnames(A9_Biogas_17) <- c("scenario","FO17")
#   
# # --- (10) 162_50-100_0_BR_07 ; 162_50-100_0_BR_17

  # A10BR_162_07 <- rgdx.param("res_10_162_50-100_0_BR_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
  # A10BR_162_07$d1  <- paste("10_162_50-100_0_BR_ ", A10BR_162_07$d1)
  # colnames(A10BR_162_07) <- c("scenario","FO07")
  # 
  # A10BR_162_17 <- rgdx.param("res_10_162_50-100_0_BR_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
  # A10BR_162_17$d1  <- paste("10_162_50-100_0_BR_ ", A10BR_162_17$d1)
  # colnames(A10BR_162_17) <- c("scenario","FO17")

# # --- (10) 162_50-100_0_SIM_07 ; 162_50-100_0_SIM_17

   A10_162_07 <- rgdx.param("res_10_162_50-100_0_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A10_162_07$d1  <- paste("10_162_50-100_0_SIM_ ", A10_162_07$d1)
   colnames(A10_162_07) <- c("scenario","FO07")

   A10_162_17 <- rgdx.param("res_10_162_50-100_0_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A10_162_17$d1  <- paste("10_162_50-100_0_SIM_ ", A10_162_17$d1)
   colnames(A10_162_17) <- c("scenario","FO17")

# --- (101) 162_50-100_0_SIM_07 ; 162_50-100_0_SIM_17
   
   A101_162_07 <- rgdx.param("res_101_162_50-100_0_NOM_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A101_162_07$d1  <- paste("101_162_50-100_0_NOM_SIM_ ", A101_162_07$d1)
   colnames(A101_162_07) <- c("scenario","FO07")

   A101_162_17 <- rgdx.param("res_101_162_50-100_0_NOM_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A101_162_17$d1  <- paste("101_162_50-100_0_NOM_SIM_ ", A101_162_17$d1)
   colnames(A101_162_17) <- c("scenario","FO17")

# # --- (11) 151_u50_0_148_SIM_07 ; 151_u50_0_148_SIM_17

   # A11_151_07 <- rgdx.param("res_11_151_u50_0_148_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A11_151_07$d1  <- paste("11_151_u50_0_148_SIM_ ", A11_151_07$d1)
   # colnames(A11_151_07) <- c("scenario","FO07")
   # 
   # A11_151_17 <- rgdx.param("res_11_151_u50_0_148_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   # A11_151_17$d1  <- paste("11_151_u50_0_148_SIM_ ", A11_151_17$d1)
   # colnames(A11_151_17) <- c("scenario","FO17")

# --- (12) 151_50-100_0_SIM_07  ; 151_50-100_0_SIM_17

  A12_151_07 <- rgdx.param("res_12_151_50-100_0_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
  A12_151_07$d1  <- paste("12_151_50-100_0_SIM_ ", A12_151_07$d1)
  colnames(A12_151_07) <- c("scenario","FO07")

  A12_151_17 <- rgdx.param("res_12_151_50-100_0_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
  A12_151_17$d1  <- paste("12_151_50-100_0_SIM_ ", A12_151_17$d1)
  colnames(A12_151_17) <- c("scenario","FO17")

# # --- (13) 151_u50_0_142_SIM_07 ; 151_u50_0_142_SIM_17

   A13_151_07 <- rgdx.param("res_13_151_u50_0_142_SIM_07_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A13_151_07$d1  <- paste("13_151_u50_0_142_SIM_ ", A13_151_07$d1)
   colnames(A13_151_07) <- c("scenario","FO07")

   A13_151_17 <- rgdx.param("res_13_151_u50_0_142_SIM_17_until_2010.gdx","p_sumSimRes",names=c("d1","d2"),compress="true");
   A13_151_17$d1  <- paste("13_151_u50_0_142_SIM_ ", A13_151_17$d1)
   colnames(A13_151_17) <- c("scenario","FO17")



 
# --- Select which farms should be assessed and compared in summary csv file
  
  all_data_FO07 <- list(  
                        #   A1BR_450_07,
                         #  A1_450_07,
                        #    A2_450_07,
                          # #    # A3_450_07,
                          A4_512_07,
                           A5_512_07, 
                          # # # A6BR_512_07,
                           A6_512_07,
                          # A6SSB_512_07,
                          # #  # A7_511_07,
                          # #  # A9BR_Biogas_07,
                          # #  # A9_Biogas_07,
                          # # A10BR_162_07,
                          A10_162_07,
                          A101_162_07,
                          # # # # A11_151_07,
                          A12_151_07,
                          A13_151_07
                            )
  
# --- All farm results for FO 07 into one data frame
  
  NewResults <- do.call("rbind", all_data_FO07)  

    
  all_data_FO17  <- list(NewResults,
                    #     A1BR_450_17,
                     #    A1_450_17,
                    #      A2_450_17,
                           # A3_450_17,
                         A4_512_17,
                          A5_512_17, 
                        # #  A6BR_512_17,
                         A6_512_17,
                        # A6SSB_512_17,
                        # # #  # A7_511_17,
                        # #  # A9BR_Biogas_17,
                        # #  # A9_Biogas_17,
                        # # A10BR_162_17,
                        A10_162_17,
                        A101_162_17,
                        # # # # A11_151_17,
                        A12_151_17,
                        A13_151_17
                        )
  

# --- Merge resutls for FO17 with data frame including results from FO07

  NewQM <- merge_recurse(  all_data_FO17, by="scenario", all.x = TRUE)


# ---- Cleaning the table: Order by X, round all numeric values in table & move column "X" in front 
 
  NewQM <- NewQM[order(NewQM$scenario),] 
  NewQM[is.na(NewQM)] <- 0
  NewQM[,-1] <- round(NewQM[,-1],2)
  

# --- (5) Save the updated QM file with the new revision

  write.csv(NewQM, file = "N://em//work1//FarmDyn//FarmDyn_Kuhn//19_01_04_test.csv", row.names=FALSE)
  
  
# --- (6) Save file with relevant results of the table
  
  tablePaper <- NewQM
  
  tablePaper <-  tablePaper[ grep("fertcostha", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("labourUse", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("CO2", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("N_N_", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("N_Y_", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("Y_N_", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("Y_Y_", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("SugarBeet", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("WinterWheat", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("za_NH3ManAppl", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zg_FarmGBalNall", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zg_FarmGBalP", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zg_ManImpNha", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zv_NSurplsim", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zw_yieldMass", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("SugarbeetYield", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("winterWheatYield", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("6_512_20-50_o3_SIM_  arab", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("CH4", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("MaizCCM", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zt_ManImpVol", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zf_PneedMin", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zg_ManExpNha", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zn_StorageIni", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zr_highRedNP", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zt_ManExpVol", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zg_ManImpQm", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("WinterBarley", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zm_ManVolMon_07", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("winterBarleyYield", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("WinterRape", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("winterBarleyYield", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("winterRapeYield", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("zg_FarmGBalN", tablePaper$scenario, invert = TRUE) , ]
  tablePaper <-  tablePaper[ grep("Winterbarley", tablePaper$scenario, invert = TRUE) , ]
  
  
  d101 <-  tablePaper[ grep("101_162", tablePaper$scenario, invert = FALSE) , ]
  names(d101)[names(d101) == 'FO07'] <- "10_arabsb_FO07"
  names(d101)[names(d101) == 'FO17'] <- "10_arabsb_FO17noMan"
  d101[] <- lapply(d101, gsub, pattern = "101_162_50-100_0_NOM_SIM_", replacement = "", fixed = TRUE)
  
  d10 <-  tablePaper[ grep("10_162", tablePaper$scenario, invert = FALSE) , ]
  d10 <- d10[,-which(names(d10)=="FO07")] 
  names(d10)[names(d10) == 'FO17'] <- "10_arabsb_FO17"
  d10[] <- lapply(d10, gsub, pattern = "10_162_50-100_0_SIM_", replacement = "", fixed = TRUE)
 
  d12 <-  tablePaper[ grep("12_151", tablePaper$scenario, invert = FALSE) , ]
  names(d12)[names(d12) == 'FO07'] <- "12_arabwr_FO07"
  names(d12)[names(d12) == 'FO17'] <- "12_arabwr_FO17"
  d12[] <- lapply(d12, gsub, pattern = "12_151_50-100_0_SIM_", replacement = "", fixed = TRUE)
  
  d13 <-  tablePaper[ grep("13_151", tablePaper$scenario, invert = FALSE) , ]
  names(d13)[names(d13) == 'FO07'] <- "13_arabNoMan_FO07"
  names(d13)[names(d13) == 'FO17'] <- "13_arabNoMan_FO17"
  d13[] <- lapply(d13, gsub, pattern = "13_151_u50_0_142_SIM_", replacement = "", fixed = TRUE)

  all_data_list <- list(d101,d10,d12,d13)
  arab <- merge_recurse(all_data_list, by="scenario", all.x = TRUE)
  arab[is.na(arab)] <- 0
  arab <- arab[c(7,8,14,15,12,11,13,9,10,16,17,4,6,3,5,1,2), ]
  
  write.csv(arab, file = "N://em//work1//FarmDyn//FarmDyn_Kuhn//19_01_03_arab_FINAL.csv", row.names=FALSE)
  
  
  d4 <-  tablePaper[ grep("4_512", tablePaper$scenario, invert = FALSE) , ]
  names(d4)[names(d4) == 'FO07'] <- "4_pigEx_FO07"
  names(d4)[names(d4) == 'FO17'] <- "4_pigEx_FO17"
  d4[] <- lapply(d4, gsub, pattern = "4_512_50-100_1_2_SIM_", replacement = "", fixed = TRUE)
 
  d5 <-  tablePaper[ grep("5_512", tablePaper$scenario, invert = FALSE) , ]
  names(d5)[names(d5) == 'FO07'] <- "5_pigMid_FO07"
  names(d5)[names(d5) == 'FO17'] <- "5_pigMid_FO17"
  d5[] <- lapply(d5, gsub, pattern = "5_512_50-100_2_3_SIM_", replacement = "", fixed = TRUE)
  
  d6 <-  tablePaper[ grep("6_512", tablePaper$scenario, invert = FALSE) , ]
  names(d6)[names(d6) == 'FO07'] <- "6_pigInt_FO07"
  names(d6)[names(d6) == 'FO17'] <- "6_pigInt_FO17"
  d6[] <- lapply(d6, gsub, pattern = "6_512_20-50_o3_SIM_", replacement = "", fixed = TRUE)
  
  all_data_list <- list(d4,d5,d6)
  fat <- merge_recurse(all_data_list, by="scenario", all.x = TRUE)
  fat[is.na(fat)] <- 0
  fat <- fat[c(9,10,11,12,17,16,20,14,15,13,2,24,21,23,19,22,18,6,8,5,7,3,1), ]
  
  write.csv(fat, file = "N://em//work1//FarmDyn//FarmDyn_Kuhn//19_01_03_fat_FINAL.csv", row.names=FALSE)
  

  
  
  
  
  
  
  
