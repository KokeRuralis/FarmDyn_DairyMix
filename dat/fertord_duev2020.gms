********************************************************************************
$ontext

   FarmDyn project

   GAMS file : FERTORD_DUEV2017.GMS

   @purpose  : Define specific parameters and upper limits for variables
               for the 2017 implementation of the German Fertilizer ordinance
   @author   : L. Kokemohr, W. Britz
   @date     : 18.03.19
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy :

$offtext
********************************************************************************

p_balancedFert("N") = 0;
p_balancedFert("P") = 0;

*
* --- Measure: Defintion of fixed banning periods for manure application
*

* [TO DO DO 20] introduce banning periods for red areas
* [TO DO DO 20] update banning periods outside red areas

* --- Months when N fertilizer application is forbidden (manure, chemical N fertilizer)

  set  monthApplicationForbidden(m)              /Nov,Dec,Jan / ;
  set  monthApplicationForbiddenArab(m)      /Oct,Nov,Dec,Jan / ;
  set  monthApplicationForbiddenGrass(m)        / Nov,Dec,Jan / ;

  set monthApplicationForbiddenGrassNO3Zone(m) /Oct,Nov,Dec,Jan / ;

* --- Months when P fertilizer application is forbidden

  set monthApplicationForbiddenP(m) /Dec,Jan/;

* --- Setting chemical fertilizer application in certain months to zero, note that some restrictions
*     only apply to nitrate polluted zones

  v_syntDist.up(arabCrops(crops),plot,till,intens,N_fertilizer,t,nCur,monthApplicationForbiddenArab(m))
                                                        $ ( t_n(t,nCur) $ c_p_t_i(arabCrops,plot,till,intens) )  = 0 ;

  v_syntDist.up(grassCrops(crops),plot,till,intens,N_fertilizer,t,nCur,monthApplicationForbiddenGrass(m))
                                                        $ ( t_n(t,nCur) $ c_p_t_i(grassCrops,plot,till,intens) )  = 0 ;

  v_syntDist.up(grassCrops(crops),plotInNO3zone(plot),till,intens,N_fertilizer,t,nCur,monthApplicationForbiddenGrassNO3Zone(m))
                                                        $ ( t_n(t,nCur) $ c_p_t_i(grassCrops,plot,till,intens)  )  = 0 ;

  v_syntDist.up(crops,plot,till,intens,P_fertilizer,t,nCur,monthApplicationForbiddenP(m))
                                                        $ ( t_n(t,nCur) $ c_p_t_i(crops,plot,till,intens) )  = 0 ;

* --- Setting manure application in certain months to zero, note that some restrictions
*     only apply to nitrate polluted zones

$$iftheni.v_manDist declared v_manDist
   v_volManApplied.up(manChain,t,nCur,monthApplicationForbidden) $ t_n(t,nCur)  = 0;
   v_nut2ManApplied.up(crops,manChain,nut2,t,nCur,monthApplicationForbidden) $ t_n(t,nCur) = 0;
   v_manDist.up(crops,plot,till,intens,manApplicType_manType(manApplicType,curmanType),t,nCur,monthApplicationForbidden)
            $ (t_n(t,nCur) $  c_p_t_i(crops,plot,till,intens)) = 0;

   v_manDist.up(arabCrops(crops),plot,till,intens,manApplicType_manType(manApplicType,curManType),t,nCur,monthApplicationForbiddenArab)
        $ (t_n(t,nCur) $ c_p_t_i(crops,plot,till,intens)) = 0;

   v_manDist.up(grassCrops(crops),plot,till,intens,manApplicType_manType(manApplicType,curManType),t,nCur,monthApplicationForbiddenGrass)
        $ (t_n(t,nCur) $ c_p_t_i(crops,plot,till,intens)) = 0;

   v_manDist.up(grassCrops(crops),plotInNO3zone(plot),till,intens,manApplicType_manType(manApplicType,curManType),t,nCur,monthApplicationForbiddenGrassNO3Zone)
           $ (t_n(t,nCur) $ c_p_t_i(crops,plot,till,intens)) = 0;

  $$endif.v_manDist

* Erase?
   v_syntDist.up(grassCrops(crops),"plot7",till,intens,syntFertilizer,t,nCur,m) $ (not sum(nut $ (p_balancedFert(nut) eq 0),1)) = 0;

*
* --- Measure: Broadcast spreader are banned on grassland and on arable land when there are crops
*
      $$iftheni.dh %cattle%==true
         $$ifi "%pigherd%"==true v_manDist.up(c_p_t_i(grassCrops(crops),plot,till,intens),manApplicType_manType("applSpreadPig",curManType),tCur,nCur,m)    $ t_n(tCur,Ncur)   = 0   ;
         v_manDist.up(c_p_t_i(grassCrops(crops),plot,till,intens),manApplicType_manType("applSpreadCattle",curManType),tCur,nCur,m) $ t_n(tCur,Ncur)   = 0   ;
        $$ifi %AllowManureImport% == true v_manDist.up(c_p_t_i(grassCrops(crops),plot,till,intens),manApplicType_manType("applSpreadImport",curManType),t_n(tCur,nCur),m)  = 0   ;
      $$endif.dh

*    --- Broadcast spreader are generally banned on arable land, except when there is no crop
  $$iftheni.manure %manure%==true
     $$ifi "%pigherd%"=="true"           v_manDist.up(c_p_t_i(arabCrops(crops),plot,till,intens),manApplicType_manType("applSpreadPig",curManType),tCur,nCur,m) $ (t_n(tCur,Ncur)    $ sum(sys, monthGrowthCrops(crops,sys,m)))    = 0   ;
     $$ifi "%cattle%"=="true"            v_manDist.up(c_p_t_i(arabCrops(crops),plot,till,intens),manApplicType_manType("applSpreadCattle",curManType),tCur,nCur,m) $ (t_n(tCur,Ncur) $ sum(sys, monthGrowthCrops(crops,sys,m))) = 0   ;
*     $$ifi "%AllowManureImport%"=="true" v_manDist.up(c_p_t_i(arabCrops(crops),plot,till,intens),manApplicType_manType("applSpreadImport",curManType),tCur,nCur,m) $ (t_n(tCur,Ncur) $ sum(sys, monthGrowthCrops(crops,sys,m))) = 0   ;
  $$endif.manure

*
* --- Thresholds related to nutrient application limitations
*
$iftheni.manure "%manure%"=="true"

* --- Maximum organic N application limit
*     Idle and strips are excluded from calculation and, therefore, parameter set to zero

    p_nutManApplLimit(crops,t)       = 170 ;
    p_nutManApplLimit("idle",t)      = 0 ;
    p_nutManApplLimit("idleGras",t)  = 0 ;
    $$ifi defined strips p_nutManApplLimit(strips,t)      = 0 ;

$endif.manure



* --- Big number to make the restriction for nitrate polluted zones binding under
*    FO 2020

        p_bigNumberFOAppLimCrop = 1;

* --- Allowed suprlus of nutrient balance
*     Not relevant under FO 2020, therefore very high number used to make the nutrient balance
*     not binding

  p_surplusDueVMax(t,"N")  = 10000 ;
  p_surplusDueVMax(t,"P")  = 10000 ;
  p_soilShareNutEnriched   = 0 ;

*
* ---- Restriction of fertilizing in autumn
*

* --- Month after haverst where manure application possible

set monthHarvestBlock(crops,m)   "months between harvest and November where fertilizer application is possible";

   $$gdxin "%datDir%/%cropsFile%.gdx"
      $$load monthHarvestBlock
   $$gdxin
*
* --- monthHarvestBlock is now defined for all crops,
* delete for  catchcrops(?)

  monthHarvestBlock(grassCrops,m) $(sameas(m,"Sep") or sameas(m,"Oct"))  =YES;


* ---- Fertilizing limits in autumn, all crops not covered here have limit of zero
*      Limits differ in and outside of nitrate polluted zones:
*      Outside: Winter Rape 60, Winter Barley 60, Catch Crops 60, grassland 80
*      Inseide: Winter Rape 60, grassland 60

 p_NLimitInAutumn(rapeseed,plot)           = 60 ;
 p_NLimitInAutumn(grain_barley,plot)       = 60 ;
 p_NLimitInAutumn(catchCrops(crops),plot)  = 60 ;

 p_NLimitInAutumn(grassCrops,plotInNO3zone)  = 60  ;
 p_NLimitInAutumn(grassCrops,plotOutNO3zone) = 80  ;

* ---  Parameter to enforce catch crops in read areas, only relevant for FO 2020, therefore 0

   p_CatchCropRequFO = 1;

*
* ---- Parameter related to organic N accounting
*

* --- For fertilizer planning

$iftheni.pig %pigHerd% == true
    p_nutEffFOPlan(manPigPro(mantype),crops,m,"N")   =   0.7 + 0.1 ;
$endif.pig

$iftheni.dh %cattle% == true
    p_nutEffFOPlan(manCattlePro(mantype),crops,m,"N") =   0.6 + 0.1 ;
    p_nutEffFOPlan(manCattlePro(mantype),crops,m,"N") =   0.6 + 0.1 ;

$endif.dh

$iftheni.im "%AllowManureImport%" == "true"
   p_nutEffFOPlan(ManImports,crops,m,"N") = 0.7 + 0.1;
$endif.im

$iftheni.biogas %biogas%==true
   p_nutEffFOPlan(digestate(mantype),crops,m,"N") = 0.6 + 0.1;
$endif.biogas

$iftheni.manure "%manure%"=="true"
p_nutEffFOPlan(mantype,crops,m,"P") =  1 ;
$endif.manure

* --- For nutrient balance and organic N application threshold

   $$iftheni.man %AllowManureImport% == true
    p_nutEffectivDueVAl("import")  =  0.80 ;
    p_nutEffectivDueVNv ("N")  =      0.75  ;
    p_nutEffectivDueVNv ("P")  =      1    ;
   $$endif.man

   $$iftheni.dh %cattle% == true
    p_nutEffectivDueVAl("cattle") =  0.85  ;
    p_nutEffectivDueVAlPast    =  0.7   ;
    p_nutEffectivDueVNv  ("P") =  1     ;
    p_nutEffectivDueVNv  ("N") =  0.75  ;
    p_nutEffectivPastDueVNv    =  0.25  ;
   $$endif.dh

   $$iftheni.pig %pigHerd% == true
    p_nutEffectivDueVAl ("pig") =      0.80 ;
    p_nutEffectivDueVNv ("N")  =      0.75 ;
    p_nutEffectivDueVNv ("P")  =      1    ;
   $$endif.pig

   $$iftheni.biogas %biogas%==true
    p_nutEffectivDueVAlBiogasPlantDig  = 0.95 ;
    p_nutEffectivDueVAlBiogasPurchMan("manPig")  = 0.70;
    p_nutEffectivDueVAlBiogasPurchMan("manCatt") = 0.85;
    p_nutEffectivDueVNvBiogas("N")   = 0.82 ;
    p_nutEffectivDueVNvBiogas("P")   = 1    ;
   $$endif.biogas


$iftheni.manure "%manure%"=="true"
* --- Required manure storage capacity always, partly depending on stocking density

   p_ManureStorageNeed    = 0.5 ;
   p_ManureStorageNeedGV  = 0.75 ;

* --- Biogas digestated from plant origin is accounten in manure application threshold, paramter 0 under FO 07

   p_NincludeBioDigest = 1 ;

$endif.manure

* --- Ensures that fertilizer planning is bindiung under the FO 2017

   p_bigNumberFO = 1 ;

* --- Reduction of Fertilizer need inside of nitrate polluted zones (only FO 2020, otherwise 1)

   p_FertQuotaRed = 0.8 ;


*
* --- Parameters related to farmgate balance
*

* --- Nutrient contents for input and outputs to calculate farm gate balance in kg N and P2O5 (only working for pigs)
*     Values(for p_nutCont) are taken from Appendix 1 of Stoffstrombilanzverordung 2017. When possible, nutrients values already present in the model
*     are used.

     Table  p_nutCont(inputs,nut)
                                N          P
            SoyBeanMeal       87.2       17.2
            SoybeanOil           0          0
            rapeSeedMeal        61       27.5
            PlantFat             0          0
            MinFu                0      68.81
            MinFu2               0      45.87
            MinFu3               0      45.87
            MinFu4               0      34.40
            seed              16.6        8.0
            pigletsBought     25.6       11.7
                           ;
*
* --- NutrieNt contents of crops that also can be bought as inputs
*
$onmulti
  $$gdxin "%datDir%/%cropsFile%.gdx"
    $$load p_nutCont
  $$gdxin
$offmulti


p_nutContInput(inputs,nut) $ (not sameas (inputs,"pigletsBought") or not sameas (inputs,"seed"))  =  p_nutCont(inputs,nut);
p_nutContInput("pigletsBought",nut)    =  p_nutCont("pigletsBought",nut) /1000 * 28 ;
p_nutContInput("seed",nut)             =  p_nutCont("seed",nut) / 1000 ;
p_nutContOutput("pigMeat","N")        =    25.6/1000/0.79;
p_nutContOutput("pigMeat","P")        =    11.7/1000/0.79;
