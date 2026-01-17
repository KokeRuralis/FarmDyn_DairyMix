********************************************************************************
$ontext

   FarmDyn project

   GAMS file : FERTORD_DUEV7.GMS

   @purpose  : Define specific parameters and upper limits for variables
               for the 2007 implementation of the German Fertilizer ordinance
   @author   : L. Kokemohr, W. Britz
   @date     : 18.03.19
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy :

$offtext
********************************************************************************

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
* --- Nutrient contents of crops that also can be bought as inputs
*
$onmulti
   $$gdxin "%datDir%/%cropsFile%.gdx"
      $$load p_nutCont
   $$gdxin
$offmulti


*
* --- (C) RESTRICTION AFTER HARVEST OF MAIN CROPS PREVENT FERTILIZER APPLICATION,
*         FOLLOWING FP 07 AND FO 017 (Enters equation NLimitautumn_ in model/templ.gms
*


* --- Month after haverst where manure application possible

   set monthHarvestBlock(crops,m)   "months between harvest and November where fertilizer application is possible";

   $$gdxin "%datDir%/%cropsFile%.gdx"
      $$load monthHarvestBlock
   $$gdxin


 p_balancedFert("N") = INF;
 p_balancedFert("P") = INF;

$iftheni.pig %pigHerd% == true

    p_nutEffFOPlan(manPigPro(mantype),crops,m,"N")   =   0.7 ;

$endif.pig

$iftheni.dh %cattle% == true

    p_nutEffFOPlan(manCattlePro(mantype),crops,m,"N") =   0.6 ;

$endif.dh

$iftheni.im "%AllowManureImport%" == "true"

   p_nutEffFOPlan(ManImports,crops,m,"N") = 0.7;

$endif.im

   p_nutEffFOPlan(mantype,crops,m,"P") = 1 ;

   $$iftheni.man %AllowManureImport% == true
      p_nutEffectivDueVAl ("import")       =      0.70 ;
      p_nutEffectivDueVNv ("N")  =      0.6  ;
      p_nutEffectivDueVNv ("P")  =      1    ;
   $$endif.man

   $$iftheni.dh %cattle% == true

      p_nutEffectivDueVAl   ("cattle")     =  0.85  ;
      p_nutEffectivDueVAlPast    =  0.25  ;
      p_nutEffectivDueVNv  ("P") =  1     ;
      p_nutEffectivDueVNv  ("N") =  0.7   ;
      p_nutEffectivPastDueVNv    =  0.25  ;

   $$endif.dh

   $$iftheni.pig %pigHerd% == true

      p_nutEffectivDueVAl ("pig")  =      0.70 ;
      p_nutEffectivDueVNv ("N")  =      0.6  ;
      p_nutEffectivDueVNv ("P")  =      1    ;

   $$endif.pig


   p_LowEmiTechFD07 = 0;

*
* --- The needed manure storage capacity under FD 07 is acutally 6 month.
*     We included a higher required storage capacity as GUI setting to reflect that farms
*     may hold already a higher capacity under FD 07

          p_ManureStorageNeed    = 0.5 ;
          p_ManureStorageNeedGV  = 0;

*
* --- maximum N application limits from organic sources
*

   p_nutManApplLimit(arabCrops,t)      = 170 ;

   $$iftheni.cattle %cattle% == true
      p_nutManApplLimit(gras,t)            = 170 ;
      p_nutManApplLimit(past,t)            = 170 ;
      p_nutManApplLimit("idleGras",t)      = 170 ;
   $$endif.cattle

   p_nutManApplLimit("idle",t)             = 170 ;

* --- Big number to make the restriction for nitrate polluted zones non-binding under
*    FO 2007, just for safety, relevant equation is not active due to selected plots

    p_bigNumberFOAppLimCrop = 10;

* --- To implement/force low emission technique under FO 07 via GUI settings,
*     p_LowEmiTechFD07 becomes 1 and activates that v_manDist.up becomes zero
*     for certain months

 $$iftheni.dh %cattle%==true

         $$ifi "%pigherd%"=="true" v_manDist.up(c_p_t_i(grassCrops(crops),plot,till,intens),manApplicType_manType("applSpreadPig",curManType),t,nCur,m)    $ ( t_n(t,Ncur) $ p_LowEmiTechFD07 )  = 0   ;
         $$ifi "%cattle%"=="true"  v_manDist.up(c_p_t_i(grassCrops(crops),plot,till,intens),manApplicType_manType("applSpreadCattle",curManType),t,nCur,m) $ ( t_n(t,Ncur) $ p_LowEmiTechFD07 )  = 0   ;
     $$ifi %AllowManureImport% == true    v_manDist.up(c_p_t_i(grassCrops(crops),plot,till,intens),manApplicType_manType("applSpreadImport",curManType),t,nCur,m) $ ( t_n(t,Ncur) $ p_LowEmiTechFD07 )  = 0   ;

$$endif.dh

$iftheni.man %manure%==true

        $$ifi "%pigherd%"=="true" v_manDist.up(c_p_t_i(arabCrops(crops),plot,till,intens),manApplicType_manType("applSpreadPig",curManType),t,nCur,m)      $ (t_n(t,Ncur)  $ p_LowEmiTechFD07  )  = 0   ;
        $$ifi "%cattle%"=="true"  v_manDist.up(c_p_t_i(arabCrops(crops),plot,till,intens),manApplicType_manType("applSpreadCattle",curManType),t,nCur,m)   $ (t_n(t,Ncur)  $ p_LowEmiTechFD07  )  = 0   ;
   $$ifi %AllowManureImport% == true   v_manDist.up(c_p_t_i(arabCrops(crops),plot,till,intens),manApplicType_manType("applSpreadImport",curManType),t,nCur,m)   $ (t_n(t,Ncur)  $ p_LowEmiTechFD07  )  = 0   ;

$endif.man
*
* --- biogas digestates are not accounting towards the N balance
*
 p_NincludeBioDigest = 0 ;

*
*-- maximal surpluses
*
p_surplusDueVMax(t,"N")  = 60;
p_surplusDueVMax(t,"P")  = 20;
p_soilShareNutEnriched   = 0 ;


* --- synthetic/organic fertilizer blocking periods

set monthApplicationForbidden(m)                    /Dec,Jan /  ;
set monthApplicationForbiddenArab(m)            /Nov,Dec,Jan /  ;
set monthApplicationForbiddenGrass(m)              / Dec,Jan /  ;



 p_NLimitInAutumn(crops,plot)     = 80 ;

* ---  Parameter to enforce catch crops in read areas, only relevant for FO 2020, therefore 0

  p_CatchCropRequFO = 0;


*
* --- The fertilizer planning should become binding under the FO 17 but should not be binding under FO 07.
*     Therefore, p_bigNumberFO is introduced into the equation FertQuota_ to make the threshold
*     not binding under FO 07.
*
  p_bigNumberFO = 50 ;

* --- Reduction of Fertilizer need inside of nitrate polluted zones (only FO 2020, otherwise large number to be non binding)

        p_FertQuotaRed = 1000000 ;



  option kill=p_nneedFerPlan;


  parameter p_nut2UsableShare "Unclear, not found in rest of code?";


* --- Assumption that when low-emission manure application technique is availabe, farms also incorporate manure already within 4 hours

  $$iftheni.dh %cattle% == true
     p_nut2UsableShare(arablecrops(crops),manType,"applSpreadCattle","NTAN",m)
            $ ( sum(sys, (not monthGrowthCrops(crops,sys,m))) $ manApplicType_manType("applSpreadCattle",manType) $ p_LowEmiTechFD07 ) =  1 - 0.26 ;
     p_nut2UsableShare(arablecrops(crops),manType,"applTailhCattle","NTAN",m)
             $ ( sum(sys, (not monthGrowthCrops(crops,sys,m))) $ manApplicType_manType("applTailhCattle",manType) $ p_LowEmiTechFD07 ) =  1 - 0.15 ;
  $$endif.dh

  $$iftheni.ph %pigherd% == true
     p_nut2UsableShare(arablecrops(crops),manType,"applSpreadPig","NTAN",m)
             $ ( sum(sys, (not monthGrowthCrops(crops,sys,m))) $ manApplicType_manType("applSpreadPig",manType) $ p_LowEmiTechFD07 ) =  1 - 0.09 ;
     p_nut2UsableShare(arablecrops(crops),manType,"applTailhPig","NTAN",m)
             $ ( sum(sys, (not monthGrowthCrops(crops,sys,m))) $ manApplicType_manType("applTailhPig",manType)  $ p_LowEmiTechFD07 ) =  1 - 0.06 ;
  $$endif.ph

  $$iftheni.b %biogas% == true
     p_nut2UsableShare(arablecrops(crops),manType,"applSpreadBiogas","NTAN",m)
             $ ( sum(sys, (not monthGrowthCrops(crops,sys,m))) $ manApplicType_manType("applSpreadBiogas",manType) $ p_LowEmiTechFD07 ) = 1 - 0.26 ;
     p_nut2UsableShare(arablecrops(crops),manType,"applTailhBiogas","NTAN",m)
             $ ( sum(sys, (not monthGrowthCrops(crops,sys,m))) $ manApplicType_manType("applTailhBiogas",manType) $ p_LowEmiTechFD07 ) = 1 - 0.15 ;
  $$endif.b

  $$iftheni.im "%AllowManureImport%" == "true"
     p_nut2UsableShare(arablecrops(crops),manType,"applSpreadImport","NTAN",m)
            $ ( sum(sys, (not monthGrowthCrops(crops,sys,m))) $ manApplicType_manType("applSpreadImport",manType) $ p_LowEmiTechFD07 ) = 1 - 0.09 ;
     p_nut2UsableShare(arablecrops(crops),manType,"applTailhImport","NTAN",m)
            $ ( sum(sys, (not monthGrowthCrops(crops,sys,m))) $ manApplicType_manType("applTailhImport",manType) $ p_LowEmiTechFD07 ) = 1 - 0.06 ;
  $$endif.im

$iftheni.biogas %biogas%==true

*
* --- accounting for digeste in fertlizer planning according to FO 17, also relevant for FO 07 and without FO for fertilizer need calculation
*

  p_nutEffFOPlan(digestate(mantype)) = 0.5;

* --- Biogas organic N availabilit factor

  p_nutEffectivDueVAlBiogasPlantDig  = 0.95 ;
  p_nutEffectivDueVAlBiogasPurchMan("manPig")  = 0.80;
  p_nutEffectivDueVAlBiogasPurchMan("manCatt") = 0.85;

  p_nutEffectivDueVNvBiogas("N")   = 0.82 ;
  p_nutEffectivDueVNvBiogas("P")   = 1    ;
$endif.biogas
