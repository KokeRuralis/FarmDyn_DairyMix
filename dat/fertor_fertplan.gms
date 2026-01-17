********************************************************************************
$ontext

   FarmDyn project

   GAMS file : FERTORD_nutNeed.GMS

   @purpose  : Defines nutrient need according to FO 17 and 20
   @author   : T. Kuhn, W. Britz
   @date     : 16.12.20
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy :

$offtext
********************************************************************************

* --- The following parameter defines a yield dependend nutrient need for different crops
*     in line with the FO 17 and 20.
*     The parameter is needed for
*     1) The calculation of the fertilizer quota (Düngebedarfsermittlung) as an indicators
*        under the FO 17 and 20
*     2) For the ferilization calculation in FarmDyn refelected in NutBalCrop_ in templ.gms
*        when Fertilization according to FertilizationOrdinance is selected in GUI/Crops


   parameter
      p_Yieldlevel(crops) "Yield level according to DUEV in t/ha"
      p_addN(crops)       "Increased N requirement with rising yields"
      p_redN(crops)       "Reduced N requirements with lower yields"
      p_NNeed(crops)      "Per hectare N requirements of crops at given yield level"
   ;

   $$GDXIN "%datDir%/%cropsFile%.gdx"
      $$LOAD p_Yieldlevel p_addN p_redN  p_NNeed
   $$GDXIN


    p_NneedFerPlan(curCrops,soil,till,intens,"N",t)
       $ ( sum(soil_plot(soil,plot), c_p_t_i(curCrops,plot,till,intens))
             $ (sum(prods, p_OCoeffC(curCrops,soil,till,intens,prods,t)) gt p_YieldLevel(curCrops))
             $ (not sum(vegetables, (sameas(curCrops,vegetables)))))
             = p_NNeed(curCrops) + (sum(prods, p_OCoeffC(curCrops,soil,till,intens,prods,t)) - p_YieldLevel(curCrops)) * p_addN(curCrops);

    p_NneedFerPlan(curCrops,soil,till,intens,"N",t)
        $ ( sum(soil_plot(soil,plot), c_p_t_i(curCrops,plot,till,intens))
             $ (sum(prods, p_OCoeffC(curCrops,soil,till,intens,prods,t)) le p_YieldLevel(curCrops))
             $ (not sum(vegetables, (sameas(curCrops,vegetables)))))
        =   p_NNeed(curCrops) + (sum(prods,p_OCoeffC(curCrops,soil,till,intens,prods,t)) -  p_YieldLevel(curCrops)) *  p_redN(curCrops);

* --- for vegetables yield difference is defined as percentage
   p_NneedFerPlan(vegetables,soil,till,intens,"N",t)
      $ (sum(soil_plot(soil,plot), c_p_t_i(vegetables,plot,till,intens))
            $ (sum(prods, p_OCoeffC(vegetables,soil,till,intens,prods,t)) gt p_YieldLevel(vegetables)))
       =  p_NNeed(vegetables) + (((sum(prods,p_OCoeffC(vegetables,soil,till,intens,prods,t))  /  p_YieldLevel(vegetables) ) -1) *  p_redN(vegetables)) ;

   p_NneedFerPlan(vegetables,soil,till,intens,"N",t)
      $ (sum(soil_plot(soil,plot), c_p_t_i(vegetables,plot,till,intens))
          $ (sum(prods, p_OCoeffC(vegetables,soil,till,intens,prods,t)) le p_YieldLevel(vegetables)))
    =  p_NNeed(vegetables) - (( 1- ( sum(prods, p_OCoeffC(vegetables,soil,till,intens,prods,t)) /  p_YieldLevel(vegetables) )) *  p_redN(vegetables))   ;

* --- N need for grass and pasture derived from FO 17 Tabelle 9;


  parameter p_orgMultTilll(*,till);
  p_orgMultTilll(gras,till)  $ (not sameas(till,"org")) = 1;
  p_orgMultTilll(past,till)  $ (not sameas(till,"org")) = 1;
  p_orgMultTilll(gras,"org") = p_organicYieldMult(gras);
  p_orgMultTilll(past,"org") = p_organicYieldMult(past);


$iftheni.grasAttr defined p_grasAttr

  p_NneedFerPlan(gras,soil,till,intens,"N",t)
      $ ( sum(soil_plot(soil,plot), c_p_t_i(gras,plot,till,intens))
           $ ( sum(m $ sum(grasOutputs, p_grasAttr(gras,grasOutputs,m)),1) eq 6))
     = 350 + (  sum((grasOutputs,m),p_grasAttr(gras,grasOutputs,m)*p_orgMultTilll(gras,till))-12) * 29;

  p_NneedFerPlan(gras,soil,till,intens,"N",t)
      $ ( sum(soil_plot(soil,plot), c_p_t_i(gras,plot,till,intens))
           $ ( sum(m $ sum(grasOutputs, p_grasAttr(gras,grasOutputs,m)),1) eq 5))
     = 310 + (  sum((grasOutputs,m),p_grasAttr(gras,grasOutputs,m)*p_orgMultTilll(gras,till))-11) * 28;

  p_NneedFerPlan(gras,soil,till,intens,"N",t)
      $ ( sum(soil_plot(soil,plot), c_p_t_i(gras,plot,till,intens))
           $ ( sum(m $ sum(grasOutputs, p_grasAttr(gras,grasOutputs,m)),1) eq 4))
    = 245 + (  sum((grasOutputs,m),p_grasAttr(gras,grasOutputs,m)*p_orgMultTilll(gras,till))-9) * 27;

  p_NneedFerPlan(gras,soil,till,intens,"N",t)
      $ ( sum(soil_plot(soil,plot), c_p_t_i(gras,plot,till,intens))
           $ ( sum(m $ sum(grasOutputs, p_grasAttr(gras,grasOutputs,m)),1) eq 3))
    = 190 + (  sum((grasOutputs,m),p_grasAttr(gras,grasOutputs,m)*p_orgMultTilll(gras,till))-8) * 24;

  p_NneedFerPlan(gras,soil,till,intens,"N",t)
      $ ( sum(soil_plot(soil,plot), c_p_t_i(gras,plot,till,intens))
           $ ( sum(m $ sum(grasOutputs, p_grasAttr(gras,grasOutputs,m)),1) eq 2))
   = 100 + (  sum((grasOutputs,m),p_grasAttr(gras,grasOutputs,m)*p_orgMultTilll(gras,till))-5.5) * 18;

  p_NneedFerPlan(gras,soil,till,intens,"N",t)
      $ ( sum(soil_plot(soil,plot), c_p_t_i(gras,plot,till,intens))
           $ ( sum(m $ sum(grasOutputs, p_grasAttr(gras,grasOutputs,m)),1) eq 1))
   = 55 + (  sum((grasOutputs,m),p_grasAttr(gras,grasOutputs,m)*p_orgMultTilll(gras,till))-4) * 14;

* --- N need for pastures
*     (this must already consider the excretio on pastures!)
*
  p_NneedFerPlan(past,soil,till,intens,"N",t)
      $ (sum(soil_plot(soil,plot), c_p_t_i(past,plot,till,intens))
          $(sum((grasOutputs,m),p_grasAttr(past,grasOutputs,m)*p_orgMultTilll(past,till))<=6.5))
      = 65 + (  sum((grasOutputs,m),p_grasAttr(past,grasOutputs,m)*p_orgMultTilll(past,till))-6.5) * 10;

* --- corrected to >6.5 as pasture (yields between 6-5 and 9) did not have any nutneed
  p_NneedFerPlan(past,soil,till,intens,"N",t)
      $ (sum(soil_plot(soil,plot), c_p_t_i(past,plot,till,intens))
*      $(sum((grasOutputs,m),p_grasAttr(past,grasOutputs,m)*p_orgMultTilll(past,till))>9))
          $(sum((grasOutputs,m),p_grasAttr(past,grasOutputs,m)*p_orgMultTilll(past,till))>6.5))
    = 130 + (  sum((grasOutputs,m),p_grasAttr(past,grasOutputs,m)*p_orgMultTilll(past,till))-13.0) * 15;


$endif.grasAttr

* --- If no N is for crop defined, use removal

    p_NneedFerPlan(crops,soil,till,intens,"N",t)  $ (p_NneedFerPlan(crops,soil,till,intens,"N",t) eq 0 ) =
      sum( prods $ p_OCoeffC(crops,soil,till,intens,prods,t), p_OCoeffC(crops,soil,till,intens,prods,t)/p_storageLoss(prods)
          * (  p_nutContent(crops,prods,"conv","N") $ (not sameas(till,"org"))
               + p_nutContent(crops,prods,"org","N")  $      sameas(till,"org") )
                  *10);

* --- For P2O5, the nutrient need according to the FO equals the removal. Therefore, p_nutNeed can be used

  p_NneedFerPlan(crops,soil,till,intens,"P",t)  $ (p_NneedFerPlan(crops,soil,till,intens,"N",t)) =
    sum( prods $ p_OCoeffC(crops,soil,till,intens,prods,t), p_OCoeffC(crops,soil,till,intens,prods,t)/p_storageLoss(prods)
        * (  p_nutContent(crops,prods,"conv","P") $ (not sameas(till,"org"))
             + p_nutContent(crops,prods,"org","P")  $      sameas(till,"org") )
                *10);

* --- Nmin delivered from soil according to DueV, based on LWK NRW [02/2021]
*     https://www.landwirtschaftskammer.de/landwirtschaft/ackerbau/pdf/tabelle-nmin-winterungen.pdf
*     https://www.landwirtschaftskammer.de/landwirtschaft/ackerbau/pdf/tabelle-nmin-sommerungen.pdf
    p_NutFromSoil(crops,soil,till,"N",t) $ sum(prods, p_OCoeffC(crops,soil,till,"normal",prods,t))         = p_Nmin(crops);

* --- Nmin not defined for catchcrops and permanenet grassland. Therefore, the following statement is "deleted"
*   p_NutFromSoil(crops,soil,till,"N",t) $ ( sum(prods, p_OCoeffC(crops,soil,till,"normal",prods,t)) and (p_NutFromSoil(crops,soil,till,"N",t) eq 0) )= 50;

  p_NutFromSoil(crops,soil,till,"P",t) $ sum(prods, p_OCoeffC(crops,soil,till,"normal",prods,t))         = 0;


* ---- Accounting for manure nutrients if Fertilization Ordinance is switched off

$iftheni.FO %DueV% == false

    $$iftheni.pig %pigHerd% == true
     p_nutEffFOPlan(manPigPro(mantype),crops,m,"N")   =   0.7 + 0.1 ;
    $$endif.pig

    $$iftheni.dh %cattle% == true
     p_nutEffFOPlan(manCattlePro(mantype),crops,m,"N") =   0.6 + 0.1 ;
    $$endif.dh

    $$iftheni.im "%AllowManureImport%" == "true"
     p_nutEffFOPlan(ManImports,crops,m,"N") = 0.7 + 0.1;
    $$endif.im

    $$iftheni.biogas %biogas%==true
     p_nutEffFOPlan(digestate(mantype),crops,m,"N") = 0.6 + 0.1;
    $$endif.biogas

     p_nutEffFOPlan(mantype,crops,m,"P") =  1 ;

$endif.FO
