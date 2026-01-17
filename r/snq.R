#
# --- load library for SNQ estimation
#
  library(micEconSNQP)
  library(micEcon)
  library(systemfit)
  library(reshape2)

#
# --- load library for GDX import / exports
#
  library(gdxrrw);
  rm(list=ls());
 
#
#   --- load simulated results from GDX container (type=name of scenario added in GUI)
#
  type <- "Dairy";
# type <- "Arable";
#  type <- "Fattners";
# type <- "Sows";
# type <- "60Cows5000lContract";
  
#  igdx("N://soft//gams");
 igdx("N://soft//GAMS25.1");
 inputFile <- paste("C://farmdyn//results//scenGen//meta_",type,".gdx",sep="");
# inputFile <- paste("N://em//work1//FarmDyn//FarmDyn_Schaefer//CurrentLocal_FarmDyn//trunk//results//scenGen//meta_",type,".gdx",sep="");
#  inputFile <- paste("N://agpo//work1//dairydyn//results//scengen//meta_",type,".gdx",sep = "");
#  inputFile <- paste("U://Seidel//FarmDyn_Seidel//results//scenGen//meta_",type,".gdx",sep = "");
  
  data <- rgdx.param(inputFile,"p_res",names=c("d1","d2","d3","d4","d5"),compress="true");
 
  command = paste(c("d5"),"+",c("d2"),"~",c("d3"));   
  meta.res <- dcast(data,command);
  
  # --- replace NA in dataset with zero
  
  meta.res[is.na(meta.res)] <- 0;
  
 
# --- dairy: test that milk is produced if there are cows
if (type == "Dairy" | type == "60Cows5000lContract"){
  if ( "nCows" %in% colnames(meta.res))
    meta.res$test = meta.res$milk/meta.res$nCows;}
if (type == "Sows"){
  if ( "nSows" %in% colnames(meta.res))
    meta.res$test = meta.res$pigletsSold/meta.res$nSows;}
if (type == "Fattners"){
  if ( "nFattners" %in% colnames(meta.res))
    meta.res$test = meta.res$pigMeat/meta.res$nFattners;}
if (type == "Arable"){
  if( "arab" %in% colnames(meta.res))
    meta.res$test = (meta.res$SummerCere+meta.res$WinterWheat+meta.res$WinterBarley+meta.res$WinterRape)/meta.res$arab;}

  
# --- replace NA in dataset with zero

  meta.res[is.na(meta.res)] <- 0;

#
# --- Editing Dataset
#

# --- if nCows is not included in dataset, add new variable nCows with zero values

  if ( !"nCows" %in% colnames(meta.res) )
    meta.res$nCows <- 0;
  if ( !"nSows" %in% colnames(meta.res) )
    meta.res$nSows <- 0;
  if ( ! "nFattners" %in% colnames(meta.res) )
    meta.res$nFattners <- 0;
  
# --- define new variable cowsPerAk (not used for estimation)
# meta.res$profit = meta.res$profit;
#  if ( "aks" %in% colnames(meta.res) )
#    if ( "nCows" %in% colnames(meta.res) )
#        meta.res$cowsPerAk <- meta.res$nCows / meta.res$aks;

# --- define variable haPerAk 
    
  if ( "arab" %in% colnames(meta.res)){
    meta.res$haPerAk <- meta.res$arab / meta.res$aks;
    }  
  
# --- if cropQ is not included in dataset as one aggregated variable, 
#     add the individual crops and their prices to dataset
#     and aggregate individual crops to cropQ using mean prices as weights 

if ( !"cropQ" %in% colnames(meta.res)){

  cropNames <- c("SummerCere","WinterWheat","WinterBarley","WinterRape","Potatoes","SugarBeet","MaizCorn",
                 "SummerPeas","SummerBeans","MaizCCM","MaizSil","WheatGPS");
  
  cropNames <- c("WinterWheat","WinterRape");
  
  
  meta.res$cropQ <- 0;
  
  for ( crop in cropNames){
    
    priceName <- paste(crop,"Price",sep="");

    
    if ( !crop  %in% colnames(meta.res) ) {
      meta.res[,crop]       <- 0;  
      meta.res[,priceName]  <- 0;
    }
    
    if ( !priceName  %in% colnames(meta.res) )
      meta.res[priceName]  <- 0;  
    
      meta.res[,"cropQ"] <- meta.res[,"cropQ"]+meta.res[,crop]*mean(meta.res[,priceName])/100;   
  }
}

  

# --- add columns regarding costs of crop production
#     if not yet included in dataset and set values to zero
  
  if ( ! "cropRev" %in% colnames(meta.res) )
    meta.res$cropRev <- 0;

  if ( ! "cashCropCost" %in% colnames(meta.res) )
    meta.res$cashCropCost <- 0;

  if ( ! "vCostO" %in% colnames(meta.res) )
    meta.res$vCostO <- 0;

  if ( ! "cropInputsPrice" %in% colnames(meta.res) ){
#    meta.res$cropInputsPrice <- 1;
    meta.res$inv <-  meta.res$inv + meta.res$cropCost;
    meta.res$cropCost <- NULL;
    meta.res$cropCostV <- NULL;
  } 
  
# --- add average crop price

  if ( ! "cropP" %in% colnames(meta.res) ) 
    meta.res$cropP <- meta.res$cropRev/meta.res$cropQ;
  
  meta.res$cropP[meta.res$cropQ == 0] <- NaN;
  

# --- add variable costs for crop production (arable land and grassland)
#     and related price index
  
  if ( "cropInputsPrice" %in% colnames(meta.res) ){
  
    meta.res$cropCostV <- meta.res$cropCost; 
    meta.res$cropCostP <- meta.res$cropInputsPrice; 
    meta.res$cropCostQ <- -meta.res$cropCostV/meta.res$cropCostP;
    }  
  
# --- set na to 0 
  
  meta.res[is.na(meta.res)] <- 0;


# --- add column with rentP and InvPrice set equal to 1
   
    meta.res$rentP       =  1;  # not used anymore
  if(! "InvPrice" %in% colnames(meta.res))
    meta.res$InvPrice    =  1; 
  
# --- calculate quantity of investments as ratio of total expenses for investments and price
  
  if ( ! "invQ" %in% colnames(meta.res) )
    meta.res$invQ       =  -meta.res$inv/meta.res$InvPrice;

###
# --- adjustments for dairy branch
###
  
  if (type == "Dairy" | type == "60Cows5000lContract"){   
   
    # --- add milk price equal to 0 if no milk price in dataset
       
      if (! "milkPrice" %in% colnames(meta.res))
           meta.res$milkPrice = 0;
      
    # --- scale milk price from cent / kg to Euro / ton
    #
    #  meta.res$milkPriceOri <- meta.res$milkPrice * 10;
    
    # --- replace milk price by average of the difference of animal revenues 
    #     and animal production costs per t of milk
    
      meta.res$milkPrice[meta.res$test > 2]   <-  (
        (meta.res$animRev - meta.res$vCostO) / meta.res$milk )[meta.res$test > 2];
    
    # --- set milk price to zero if negative
      
      meta.res$milkPrice[meta.res$milkPrice < 0]   <-  0;
    
    # --- shift the zero observation for milk quantities
    #     with the median difference between milk price and average revenues
    
      meta.res$milkPrice[meta.res$milk == 0] = 
        ( meta.res$milkPriceOri
          + (median(meta.res$milkPrice) - median(meta.res$milkPriceOri))
        )[meta.res$milk == 0];
    
    #
    # --- quantity index for concentrates based on mean concentrate prices
    #
      if ( !"concCattle" %in% colnames(meta.res)){
        
        meta.res$oilsP[meta.res$oilsP == 0] = median(meta.res$oilsP);
        
        checkNames <- c("ConcCattle1","ConcCattle2","ConcCattle3","OilsForFeed");
        for (checkName in checkNames){
          if ( !checkName %in% colnames(meta.res) )
            meta.res[checkName] <- 0;
        }
        
        concPrices <- c("conc1Price", "conc2Price", "conc3Price", "oilsP");
        for (concPrice in concPrices){
          if (!concPrice %in% colnames(meta.res))
            meta.res[concPrice] <- 0;
        }
        
        meta.res$concCattle  <-  -meta.res$ConcCattle1 * mean(meta.res$conc1Price) -
                                  meta.res$ConcCattle2 * mean(meta.res$conc2Price) -
                                  meta.res$ConcCattle3 * mean(meta.res$conc3Price) -
                                  meta.res$OilsForFeed        * mean(meta.res$oilsP);
        
        # --- add up value of concentrates
        
        meta.res$concCattleV <-  (meta.res$ConcCattle1) * meta.res$conc1Price +
                                (meta.res$ConcCattle2) * meta.res$conc2Price + 
                                (meta.res$ConcCattle3) * meta.res$conc3Price +
                                (meta.res$OilsForFeed)        * meta.res$oilsP;
      }  
      
      #   --- and define from there average price 
      
      meta.res$concCattleP = meta.res$concCattleV / -meta.res$concCattle;
      
      #   --- replace missing price observations by median
      
      meta.res[is.na(meta.res)] <- 0;
      meta.res$concCattleP[meta.res$concCattleP == 0] <- median(meta.res$concCattleP);
  }
  
###
# --- adjustments for pig branches
###
  
  
  
  if (type == "Fattners" | type == "Sows"){
    
    meta.res$porkPriceOri = meta.res$porkPrice;
    meta.res$porkPrice    = meta.res$porkPriceOri;
    if(! "intRev" %in% colnames(meta.res))
      meta.res$intRev    =  0; 
    
    if(! "pigletPrice" %in% colnames(meta.res))
      meta.res$pigletPrice=  42; 

    meta.res$porkPrice[meta.res$test > 2]   <-  (
      ( meta.res$animRev
      + meta.res$intRev  
      - meta.res$vCostO
       -meta.res$pigletsBought*meta.res$pigletPrice) / meta.res$pigMeat )[meta.res$test > 2];
    
    # --- set milk price to zero if negative
    
    meta.res$porkPrice[meta.res$porkPrice < 0]   <-  0;
    
    # --- shift the zero observation for milk quantities
    #     with the median difference between milk price and average revenues
    
    meta.res[is.na(meta.res)] <- 0;
    meta.res$porkPrice[meta.res$pigMeat == 0] = 
      ( meta.res$porkPriceOri
        + (median(meta.res$porkPrice) - median(meta.res$porkPriceOri))
      )[meta.res$pigMeat == 0];
    
    
    #
    # --- pig feed
    #
    
    
    

  
    
    pigFeed <- c("WinterWheatF","SummerCereF","WinterBarleyF","MaizCCMF","MinFu","SoyBeanMeal","SoyBeanOil",
                "WinterWheatPrice","SummerCerePrice","WinterBarleyPrice","maizCCMPrice","minFuPrice","soyBeanMealPrice","soyBeanOilPrice");
    
    for ( i in pigFeed ){
      if ( !i %in% colnames(meta.res) )
        meta.res[i] <- 0;
    }
    
    
    
    # --- aggregate feeds to one variable
    
      meta.res$feedPig  <-   -meta.res$MinFu       * mean(meta.res$minFuPrice) -
                              meta.res$SoyBeanMeal * mean(meta.res$soyBeanMealPrice) -
                              meta.res$SoyBeanOil  * mean(meta.res$soyBeanOilPrice) -
                              meta.res$MaizCCMF    * mean(meta.res$maizCCMPrice) -
                              meta.res$WinterWheatF * mean(meta.res$WinterWheatPrice) -
                              meta.res$SummerCereF * mean(meta.res$SummerCerePrice) -
                              meta.res$WinterBarleyF * mean(meta.res$WinterBarleyPrice);
    
    # --- add up value of concentrates
    
      meta.res$feedPigV  <- meta.res$MinFu       * meta.res$minFuPrice +
                            meta.res$SoyBeanMeal * meta.res$soyBeanMealPrice+
                            meta.res$SoyBeanOil  * meta.res$soyBeanOilPrice+
                            meta.res$MaizCCMF    * meta.res$maizCCMPrice+
                            meta.res$WinterWheatF * meta.res$WinterWheatPrice+
                            meta.res$SummerCereF * mean(meta.res$SummerCerePrice)+
                            meta.res$WinterBarleyF * meta.res$WinterBarleyPrice; 
  
    # --- and define from there average price 
  
      meta.res$feedPigP = meta.res$feedPigV / -meta.res$feedPig;
  
    # --- replace missing price observations by median
   
      meta.res[is.na(meta.res)] <- 0;
      meta.res$feedPigP[meta.res$feedPigP == 0] <- median(meta.res$feedPigP);
  }    
    
    
    
    
# --- replace nonsense entries from GAMS (must stem from a division by a very small number)
#
#  meta.res$offFarmP[meta.res$offFarmP < min(meta.res$wageRateHourly)]  = 0;
#
# --- replace zero observation aveage per hour wages by wage rate for 50% job
#
#  meta.res$offFarmP[meta.res$offFarmP == 0]   <- meta.res$wageRateHalf[meta.res$offFarmP == 0];

#
# --- add squared variables  
#
if(mean(meta.res$nCows)>0){
    meta.res$nCowsSqr = meta.res$nCows^2;
    meta.res$grasSqr = meta.res$gras^2
}
  meta.res$arabSqr = meta.res$arab^2;
if(mean(meta.res$nFattners)>0)
  meta.res$nFattnersSqr = meta.res$nFattners^2;
if(mean(meta.res$nSows)>0)
  meta.res$nSowsSqr = meta.res$nSows^2;
  

#
# --- Definition of Fixed Factors, Netput Quantities and Netput Prices
#
#
# --- declare columns for fixed factos (data driver, )
#     possZNames = possible fixed factors

# possZNames <- c("milkYield","cowsPerAk","nCows","nSows", "nFattners", "aks","grasSqr","arabSqr","stockingRate","arabShare")
  
#
# --- atttention: gras must come first to ensure that scaling of gras+arab to total land in a size class
#                 functions correctly in the java code  
#
  
  possZNames <- c("gras","milkYield","nSows","aks","arab","fattners","emissionRight")
# possZNames <- c("nCows","milkYield","nSows", "nFattners","aks","gras","arab")
 
# possZNames <- c("milkYield","nSows", "nFattners","aks","grasSqr","arabSqr");

 zNames <- vector();
 for ( possZName in possZNames){   
  if ( possZName %in% colnames(meta.res) ){
       if ( var(meta.res[possZName]) != 0 )
           zNames <- append(zNames,possZName);
   }     
 }

# --- declare columns for net put quantities (must match with order and size of price columns)

  quantNames <- c();
  
  possQuantNames <- c("milk","cropQ","offFarmQ","concCattle", "cropCostQ","rentRev","invQ", "feedPig", "pigletsSold","pigMeat");
  
  for ( possQuantName in possQuantNames){
    if ( possQuantName %in% colnames(meta.res))
      if ( var(meta.res[possQuantName]) != 0 )
        quantNames <- append(quantNames,possQuantName);
  }

# --- declare columns for net put prices

  priceNames <- c();
  possPriceNames <- c("milkPrice","cropP","offFarmP","concCattleP","cropCostP","rent","InvPrice", "feedPigP","pigletPrice", "porkPrice");
  
  meta.res$profitTest <- meta.res$sfprem;
  
  for (i in seq_along(possPriceNames)){
    possPriceName = possPriceNames[i];
    possQuantName = possQuantNames[i];
    
    if ( possQuantName %in% quantNames)
    if ( possPriceName %in% colnames(meta.res) ){
      priceNames <- append(priceNames,possPriceName);
      meta.res$profitTest <- meta.res$profitTest + 
        meta.res[[possPriceName]]*meta.res[[possQuantName]];
    }  
  }

#
# --- Estimation
# --- Heckman 2-Stage Estimation
#
#
# --- estimate probability of farm to (almost) not produce any milk or crops
#
  xs<-list();

  for (name in priceNames) {
      xs <- append(xs,meta.res[name])    
  }

  for (name in zNames) {
      xs <- append(xs,meta.res[name])    
  }

  xs <- as.data.frame(xs)
  xs <- data.matrix(xs)


  meta.res$test[meta.res$aks == 0] <- NA
  
# Different definitions of ys depending on whether arable or dairy farmers
  
  if (!is.na (sum(meta.res$test))) {
    ys <- meta.res$test > 2
  } else {
    ys <- meta.res$cropQ > 1
  }

#
# --- 1st stage: estimate probit model
#
  myProbit <- glm(ys ~ xs, family = binomial(link = "probit")) 

#
# --- prediction of probit model
#
  fittedProb <- predict(myProbit,as.data.frame(xs),type="link")
  
#
# --- calculate inverse Mills Ratio
#
  meta.res$IMR <- dnorm( fittedProb ) / pnorm( fittedProb )  
  
#
# --- add IMR to Z-factors, and remove nCowsSqr as one var. should be dropped
#
#  zNames <- append(zNames,"IMR")
#  zNames <- zNames[zNames!="nCowsSqr"];

  meta.res$w = 1;
  if (!is.na (sum(meta.res$test))) {
    meta.res1 <- meta.res[meta.res$test > 2,]
  } else {
    meta.res1 <- meta.res[meta.res$cropQ > 1,]
  }

  
  
#  meta.res1$test[meta.res1$nCows == 0] <- NA
  indic <- meta.res1$w == 1;

#
# --- 2nd stage estimation
# 
   scales <- rep(1,length(quantNames));

   weights1 <- snqProfitWeights( priceNames, quantNames, data=meta.res1,method="DW92",base=indic);

#   weights1 <-  rep(0,length(quantNames));
#   weights1[1] = 1;

   print(weights1);

#  meta.res$milk[meta.res$milk < 1] = NA

  form <- 1;
  
  if ( length(zNames) ==0 ) {
     # estimation without fixed factors
    estResult <- snqProfitEst( priceNames,quantNames,
                                form=form[1],data=meta.res1,scalingFactors=scales,weights=weights1,
                                tol=1.E-8)
  } else {  
    estResult <- snqProfitEst( priceNames,quantNames,zNames,
                                form=form[1],scalingFactors=scales,data=meta.res1, weights=weights1,
                                tol=1.E-8)
  }  

  estResult;   
  
#
# --- impose convexity on SNQ profit function
# 
  estResultConvex <- snqProfitImposeConvexity( estResult, rankReduction = 0,
                               start = 10, optimMethod = "BFGS", control = list( maxit=5000 ),
                               stErMethod = "none", nRep = 1000, verbose = 0 );

  estResultConvex;
 
#
# --- show results
# 
  
#library(Kmisc)

means <- dapply(meta.res1, mean, na.rm=TRUE);

estResultConvex$data <- means;

marginals <-snqProfitShadowPrices( priceNames=priceNames, data=meta.res1, fixNames=zNames, weights = weights1,
                       scalingFactors = scales, estResultConvex,form=form[1] );

profits <- snqProfitCalc( priceNames=priceNames, fixNames=zNames, data=meta.res1, weights = weights1, scalingFactors = scales,
                          coef=estResultConvex$coef,form=form[1] );



meta.res$porkPrice <- meta.res$porkPrice * 1.01;

profits1 <- snqProfitCalc( priceNames=priceNames, fixNames=zNames, data=meta.res1, weights = weights1, scalingFactors = scales,
                           coef=estResultConvex$coef,form=form[1] );

profits$elas <- (profits1$X1-profits$X1)/ profits$X1 * 100;
summary(profits)



#data <- as.matrix(meta.res)
  
  
#
# --- normalize fixed factors with respect to aks 
#     if the following command is conducted
  

  normName <-('arab');
#
# --- export results to GDX, first set with fixed factors and netputs
#
  z    <- list(name='fixedFactors',uels=list(zNames),ts='Fixed factors');
  norm <- list(name='normFactor',uels=list(normName),ts='Norm factor');
  q <- list(name='quantNames',uels=list(quantNames),ts='Netputs, quantity names');
  p <- list(name='priceNames',uels=list(priceNames),ts='Netputs, price names');
  
# --- next, the estimated coefficients

  alpha <- list(name='alpha',val=as.array(estResultConvex$coef$alpha),uels=list(quantNames),
             dim=1,form='full',type='parameter',
             ts='constant terms');

  beta <- list(name='beta',val=as.array(estResultConvex$coef$beta),uels=list(quantNames,quantNames),
              dim=2,form='full',type='parameter',
              ts='Matrix of cross-price effects');

  delta <- list(name='delta',val=as.array(estResultConvex$coef$delta),uels=list(quantNames,zNames),
             dim=2,form='full',type='parameter',
             ts='Matrix of price-fixed effects');

  if ( form[1] == 1){
    
     gamma <- list(name='gamma',val=as.array(estResultConvex$coef$gamma),uels=list(quantNames,zNames,zNames),
              dim=3,form='full',type='parameter',
              ts='Matrix of price-fixed-fixed effects');
  }   

 if ( form[1] == 0){
    gamma <- list(name='gamma',val=as.array(estResultConvex$coef$gamma),uels=list(zNames,zNames),
                dim=2,form='full',type='parameter',
                ts='Matrix of price-fixed-fixed effects');
 }  

  indexWeights <- list(name='indexWeights',val=as.array(weights1),uels=list(quantNames),
                      dim=1,form='full',type='parameter',
                      ts='Vector of weights for price index');

  summary(meta.res);

# if ( !is.null(meta.res$nCows) ){
#   meta.res$aks  <- (meta.res$aks  / meta.res$nCows);
#   meta.res$arab <- (meta.res$arab / meta.res$nCows);
#   meta.res$gras <- (meta.res$gras / meta.res$nCows);
#}
#
# if ( !is.null(meta.res$arabLand) ){
#    meta.res$aks  <- (meta.res$aks  / meta.res$arab);
#  }

  #outputFile <- paste('D://Seidel//FarmdynExperiments//PigExperiments//PigSNQProfitFct//snqProfit_',type,".gdx",sep = "");
  outputFile <- paste('c://scrdir//snqProfit_',type,".gdx",sep = "");
  
  meta.res1$norm = meta.res1$arab;
  if ( "gras" %in% colnames(meta.res1) )
    meta.res1$norm = meta.res1$arab + meta.res1$gras;
  
  if (!is.null(mean(meta.res1$norm)) ){  
    
    meta.res1$aks[meta.res1$aks != meta.res1$norm]        = meta.res1$aks/meta.res1$norm
    meta.res1$gras[meta.res1$gras != meta.res1$norm]      = meta.res1$gras/meta.res1$norm
    meta.res1$arab[meta.res1$arab != meta.res1$norm]      = meta.res1$arab/meta.res1$norm
    meta.res1$nCows[meta.res1$nCows != meta.res1$norm]    = meta.res1$nCows/meta.res1$norm
    meta.res1$nCowsSqr[meta.res1$nCowsSqr != meta.res1$norm*meta.res1$norm] = meta.res1$nCowsSqr/meta.res1$norm
  }
  
  
  library(pastecs);

  sumRes <- stat.desc(meta.res1);

  dimNames <- list(rownames(sumRes),colnames(sumRes));

  sumRes.array <- array(unlist(sumRes),dim=c(length(rownames(sumRes)),length(colnames(sumRes))));

  sumres <- list(name='sumres',val=sumRes.array,uels=dimNames,
              dim=2,form='full',type='parameter',
              ts='Summary stats');
  
  
  meta.res1.array <- array(unlist(meta.res1),dim=c(length(rownames(meta.res1)),length(colnames(meta.res1))));
  dimNames <- list(rownames(meta.res1),colnames(meta.res1));
  
  meta.res1.out <- list(name='metares',val=meta.res1.array,uels=dimNames,
                 dim=2,form='full',type='parameter',
                 ts='Data array');
  
  


  
  
  wgdx.lst(outputFile,list(z,norm,p,q,alpha,beta,delta,gamma,sumres,indexWeights,meta.res1.out));
  

  
  
  library(lattice)

  nRow = ceiling(sqrt(length(quantNames)));
  nCol = ceiling(length(quantNames)/nRow);

 par <- par(mfrow=c(nRow,nCol))
for (i in seq_along(quantNames)){
    q = quantNames[i];
 
   
   cmd = paste("plot(density(meta.res$",q,", na.rm = TRUE),",
               "main='",q,"')",sep="")
   
      eval(parse(text=cmd));
 }


par <- par(mfrow=c(nRow,nCol))

for (i in seq_along(quantNames)){
  q = quantNames[i];
  r2 <- format(estResultConvex$r2[i],digits=2);
  
  cmd = paste("plot(meta.res1$",q,",estResultConvex$fitted$",q,
              ", main='",q,"',",
              "xlab = 'observed, (n=",nrow(meta.res1),", r2=",r2,")',",
              "ylab = 'fitted', pch=16)",sep="")
  eval(parse(text=cmd));
}
#              "xlab = 'observed, n=,",nrow(meta.res1),"',"
 
  lmp <- lm(meta.res$profit ~ meta.res$profitTest + meta.res$sfprem)

