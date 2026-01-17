
#######################################################################################################
#
# --- Analysis of on-farm compliance costs with the Fertilizier Ordinance (Till Kuhn, Wolgang Britz)
#
#      (1) Descriptive statistics
#      (2) Cluster analysis
#      (3) Meta-modell for sensitivity analysis
#
#######################################################################################################

# --- load library for SNQ estimation

  library(micEconSNQP)
  library(micEcon)
  library(systemfit)
  library(reshape2) 

# --- load library for GDX import / exports

  library(gdxrrw);
  rm(list=ls());
 
# --- load libary for data manipulation and Heckmann selection
  
  library(sampleSelection)
  library(gdata)

# --- load libary for margins calculation

  library(margins)


#
# --- Load Farmdyn results from GDX container and create initial data set
#

# type <- "Dairy";
# type <- "Arable";
 type <- "Fattners";
# type <- "Sows";
# type <- "60Cows5000lContract";
  
 igdx("N://soft//GAMS24.7new//24.7");
 inputFile <- paste("N://agpo//work2//britz_kuhnT//dairydyn_A//trunk//results//scengen//meta_fattners_dev1.gdx",sep = "");  
 
  
  data <- rgdx.param(inputFile,"p_res",names=c("d1","d2","d3","d4","d5"),compress="true");
 
  command = paste(c("d5"),"+",c("d2"),"~",c("d3"));   
  meta.res <- dcast(data,command);

# 
# --- Some initital data manipulation
# 
  
# --- First calculation of variables, replacing N/A with 0, change sign of profit reduction to have positive compliance costs
 
  meta.res$ProfitDiff <- meta.res$ProfitDiff * -1
  meta.res$ProfitDiffPer <- meta.res$ProfitDiff/meta.res$profit * 100;
  meta.res[is.na(meta.res)] <- 0

# --- Farmdyn results give very little compliance costs for farms which acutally have no compliance costs, therefore
#     profitDiff and ProfitDiffPer are replaced with 0 when Profitdiffper < 0.005%
 
  meta.res$ProfitDiffPer [meta.res$ProfitDiffPer <= 0.005]    <-  0 
  meta.res$ProfitDiff    [meta.res$ProfitDiffPer ==  0]       <-  0   
  
# --- Old data set used, where P soil status is not yet binary, therefore replace P soil status with 0 when 0.0005  
#     and with 1 when being 0.5
  
  meta.res$soilSharePenriched [meta.res$soilSharePenriched >= 0.5] <- 1
  meta.res$soilSharePenriched [meta.res$soilSharePenriched < 0.5] <- 0

##########################################################################################################
# 
# --- (1) DESCRIPTIVE STATISTICS
#  
########################################################################################################## 

   
   
##########################################################################################################
# 
# --- (3) META-MODEL FOR SENSITIVITY ANALYSIS
#  
########################################################################################################## 
   
# --- Create new data for the use in (3), keep only relevant variables

 
  res.mm <- meta.res[c(  "ProfitDiffPer" 
                        ,"CostsManureExport"
                        ,"porkPrice"
                        ,"nArabLand"
                        ,"fattnersLUdensity"
                        ,"MonthManStore"
                        ,"LowAppTechFD07"
                        ,"soilSharePenriched"
                                 )] 
  
   xo <- res.mm;    
  
#  
# --- Run simple linear OLS regression for checking  
#  
  
  linearOLS <- lm(ProfitDiffPer ~ .,data = xo)
  summary(linearOLS)     
  
#  
# --- Generate square, square root and interaction terms of independent variables  
#   


# --- Loops for variable creation only for independent variables, therefore exclude last two columns
    
  nCol <- (ncol(xo))
  colNames <- colnames(xo);

  
# ---  Generate square root
  
  for (i in 2:nCol ) {
    
    iName = colNames[i];
    
    newName = paste(iName,"_sqrt",sep="");        
    xo[,newName] <- xo[,i]^0.5;
    
  }
  
# --- Generate interaction terms of variables and square
  
  for (i in 2:nCol ){
    for ( j in i:nCol ){
      iName = colNames[i];
      jName = colNames[j];             
      newName = paste(iName,jName,sep="_");
      xo[,newName] = xo[,i]*xo[,j];
    }
  }
  
# --- Drop square root and square of binary variables
  
  xo$LowAppTechFD07_LowAppTechFD07 <- NULL
  xo$soilSharePenriched_soilSharePenriched <- NULL 
  xo$LowAppTechFD07_sqrt  <- NULL
  xo$soilSharePenriched_sqrt <- NULL

# --- Drop variables which are highly correlated to reduce multi-colinearity 
  
  nColOri <- ncol(xo)
  colNames = colnames(xo);
  nRowX <- nrow(xo)
  
  for (i in 2:nColOri) {
    
    curCol = colNames[i];
    
    # --- Build data which comprises all vars without i
        
    xtmp <- xo[1:nRowX,];    
    xtmp[curCol] <- NULL;
    xtmp <- data.matrix(xtmp);
    
    xdep <- data.matrix(xo[1:nRowX,curCol]);
    
          
    # --- Calculate R squared with all other vars    
          
    
    mod <- lm( xdep ~ xtmp);      
    multCor = sqrt(summary(mod)$r.squared)
    
    if ( multCor > 0.999 ){    
      out <- paste(curCol,multCor,sep=",");
      print(out);
      xo[,curCol]<-NULL;      
    }  
  }
      
#  
# --- Run simple non linear OLS regression for checking  
#  
  
   nonLinOLS <- lm(ProfitDiffPer ~ .,data = xo)
   summary(nonLinOLS) 
   sumNonLinOLS <- summary(nonLinOLS)     

#
# --- Result presentation of regression analysis
#   
      
# --- Plot modelled against fitted values  
   
   mar.default <- c(5,4,4,2) + 0.1
   par(mar = mar.default + c(0, 4, 0, 0)) 
   
   plot(nonLinOLS$fitted.values,xo$ProfitDiffPer, ylab="Simulated change in profit",
        xlab="Fitted change in profit", main="Change in profit (%)",
        xlim=c(10,0),ylim=c(10,0), cex.lab=2.0, cex.main = 2.0, cex.axis =2.0
   );  
   
# --- Calculate marginal effects  
  
#  m <- margins(nonLinOLS)
#  summary(m)  
#  plot(m)
   

               
# --- Create binary (compliance costs true/false) as dependent variable in first step of Heckman correction
             
  ys <- xo$ProfitDiffPer > 0   

# --- Create dependent varialbe for second step of Heckmann correction, has to be deleted in data set
  
  yo <- xo$ProfitDiffPer
  xo$ProfitDiffPer <- NULL
 
# --- Create new data set for selection equation (step one), therefore only original independent variables are used (linear assumption)
  
  xs <- res.mm
  xs$ProfitDiffPer <- NULL
  
  
# --- Convert to data matrix for estimation purpose    
  
  xs<- data.matrix(xs)
  xo<- data.matrix(xo)
  
# --- Heckman equation (selection equation, estimation equation)   

  heck <- heckit( ys ~ xs, yo ~ xo )
  summary(heck)
  

#######################################################################################################################################  
#  
#  ------------------------------------------------- OLD SYNTAX ---------------------------------------------------------------------
#  
#######################################################################################################################################
  
  # --- Table of Pearson's correlation coefficients rounded to two decimal places for pre-check for multicollinerarity
   
   OverviewCor <- 
   cor( cbind (meta.res$CostsManureExport,meta.res$soilSharePenriched,meta.res$nArabLand, 
               meta.res$fattnersLUdensity,meta.res$MonthManStore 
                    ) )
  
   round(OverviewCor,2)   
   
                         );
  
 

  test <- step(null, scope=list(lower=null, upper=full), direction="both",trace=3);
  
  summary(test);
  
  # --- Check model for multicollinearity using variance inflaction factor
  
  vif(test);
  
  
# --- plot for selected model observed vs. fitted values  
   
   mar.default <- c(5,4,4,2) + 0.1
   par(mar = mar.default + c(0, 4, 0, 0)) 
  
  plot(test$fitted.values,meta.res$ProfitDiffPer, ylab="Simulated change in profit",
       xlab="Fitted change in profit", main="Change in profit (%)",
       xlim=c(-10,0),ylim=c(-10,0), cex.lab=2.0, cex.main = 2.0, cex.axis =2.0
  );

  
# --- created diagramm of frequency of different compliance costs
  
#  meta.res$groupProfitDiffPer  <- cut(x=meta.res$ProfitDiffPer, breaks=c(-20,-5,-4,-3,-2,-1,0),
#                                        labels = c("-4-5%","-3-4%","-2-3%","-1-2%","0-1%", "0%")
#  );
 
   meta.res$groupProfitDiffPer  <- cut(x=meta.res$ProfitDiffPer, breaks=c(-12,-5,-4,-3,-2,-1,-0.1,0),
                                      labels = c(">-5%","-4-5%","-3-4%","-2-3%","-1-2%","-0-1%", "0%")
  ); 
  
  table(meta.res$groupProfitDiffPer);
  
# --- barplot with relativ values
  
  mar.default <- c(5,4,4,2) + 0.1
  par(mar = mar.default + c(0, 4, 0, 0)) 
  
  relativeProfitGroups <-table(meta.res$groupProfitDiffPer) / sum(table(meta.res$groupProfitDiffPer)) * 100;
  
  barplot(relativeProfitGroups, 
          main="", xlab = "Change in profit", ylab = "Share of farms [%]",ylim=c(0,40),
          cex.lab=1.5, cex.axis =1.5, cex.names = 1.5
    );
  
# --- barplot with absolut values  
  
  mar.default <- c(5,4,4,2) + 0.1
  par(mar = mar.default + c(0, 4, 0, 0)) 
  
  barplot(table(meta.res$groupProfitDiffPer), 
          main="", xlab = "Change in profit", ylab = "Number of farms (n = 1,000)",
          cex.lab=2.2, cex.axis =2.2, cex.names = 2.2
          #       , cex.main = 2.0, 
  );
  

# --- Some deskriptive statistics
  
  plot(meta.res$soilSharePenriched,meta.res$ProfitDiffPer) ;
 
  plot(meta.res$CostsManureExport,meta.res$ProfitDiffPer) ;
  
  plot(meta.res$fattnersPerHaArab,meta.res$ProfitDiffPer) ;
  
  plot(meta.res$porkPrice,meta.res$ProfitDiffPer)
  
  plot(meta.res$profit)
  
  plot(meta.res$ProfitDiff)
  
  plot  (meta.res$ProfitDiffPer, xlim=c(0,1000),ylim=c(-100,0),)
  
  