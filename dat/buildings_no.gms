********************************************************************************
$ontext

   FARMDYN project

   GAMS file : BUILDINGS_NO.GMS

   @purpose  : Define sets for buildings and declare attributes - values for Norway
   @author   : Klaus
   @date     : 11.03.21
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy :

$offtext
********************************************************************************
$iftheni.mode "%1"=="decl"

  set s_bunkerSilos /
                   bunkerSilo0
                   bunkerSilo450
*                   bunkerSilo900
*                   bunkerSilo1620
*                   bunkerSilo2640
*                   bunkerSilo3630
*                   bunkerSilo4620
*                   bunkerSilo8580
*                   bunkerSilo11870
                   bunkerSilo26550
                 /;

  set s_potaStores /
                     potaStore0
                     potaStore100t
                     potaStore500t
                     potaStore11250t
                 /;

  set buildings  /
                     set.s_potaStores
                     set.s_bunkerSilos
                   /;

$else.mode

   table p_building(buildings,buildAttr)
                     invSum   capac_t  capac_m3   lifeTime    varCost

  potaStore0                   eps                 12
  potaStore100t     80000      100                 12          323
  potaStore500t    195850      500                 12          323
  potaStore11250t 1740000    11250                 12          323
*
*  --- KTBL 2014/15 p.144
*
  bunkerSilo0                            eps        20
  bunkerSilo450      34176               450        20
*  bunkerSilo900      60900               900        20
*  bunkerSilo1620     84490              1620        20
*  bunkerSilo2640    115770              2640        20
*  bunkerSilo3630    127110              3630        20
*  bunkerSilo4620    138450              4620        20
*  bunkerSilo8580    218250              8580        20
*  bunkerSilo11870   284970             11870        20
  bunkerSilo26550   482000             26550        20
   ;

   p_building(buildings,"invSum")  = p_building(buildings,"invSum")  * %EXR% ;
   p_building(buildings,"varCost") = p_building(buildings,"varCost") * %EXR% ;

  curBuildings(buildings) $ (curCrops("potatoes") $ sum(sameas(buildings,s_potaStores),1)) = yes;

  curBuildType("potaStore")     $ curCrops("potatoes") = yes;
  p_buildingNeed("potatoes","potaStore","capac_t") = 1;

  curBuildings(bunkerSilos) $ curCrops("maizSil") = YES;

  p_buildingNeed("maizSil","bunkerSilo","capac_m3")  = 1/0.7;
  p_buildingNeed("wheatGPS","bunkerSilo","capac_m3") = 1/0.7;

$endif.mode
