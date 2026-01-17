mfx<-function(x){
  
  
  
  
  
  bb<-data.frame(x$estimate)
  bbh<-as.character(rownames(bb))
  
  colnames(x$data) <- bbh
  
  bb2<-data.frame(mean(x$data,na.rm=T))
  
  
  bbmeans<-bb2[bbh[2:nrow(bb)],]
  
  
  jkj <-bb[2:nrow(bb),]*bbmeans
  #
  M3<-sum(jkj) + bb[1,]
  
  #
  if (ll<-x$family$link=="probit"){

    probitmfx <- data.frame(mfx=dnorm(M3)*bb[2:nrow(bb),],row.names=bbh[2:nrow(bb)])

  }
  else{probitmfx <- data.frame(mfx=dlogis(M3)*bb[2:nrow(bb),],row.names=bbh[2:nrow(bb)])}
  #
  bbse<-bb/summary(x)$estimate[,2]
  
  mfxse<-probitmfx/bbse[2:nrow(bb),]
  #
  probitmfxfull <- data.frame(mfx=probitmfx,SE=mfxse,bbmeans,summary(x)$estimate[2:nrow(bb),3],summary(x)$estimate[2:nrow(bb),4],row.names=bbh[2:nrow(bb)])
  colnames(probitmfxfull) <- c("mfx","SE","Mean Value","z","Pr(>|z|)")
  
  print("probitmxfull")
  print(probitmfxfull)
  
 
}
