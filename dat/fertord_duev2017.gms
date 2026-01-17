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

  set  monthApplicationForbidden(m)              /Nov,Dec,Jan / ;
  set  monthApplicationForbiddenArab(m)      /Oct,Nov,Dec,Jan / ;
  set  monthApplicationForbiddenGrass(m)        / Nov,Dec,Jan / ;

  v_syntDist.up(arabCrops(crops),plot,till,intens,syntFertilizer,t,nCur,monthApplicationForbiddenArab(m))
                                                        $ ( t_n(t,nCur) $ c_p_t_i(crops,plot,till,intens) )  = 0 ;

  v_syntDist.up(grassCrops(crops),plot,till,intens,syntFertilizer,t,nCur,monthApplicationForbiddenGrass(m))
                                                        $ ( t_n(t,nCur) $ c_p_t_i(grassCrops,plot,till,intens) )  = 0 ;

$$iftheni.v_manDist declared v_manDist
   v_volManApplied.up(manChain,t,nCur,monthApplicationForbidden) $ t_n(t,nCur)  = 0;
   v_nut2ManApplied.up(crops,manChain,nut2,t,nCur,monthApplicationForbidden) $ t_n(t,nCur) = 0;
   v_manDist.up(crops,plot,till,intens,manApplicType_manType(manApplicType,curmanType),t,nCur,monthApplicationForbidden)
            $ (t_n(t,nCur) $  c_p_t_i(crops,plot,till,intens)) = 0;

   v_manDist.up(arabCrops(crops),plot,till,intens,manApplicType_manType(manApplicType,curManType),t,nCur,monthApplicationForbiddenArab)
        $ (t_n(t,nCur) $ c_p_t_i(crops,plot,till,intens)) = 0;

   v_manDist.up(grassCrops(crops),plot,till,intens,manApplicType_manType(manApplicType,curManType),t,nCur,monthApplicationForbiddenGrass)
        $ (t_n(t,nCur) $ c_p_t_i(crops,plot,till,intens)) = 0;
  $$endif.v_manDist

* Erase?
$ifi "%nPlot%" == "1"  v_syntDist.up(grassCrops(crops),"plot7",till,intens,syntFertilizer,t,nCur,m) $ (not sum(nut $ (p_balancedFert(nut) eq 0),1)) = 0;

*
* --- Measure: Broadcast spreader are banned on grassland and on arable land when there are crops
*

      $$iftheni.dh %cattle%==true
        $$ifi "%pigherd%"==true   v_manDist.up(c_p_t_i(grassCrops(crops),plot,till,intens),manApplicType_manType("applSpreadPig",curManType),tCur,nCur,m)    $ t_n(tCur,Ncur)   = 0   ;
         v_manDist.up(c_p_t_i(grassCrops(crops),plot,till,intens),manApplicType_manType("applSpreadCattle",curManType),tCur,nCur,m) $ t_n(tCur,Ncur)   = 0   ;
        $$ifi %AllowManureImport% == true v_manDist.up(c_p_t_i(grassCrops(crops),plot,till,intens),manApplicType_manType("applSpreadImport",curManType),tCur,nCur,m) $ t_n(t,Ncur)   = 0   ;
      $$endif.dh


*    --- Broadcast spreader are generally banned on arable land, except when there is no crop
  $$iftheni.manure %manure%==true

         $$ifi "%pigherd%"=="true" v_manDist.up(c_p_t_i(arabCrops(crops),plot,till,intens),manApplicType_manType("applSpreadPig",curManType),tCur,nCur,m) $ (t_n(tCur,Ncur) $ sum(sys, monthGrowthCrops(crops,sys,m)))    = 0   ;
         $$ifi "%cattle%"=="true"  v_manDist.up(c_p_t_i(arabCrops(crops),plot,till,intens),manApplicType_manType("applSpreadCattle",curManType),tCur,nCur,m) $ (t_n(tCur,Ncur) $ sum(sys, monthGrowthCrops(crops,sys,m))) = 0   ;
         $$ifi %AllowManureImport% == true v_manDist.up(c_p_t_i(arabCrops(crops),plot,till,intens),manApplicType_manType("applSpreadImport",curManType),tCur,nCur,m) $ (t_n(tCur,Ncur) $ sum(sys, monthGrowthCrops(crops,sys,m))) = 0   ;

*
* --- Thresholds related to nutrient application limitations
*

* --- Maximum organic N application limit

    p_nutManApplLimit(crops,t)      = 170 ;

  $$endif.manure

*   $$iftheni.cattle %cattle% == true
*      p_nutManApplLimit(gras,t)            = 170 ;
*      p_nutManApplLimit(past,t)            = 170 ;
*      p_nutManApplLimit("idleGras",t)      = 170 ;
*   $$endif.cattle

*   p_nutManApplLimit("idle",t)          = 170 ;

* --- Big number to make the restriction for nitrate polluted zones non-binding under
*    FO 2017, just for safety, relevant equation is not active due to selected plots

    p_bigNumberFOAppLimCrop = 10;

* --- Allowed suprlus of nutrient balance

  p_surplusDueVMax(t,"N")  = 50;
  p_surplusDueVMax(t,"P")  = 10;
  p_soilShareNutEnriched   =  %soilSharePenriched% ; ;

*
* ---- Restriction of fertilizing in autumn
*

* --- Month after haverst where manure application possible

set monthHarvestBlock(crops,m)   "months between harvest and November where fertilizer application is possible";

   $$gdxin "%datDir%/%cropsFile%.gdx"
      $$load monthHarvestBlock
   $$gdxin
* ---- Fertilizing limits in autumn


 p_NLimitInAutumn(rapeseed,plot)           = 60 ;
 p_NLimitInAutumn(grain_barley,plot)       = 60 ;
 p_NLimitInAutumn(catchCrops(crops),plot)  = 60 ;

* ---  Parameter to enforce catch crops in read areas, only relevant for FO 2020, therefore 0

   p_CatchCropRequFO = 0;

*
* ---- Parameter related to organic N accounting
*

* --- For fertilizer planning
*     Manure application in autumn on arable land is accounted with lower value

     set m_autumn(m) /AUG,Sep,OCT/;
     set m_rest(m) /JAN,FEB,MAR,APR,MAY,JUN,JUL,NOV,DEC/;

$iftheni.pig %pigHerd% == true
    p_nutEffFOPlan(manPigPro(mantype),grascrops(crops),m,"N")            =   0.6 + 0.1 ;
    p_nutEffFOPlan(manPigPro(mantype),arabCrops(crops),m_rest(m),"N")    =   0.6 + 0.1 ;
    p_nutEffFOPlan(manPigPro(mantype),arabCrops(crops),m_autumn(m),"N")  =   0.1 ;
$endif.pig

$iftheni.dh %cattle% == true
    p_nutEffFOPlan(manCattlePro(mantype),grascrops(crops),m,"N")           =   0.5 + 0.1 ;
    p_nutEffFOPlan(manCattlePro(mantype),arabCrops(crops),m_rest(m),"N")   =   0.5 + 0.1 ;
    p_nutEffFOPlan(manCattlePro(mantype),arabCrops(crops),m_autumn(m),"N") =   0.1 ;
$endif.dh

$iftheni.im "%AllowManureImport%" == "true"
   p_nutEffFOPlan(ManImports,grascrops(crops),m,"N")           = 0.6 + 0.1;
   p_nutEffFOPlan(ManImports,arabCrops(crops),m_rest(m),"N")   = 0.6 + 0.1;
   p_nutEffFOPlan(ManImports,arabCrops(crops),m_autumn(m),"N") = 0.1;
$endif.im

$iftheni.biogas %biogas%==true
   p_nutEffFOPlan(digestate(mantype),grascrops(crops),m,"N")           = 0.5 + 0.1;
   p_nutEffFOPlan(digestate(mantype),arabCrops(crops),m_rest(m),"N")   = 0.5 + 0.1 ;
   p_nutEffFOPlan(digestate(mantype),arabCrops(crops),m_autumn(m),"N") = 0.1;
$endif.biogas


$iftheni.manure %manure%==true

   p_nutEffFOPlan(mantype,crops,m,"P")  =  1;

* --- Required manure storage capacity always, partly depending on stocking density

   p_ManureStorageNeed    = 0.5 ;
   p_ManureStorageNeedGV  = 0.75 ;

* --- Biogas digestated from plant origin is accounten in manure application threshold, paramter 0 under FO 07

   p_NincludeBioDigest = 1 ;

$endif.manure


* --- For nutrient balance and organic N application threshold

   $$iftheni.man %AllowManureImport% == true
    p_nutEffectivDueVAl("import")  =      0.80 ;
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
    p_nutEffectivDueVAl("pig") =      0.80 ;
    p_nutEffectivDueVNv ("N")  =      0.75 ;
    p_nutEffectivDueVNv ("P")  =      1    ;
   $$endif.pig

   $$iftheni.biogas %biogas%==true
    p_nutEffectivDueVAlBiogasPlantDig  = 0.95 ;
    p_nutEffectivDueVAlBiogasPurchMan("manPig")  = 0.70;
    p_nutEffectivDueVAlBiogasPurchMan("manCatt") = 0.85;
    p_nutEffectivDueVNvBiogas("N")   = 0.85 ;
    p_nutEffectivDueVNvBiogas("P")   = 1    ;
   $$endif.biogas



* --- Ensures that fertilizer planning is bindiung under the FO 2017

   p_bigNumberFO = 1 ;

* --- Reduction of Fertilizer need inside of nitrate polluted zones (only FO 2020, otherwise large number to make restriction not
*     binding)

   p_FertQuotaRed = 1000000 ;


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
* --- Nutrinet contents of crops that also can be bought as inputs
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
