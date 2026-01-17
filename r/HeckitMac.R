#-------------------------------------------------------------------------------------
#
#
#
# heckit-model in R, applied to marginal abatement costs of emissions
#
# Calculate marginal values, taking into account interaction effects
#
#
# Wolfgang Britz, Bernd Lengers
#
# December 2012
#
#--------------------------------------------------------------------------------------

#-----------------loading pacages----------------

 library("sampleSelection")
 library("gdata")

#----------------------- Loading data -----------

 datafile <- "metaTest121206refind.csv"
# datafile <- "metaTest2.csv"

 workmat <- read.table(datafile, header = T, sep = ";")
 attach(workmat)

#----------------------- Data preparation -------

# --- store original data on matrix x 

  x <- data.frame(workmat)

# --- if necessary, drop certain reduction levels

  x$redLevl = x$redLevl * 100 + 1

# --- test the effect of the zeros in the estimated macs

#   x <- x[ ( (x$mac > 1.E-3) | (x$mac == 0)), ]

#
#  --- nonsense observations: farms never have serious ACs ... no herd?
#

   x <- x[ ( ((x$mac < 0.078) | (x$mac > 0.0805)) | (x$nCows < 180) ),]

   nRowX <- nrow(x)

# --- dependent of selection equation with threshold value for selection

  ys <- x$mac > 0

# --- dependent of outcome equation

  yo <- x$mac * 1000

#----------------------- Drop vars from design matrix which are not needed -----------

#  x$aks <- x$aks/x$nCows
  
  x$X   <- NULL; 
  x$X.1 <- NULL;
  x$X.2 <- NULL;

  x$mac   <- NULL;
  x$avAC  <-NULL;
  x$totAC <- NULL;

#
#----------------------- add observations for effect simulation ----------------------
#
  nCol <- ncol(x);
  xsim = colMeans(x);

  indexRedLevl <- which(colnames(x)=="redLevl")

  xmin <- apply(x, 2, function(x) min(x[x!=0]) )
  xmax <- apply(x, 2, function(x) max(x[x!=0]) )

#
# --- add observations which add 1 to the mean, independent for each variable
#  
  for (iRedLevl in 0:19){
    #
    # --- start with sample means and set reduction level for GHG
    #     to iRedLevl
    #
    xadd <- xsim;
    xadd[indexRedLevl] <-   xmin[indexRedLevl] +
                           (xmax[indexRedLevl]-xmin[indexRedLevl])/19 * iRedLevl;
    
    #
    # --- add sample means with updated reduction levl
    #
    x <- rbind(x,xadd)
    yo <- append(yo,NA)
    ys <- append(ys,NA)
    #
    # --- now increase each variable by 1,
    #     keeping the others at their start levl = means
    #     (exemption is the reduction level)
    for (i in 1:nCol ){
      xadd    <- xsim;  
      xadd[indexRedLevl] <-  xmin[indexRedLevl] +
                            (xmax[indexRedLevl]-xmin[indexRedLevl])/19 * iRedLevl;
      xadd[i] <- xadd[i]+1;
      
      x <- rbind(x,xadd)   
      yo <- append(yo,NA)
      ys <- append(ys,NA)
    }
  }
#
# --- section to show estimate at mean of indepdendent vars,
#     changing each var from min to max
#

  for (iLevl in 0:20){
    
    for (i in 1:nCol ){
      #
      # --- start with sample means
      #
      xadd <- xsim
      #
      # --- set simulation level for current dependent var
      #
      xadd[i] <- xmin[i] + (xmax[i]-xmin[i])/20 * iLevl;
      #
      # --- add sample means with updated reduction levl
      #
      x <- rbind(x,xadd)
      yo <- append(yo,NA)
      ys <- append(ys,NA)
    }
  }
  
#----------------------- Estimation --------------------------------------------------

# --- selection model: copy original explanatories and drop non-signficant vars

  xo <- x;  
  nColOri <- ncol(xo)
  nCol <- ncol(xo)
  colNames <- colnames(xo);


# --- selection model: generate transformations for
#                      explanatory var

 for (i in 1:nCol ){
   
    iName = colNames[i];
   
    newName = paste(iName,"_sqrt",sep="");        
    xo[,newName] <- xo[,i]^0.5;

    newName = paste(iName,"_2",sep="");
    xo[,newName] <- 1/xo[,i]^2 * 100;
 }

# --- selection model: generate interaction terms
#                     including transformations  
  
  nCol <- ncol(xo)
  colNames <- colnames(xo);

  for (i in 1:nCol ){
    for ( j in i:nCol ){
       iName = colNames[i];
       jName = colNames[j];             
       newName = paste(iName,jName,sep="");
       xo[,newName] = xo[,i]*xo[,j];
    }
  }

  nColO = ncol(xo); 
  colNames = colnames(xo);

#
# --- run regression with each variables against all others and drop
#     variables which have a very high correlation

 for (i in (nColOri+1):nColO ){
  
  
    curCol = colNames[i];
    #
    # ---- build data which comprises all vars withpout i
    #      
    xtmp <- xo[1:nRowX,];    
    xtmp[curCol] <- NULL;
    xtmp <- data.matrix(xtmp);
        
    xdep <- data.matrix(xo[1:nRowX,curCol]);
    
    #      
    #       ---- calculate R squared with all other vars    
    #      
    
    mod <- lm( xdep ~ xtmp);      
    multCor = sqrt(summary(mod)$r.squared)

    if ( multCor > 0.999 ){    
        out <- paste(curCol,multCor,sep=",");
        print(out);
        xo[,curCol]<-NULL;      
    }  
 }

 head(xo)

#
# --- copy to explanatory variables for the selection step,
#     sharper threshold as ML estimator is more sensitive
#     to ill-conditioned matrices
#  

 xs<-xo
 nColO = ncol(xo); 
 colNames = colnames(xs);

 for (i in (nColOri+1):nColO ){
  
  
    curCol = colNames[i];
    #
    # --- build data which comprises all vars
    #     withpout the current one
    #      
    xtmp <- xs[1:nRowX,];    
    xtmp[curCol] <- NULL;
    xtmp <- data.matrix(xtmp);
  
    xdep <- data.matrix(xs[1:nRowX,curCol]);
  
    #      
    # --- calculate R squared with all other vars    
    #      

    mod <- lm( xdep ~ xtmp);      
    multCor = sqrt(summary(mod)$r.squared)
  
    #
    # --- if multiple correlation exceeds threshold,
    #     remove the variable 
    #  
    if ( multCor > 0.99 ){    
      out <- paste(curCol,multCor,sep=",");
      print(out);
      xs[,curCol]<-NULL;      
    }  
 }

 head(xs);

#
# ---- convert to matrix for estimation purposes
#

  xs<- data.matrix(xs)
  xo<- data.matrix(xo)

#---- estimate heckit model two stage and report

  heck <- heckit(ys ~ xs, yo ~ xo, printLevl=30);
  sumheck = summary(heck)
#
# --- now we drop explanatory variables until all are significant
#

#
# --- get estimated parameters
#

  estimates <- sumheck$estimate;
#
# --- last three variables are mills ration etc.,
#     exclude from test

  nPars = (nrow(estimates)-3);
  mPars = nPars;
  oriRowNames = rownames(estimates); 

  for(i in 1 : nPars)
  {
    #
    # --- find the variable (excluding the intercept)
    #     with the highest prob being equal to zero
    #
    maxProb = 0;
    for ( j in 1 : mPars){    
         
        testName = rownames(estimates)[j]
        if ( !startsWith(testName,"(Intercept)") ){
         
            prob = estimates[j,"Pr(>|t|)"];  
            if ( prob > maxProb){
               maxProb = prob;  
               rname   = rownames(estimates)[j]   
            }
        }
    }   
#    
#   --- drop variable if not signifiant at the 10% levl
#       
     if ( maxProb  > 0.05 ){
#       
#       --- drop either from xs or xo        
#     
       if ( startsWith(rname,"xs") ){          
           name = substr(rname,start=3,stop = 1000000L)
           xs <- data.frame(xs);
           xs<-xs[!colnames(xs) %in% name];
           xs <- data.matrix(xs);           
        }   
        else {
          name = substr(rname,start=3,stop = 1000000L)
          xo <- data.frame(xo);
          xo<-xo[!colnames(xo) %in% name];
          xo <- data.matrix(xo);
          
        }
#          
#       ---- re-estimate    
#                  
        heck <- heckit(ys ~ xs, yo ~ xo, printLevl=30);
        sumheck = summary(heck)
        
        estimates <- sumheck$estimate;       
        mPars = (nrow(estimates)-3);
        print(paste("dropped ",rname));
    
     }
  }

#
# ---- output final model
#
  sumheck;
#
# --- prepare data and compute VIF-value for selected set of 
#     explanatory variables of the output equation

  data <- cbind(yo,xo)
  heck$outcome$data <- data.frame(data)

  vif(lm(heck$outcome$data));

# --- prepate for marginal effect calculation of selection step

  data <- cbind(ys,xs)
  heck$probit$data <- data.frame(data)

#
# --- compute VIF-value for selected set of explanatory variables
#     of the selection equation
#
  vif(lm(heck$probit$data));


# --- include script with marginal effects calculation

  source("mfx_full.r")

# --- report marginal effects of selection steps

  mfx(heck$probit)
#
# --- get fitted values and plot
#
  fitted <- fitted(heck,part="outcome")
  plot(fitted,yo[1:nRowX])
#
# --- estimate selection equation separately (gives same results)
#
  myProbit <- glm(ys ~ xs, family = binomial(link = "probit"))
#
# --- predict probs for selection model (also for non-observed outcomes)
#
  nRow <- nrow(xs)
  xsEnd <- xs[(nRowX+1):nRow,]
  xoEnd <- xo[(nRowX+1):nRow,]
#
# --- predictions, included (mean + 1 observation where yo/xo is NA)
#
  fittedProb <- predict(myProbit,as.data.frame(xs),type="link")
#
# --- calculate inverse Mills Ratio
#
  IMR <- dnorm( fittedProb ) / pnorm ( fittedProb )
#
# --- get IMR for the forecast (non observed)
#
  IMR <- IMR[(nRowX+1):nRow]  
#
# --- get coefficients for lm model
#
  coefficients <- heck$lm$coefficients
#
# --- generate data frame for prediction, intercept + xo + IMR
#
  data <- cbind(rep(1,length(xoEnd[,1])),xoEnd)
  data <- cbind(data,IMR)
  data <- data.matrix(data)
#
# --- forecast outcome equation
#
  fittedTest <- data.frame (t ((data %*% coefficients)[,1]) )
#
# --- calculate effects (forecast minus forecast at means)
#

  xEffects   <- data.frame()
  
  nCol <- ncol(x);


for (iRedLevl in 1:20){
  #    
  #   --- offset for current reduction level in rows of xo/xs 
  #    
  offset <- (iRedLevl-1) * (nCol+1);
  #
  #   --- comparison point: estimate at mean of all explanatories
  #                         and redlevel at iRedLevl           
  #    
  comp   <- rep( fittedTest[(offset+1)],nCol );
  if ( iRedLevl == 10)
    print(paste(iRedLevl,fittedTest[(offset+1)]));
  
  
  #    
  #   --- effects: estimate at explanatory i plus 1
  #                minus comparison point 
  #    
  xeff       <- fittedTest[(offset+2):(offset+2+nCol-1) ] - comp;
  colnames(xeff) <- colnames(x);  
  
  xEffects   <- rbind(xEffects,xeff);
  #    
  #   --- set column names and add to data frame
  #    
}
 
 print(xEffects);

 for( i in 1:ncol(xEffects) ){
  
   plot(xEffects[,i],ylab=names(xEffects[i]),type="l",col="blue",xlab="Reduction level");    
   title(main="Marginal Effects", col.main="red", font.main=4)
 }

colors <- seq(1:ncol(xEffects));
plot(xEffects[,1],ylim=range(xEffects[,-1]),type="l",ylab="Marginal MAC",xlab="Reduction level",col=1);
for( i in 1:ncol(xEffects) )  
  lines(xEffects[,i],ylim=range(xEffects[,-1]),type="l",col=i,lwd=c(2,5,2,5));

legend(10,25,colnames(xEffects),lty=c(1,1), # gives the legend appropriate symbols (lines)       
       lwd=c(2.5,2.5),col=colors);
title(main="Marginal Effects", col.main="red", font.main=4) 


start <- offset + nCol + 1
xEstimates <- data.frame()

 for (iRedLevl in 1:21){
  #    
  #   --- offset for current reduction level in rows of xo/xs 
  #    
  offset <- start + (iRedLevl-1) * (nCol);
  #    
  #   --- effects: estimates at explanatory i plus 1

  xest           <- fittedTest[(offset+1):(offset+1+nCol-1) ];
  colnames(xest) <- colnames(x);
  xEstimates     <- rbind(xEstimates,xest);
  #    
  #   --- set column names and add to data frame
  #    
 }

 print (xEstimates)
 
for( i in 1:ncol(xEstimates) ){
  
  plot(xEstimates[,i],ylab="Estimted MAC",type="l",col="blue",
        xlab=paste("min -> max of",names(xEstimates[i])));    
  title(main=paste("Estimates depending on ",names(xEstimates[i])),col.main="red", font.main=4)
}

colors <- seq(1:ncol(xEstimates));
plot(xEstimates[,i],ylim=range(xEstimates[,-1]),type="l",ylab="MAC",xlab="min -> max of independent",col=i);
for( i in 1:ncol(xEstimates) )  
  lines(xEstimates[,i],ylim=range(xEstimates[,-1]),type="l",col=i,lwd=c(2,5,2,5));

legend(10,80,colnames(xEstimates),lty=c(1,1), # gives the legend appropriate symbols (lines)       
       lwd=c(2.5,2.5),col=colors);
       




  
 
  