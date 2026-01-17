********************************************************************************
$ontext

   FarmDyn project

   GAMS file : EMPTY.GMS

   @purpose  : Data and sets for GreenRelease technology
   @author   :
   @date     : 28.02.19
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy :

$offtext
********************************************************************************
* --- General:
*
*     Additional technology is included into set till, onmulti statement allows adding the element to already defined set.
*     Adding cropping technology requires to re-define crop operations and varialbe costs of crops for which technology is available.
*     This is included later in the code in p_machNeed and p_fieldWorkHourNeed, taken for new technology automatically into account.
*     Validation parameter allows to compare technology against normal (=plough) technology.
*
* ---- Technology specific:
*
*     The GreenRelease technology increases the effectiveness of plant protection products and lowers the needed
*     amount of active ingredients and potentially the needed numbers of application.
*

* --- All sets and parameters related to GreenRelease are defined in env_acc_module_GreenRelease.gms

$onmulti

  set till / greenR / ;
  set sys_till(sys,till)  / conv.(plough,minTill,noTill,greenR), org.org /;
*     c_p_t_i("potatoes",plot,"plough","normal") = No;
*    c_p_t_i(crops,plot,"greenR","normal") = YES;

$offmulti


* ---- (1) Include technology and relevant crop in c_p_t_i and c_t_i sets.



  c_p_t_i(potatoes,plot,"GreenR","normal") $ ( p_plotSize(plot)  $ curcrops(potatoes) )         = YES ;
  c_p_t_i(grain_Wheat,plot,"GreenR","normal") $ ( p_plotSize(plot)  $ curcrops(grain_Wheat) )   = YES ;
  c_p_t_i(grain_Barley,plot,"GreenR","normal") $ ( p_plotSize(plot)  $ curcrops(grain_Barley) ) = YES ;
  c_p_t_i(Sugarbeet,plot,"GreenR","normal") $ ( p_plotSize(plot)  $ curcrops(Sugarbeet) )       = YES ;

  c_t_i(Potatoes,"GreenR","normal")      = YES ;
  c_t_i(grain_Wheat,"GreenR","normal")   = YES ;
  c_t_i(grain_Barley,"GreenR","normal")  = YES ;
  c_t_i(sugarbeet,"GreenR","normal")     = YES ;

* ---- Add the different tillage / intensity combination for potatoes to the tech-eval reporting paramaeter

  techEval_c_t_i(potatoes,till,intens) $ sum(plot,c_p_t_i(potatoes,plot,till,intens))         = YES ;
  techEval_c_t_i(grain_Wheat,till,intens) $ sum(plot,c_p_t_i(grain_Wheat,plot,till,intens))   = YES ;
  techEval_c_t_i(grain_Barley,till,intens) $ sum(plot,c_p_t_i(grain_Barley,plot,till,intens)) = YES ;
  techEval_c_t_i(Sugarbeet,till,intens) $ sum(plot,c_p_t_i(Sugarbeet,plot,till,intens))       = YES ;

$onmulti



* --- Number of passages WITHOUT GreenRelease, all pesticide passages relfected in "Herb" operation

* --- Set already defined number of passages to zero

 p_crop_op_per_till(crops,"Herb",labPeriod,"plough",intens) $ sum(plot,c_p_t_i(crops,plot,"plough",intens)) =  0 ;

* --- Guesswork based on KTBL, may need better sources if work load distribution becomes important

* --- Sugar beet: 6 passages

 p_crop_op_per_till(sugarbeet,"Herb","mar2","plough",intens) $ sum(plot,c_p_t_i(sugarbeet,plot,"plough",intens)) =  1 ;
 p_crop_op_per_till(sugarbeet,"Herb","apr1","plough",intens) $ sum(plot,c_p_t_i(sugarbeet,plot,"plough",intens)) =  1 ;
 p_crop_op_per_till(sugarbeet,"Herb","apr2","plough",intens) $ sum(plot,c_p_t_i(sugarbeet,plot,"plough",intens)) =  1 ;
 p_crop_op_per_till(sugarbeet,"Herb","may2","plough",intens) $ sum(plot,c_p_t_i(sugarbeet,plot,"plough",intens)) =  1 ;
 p_crop_op_per_till(sugarbeet,"Herb","jun2","plough",intens) $ sum(plot,c_p_t_i(sugarbeet,plot,"plough",intens)) =  1 ;
 p_crop_op_per_till(sugarbeet,"Herb","aug1","plough",intens) $ sum(plot,c_p_t_i(sugarbeet,plot,"plough",intens)) =  1 ;

* --- Potatoes: 13 passages

  p_crop_op_per_till(potatoes,"Herb","May1","plough",intens) $ sum(plot,c_p_t_i(potatoes,plot,"plough",intens)) =  1 ;
  p_crop_op_per_till(potatoes,"Herb","jun2","plough",intens) $ sum(plot,c_p_t_i(potatoes,plot,"plough",intens)) =  3 ;
  p_crop_op_per_till(potatoes,"Herb","jul1","plough",intens) $ sum(plot,c_p_t_i(potatoes,plot,"plough",intens)) =  4 ;
  p_crop_op_per_till(potatoes,"Herb","jul2","plough",intens) $ sum(plot,c_p_t_i(potatoes,plot,"plough",intens)) =  2 ;
  p_crop_op_per_till(potatoes,"Herb","aug1","plough",intens) $ sum(plot,c_p_t_i(potatoes,plot,"plough",intens)) =  2 ;
  p_crop_op_per_till(potatoes,"Herb","aug2","plough",intens) $ sum(plot,c_p_t_i(potatoes,plot,"plough",intens)) =  1 ;

* --- Winter wheat: 5 passages

  p_crop_op_per_till(grain_Wheat,"Herb","oct1","plough",intens) $ sum(plot,c_p_t_i(grain_Wheat,plot,"plough",intens)) =  1 ;
  p_crop_op_per_till(grain_Wheat,"Herb","apr1","plough",intens) $ sum(plot,c_p_t_i(grain_Wheat,plot,"plough",intens)) =  1 ;
  p_crop_op_per_till(grain_Wheat,"Herb","apr2","plough",intens) $ sum(plot,c_p_t_i(grain_Wheat,plot,"plough",intens)) =  1 ;
  p_crop_op_per_till(grain_Wheat,"Herb","may1","plough",intens) $ sum(plot,c_p_t_i(grain_Wheat,plot,"plough",intens)) =  1 ;
  p_crop_op_per_till(grain_Wheat,"Herb","jun1","plough",intens) $ sum(plot,c_p_t_i(grain_Wheat,plot,"plough",intens)) =  1 ;

* --- Winter barley: 5 passages

   p_crop_op_per_till(grain_Barley,"Herb","oct1","plough",intens) $ sum(plot,c_p_t_i(grain_Barley,plot,"plough",intens)) =  1 ;
   p_crop_op_per_till(grain_Barley,"Herb","oct2","plough",intens) $ sum(plot,c_p_t_i(grain_Barley,plot,"plough",intens)) =  1 ;
   p_crop_op_per_till(grain_Barley,"Herb","apr1","plough",intens) $ sum(plot,c_p_t_i(grain_Barley,plot,"plough",intens)) =  1 ;
   p_crop_op_per_till(grain_Barley,"Herb","apr2","plough",intens) $ sum(plot,c_p_t_i(grain_Barley,plot,"plough",intens)) =  1 ;
   p_crop_op_per_till(grain_Barley,"Herb","may1","plough",intens) $ sum(plot,c_p_t_i(grain_Barley,plot,"plough",intens)) =  1 ;


* --- Calculate costs for pesticide application WITHOUT GreenRelease based on the spraying sequences

* --- Set already defined costs for pesticides to zero

   p_costQuant(crops,"plough",intens,"Fung")        =   0 ;
   p_costQuant(crops,"plough",intens,"Herb")        =   0 ;
   p_costQuant(crops,"plough",intens,"Insect")      =   0 ;
   p_costQuant(crops,"plough",intens,"growthContr") =   0 ;

* --- Define costs for pesticide products

   p_costQuant(crops,"plough",intens,"Fung")  = sum ( (fungProd,passage) ,  p_pestSequ(crops,fungProd,passage)  *   p_pestPrice(fungProd) ) ;

   p_costQuant(crops,"plough",intens,"Herb")  = sum ( (herProd,passage) ,  p_pestSequ(crops,herProd,passage)  *   p_pestPrice(herProd) ) ;

   p_costQuant(crops,"plough",intens,"Insect") = sum ( (InseProd,passage) ,  p_pestSequ(crops,InseProd,passage)  *   p_pestPrice(InseProd) ) ;

   p_costQuant(crops,"plough",intens,"growthContr") = sum ( (GrowConProd,passage) ,  p_pestSequ(crops,GrowConProd,passage)  *   p_pestPrice(GrowConProd) ) ;

*   [BEFORE]
*      p_costQuant(crops,"plough",intens,"growthContr") $ sum( (GrowConProd,passage),p_pestSequ(crops,GrowConProd,passage))
*           = sum ( (GrowConProd,passage) ,  p_pestSequ(crops,GrowConProd,passage)  *   p_pestPrice(GrowConProd) ) ;


* --- (3) Define spraying sequences WITH GreenRelease technology

$offmulti

* --- Count number of GreenRelease use per crop

   Parameter p_countGR(crops,*);

   p_countGR(crops,"F")   = [sum ( fuConGR , p_reducGreenR(crops,fuConGR)) +  sum ( fuSysGR , p_reducGreenR(crops,fuSysGR)) ]
                                      /  ( 1 - %GreenReleaseEff% )    ;
   p_countGR(crops,"H")   =  sum ( herGR  , p_reducGreenR(crops,herGR) )       /  ( 1 - %GreenReleaseEff% ) ;
   p_countGR(crops,"I")   =  sum ( InseGR , p_reducGreenR(crops,InseGR) )      /  ( 1 - %GreenReleaseEff% ) ;
   p_countGR(crops,"G")   = 0 ;

* --- After (!) the counting, the reduction has set to 1 for all products which are not used with technology.

   p_reducGreenR(curcrops,pestProd) $ (not p_reducGreenR(curcrops,pestProd) and
        sum(passage, p_pestSequ(curcrops,pestprod,passage))  ) = 1 ;

* --- All operations and costs except pesticide application are the same for with/without GreenRelease.

*    Currently, we assume no reduction of number of passages. For now, we do not need to define any changes for p_crop_op_per_till

  p_crop_op_per_till(crops,operation,labPeriod,"GreenR",intens) $ sum(plot,c_p_t_i(crops,plot,"GreenR",intens))
          =  p_crop_op_per_till(crops,operation,labPeriod,"plough",intens) ;

   p_machNeed(syntFertilizer,"GreenR","normal",machType,machLifeUnit) =  p_machNeed(syntFertilizer,"plough","normal",machType,machLifeUnit) ;

   p_costQuant(crops,"GreenR",intens,inputs) $ ( ( not sameas (inputs,"Fung")) $ (not sameas (inputs,"Herb"))  $ (not sameas (inputs,"Insect"))
        $ (not sameas (inputs,"growthContr"))  $ ( sum(plot, c_p_t_i(crops,plot,"GreenR","normal"))  ) )
                 = p_costQuant(crops,"plough",intens,inputs) ;

* --- p_costQuant has to be defined WITH GreenRelease technology. If a product group, e.g. herbicides, is not applied in combination
*     with the technology, p_costQuant returns same value as above.

   p_costQuant(crops,"GreenR",intens,"Fung")    $  ( sum(plot, c_p_t_i(crops,plot,"GreenR","normal")) ) =
               sum ( (fungProd,passage) ,  p_pestSequ(crops,fungProd,passage)  *   p_pestPrice(fungProd) *  p_reducGreenR(crops,fungProd) )
                      +  p_countGR(crops,"F")    *     p_GreenReleasePrice + 0.01 ;

   p_costQuant(crops,"GreenR",intens,"Herb")    $  ( sum(plot, c_p_t_i(crops,plot,"GreenR","normal")) ) =
                sum ( (herProd,passage) ,  p_pestSequ(crops,herProd,passage)  *   p_pestPrice(herProd) *  p_reducGreenR(crops,herProd) )
                             +  p_countGR(crops,"H")    *     p_GreenReleasePrice + 0.01 ;

   p_costQuant(crops,"GreenR",intens,"Insect")    $  ( sum(plot, c_p_t_i(crops,plot,"GreenR","normal")) ) =
                sum ( (InseProd,passage) ,  p_pestSequ(crops,InseProd,passage)  *   p_pestPrice(InseProd) *  p_reducGreenR(crops,InseProd) )
                             +  p_countGR(crops,"I")    *     p_GreenReleasePrice + 0.01 ;

  p_costQuant(crops,"GreenR",intens,"growthContr")    $  ( sum(plot, c_p_t_i(crops,plot,"GreenR","normal")) ) =
                sum ( (GrowConProd,passage) ,  p_pestSequ(crops,GrowConProd,passage)  *   p_pestPrice(GrowConProd) *  p_reducGreenR(crops,GrowConProd) )
                              +  p_countGR(crops,"G")    *     p_GreenReleasePrice  + 0.01 ;

* --- For validation: In tech.gms, the validation parameter is created and provided in
*     the listing file.
