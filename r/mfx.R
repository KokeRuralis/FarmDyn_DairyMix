mfx<-function(x){
  
  
  
  bb<-data.frame(x$estimate)
  bbh<-as.character(rownames(bb))
  
  print(str(data))
  
  colnames(x$data) <- bbh
  
  bb2<-data.frame(mean(x$data,na.rm=T))
  
  
  print(bbh)
  print("bb2")
  print(bb2)
  
  bbmeans<-bb2[bbh[2:nrow(bb)],]
  print("bbmeans")
  print(bbmeans)
  
  
  jkj <-bb[2:nrow(bb),]*bbmeans
  #
  M3<-sum(jkj) + bb[1,]
  
  print("M3")
  print(M3)
  
  #
  if (ll<-x$family$link=="probit"){
    print("before probutmfx")
    probitmfx <- data.frame(mfx=dnorm(M3)*bb[2:nrow(bb),],row.names=bbh[2:nrow(bb)])
    print(probitmfx)
  }
  else{probitmfx <- data.frame(mfx=dlogis(M3)*bb[2:nrow(bb),],row.names=bbh[2:nrow(bb)])}
  #
  bbse<-bb/summary(x)$estimate[,2]
  
  print("bbse")
  print(bbse)
  
  mfxse<-probitmfx/bbse[2:nrow(bb),]
  #
  probitmfxfull <- data.frame(mfx=probitmfx,SE=mfxse,bbmeans,summary(x)$estimate[2:nrow(bb),3],summary(x)$estimate[2:nrow(bb),4],row.names=bbh[2:nrow(bb)])
  colnames(probitmfxfull) <- c("mfx","SE","Mean Value","z","Pr(>|z|)")
  
  print("probitmxfull")
  print(probitmfxfull)
  
  #
  logl <- 0.5*(-x$aic + 2*nrow(bb))
  #McFadden's R2
  depen <- x$data[,1]
  depenglm <- glm(depen ~ 1, family=binomial(link=x$family$link),data=x$data)
  logldepen <- 0.5*(-depenglm$aic + 2)
  psr2<- 1 - (logl/logldepen)
  #
  obs<-nrow(x$data)
  #SBC/BIC
  sbc<- -2*logl + log(obs)*nrow(bb)
  #HQIC
  HIC<- -2*logl + 2*log(log(obs))*nrow(bb)
  #Logit?
  if (qq<-x$family$link=="logit"){
  }
  else{}
  #CDF of Mean Model
  if (ll == TRUE){
    BigProb<-pnorm(M3)
  }
  else {BigProb<-plogis(M3)}
  #LR Test
  LRTest<- -2*(logl - logldepen)
  dfLR<-nrow(bb) - 1
  LRp<-dchisq(LRTest,df=dfLR)
  LRdata <- data.frame(LRTest, dfLR,LRp)
  colnames(LRdata) <- c("Test Statistic","DF","P-Value")
  rownames(LRdata) <- "LR Test"
  #
  tests<-rbind(BigProb,logl,psr2,x$aic,HIC,sbc)
  tests<-data.frame(tests)
  colnames(tests)<-""
  rownames(tests)<-c("CDF(Evaluated at the Mean):","Log-Likelihood:","McFadden's R2:","Akaike Information Criterion:","Hannan-Quinn Criterion:","Schwarz's Bayesian Criterion:")
  #
  cat("MFX Function for Logit and Probit", "\n")
  cat("", "\n")
  if (qq<-x$family$link=="logit"){ cat("This is a Logit Model","\n")
  }
  else if (qq<-x$family$link=="probit"){ cat("This is a Probit Model","\n")
  }
  else {cat("","\n")}
  cat("", "\n")
  cat("Reporting Marginal Effects, Evaluated at the Mean", "\n")
  cat("", "\n")
  printCoefmat(probitmfxfull, P.value=TRUE, has.Pvalue=TRUE)
  cat("", "\n")
  cat("Observations:", obs, "\n")
  cat("", "\n")
  printCoefmat(tests, P.value=F, has.Pvalue=F)
  cat("", "\n")
  cat("Likelihood-Ratio Test:", "\n")
  printCoefmat(LRdata, P.value=T, has.Pvalue=T)
  cat("", "\n")
}
