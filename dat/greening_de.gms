********************************************************************************
$ontext

   CAPRI project

   GAMS file : GREENING_DE.GMS

   @purpose  : Define specific implementation of greening in Germany
               EFA-Factors, mapping on indiviudal crops to crop groups
   @author   : C. Pahmeyer, L. Kokemohr
   @date     : 03.03.21
   @since    :
   @refDoc   :
   @seeAlso  : gams/model/greening.gms
   @calledBy :

$offtext
********************************************************************************
*
* --- 'Superset' of crops, where affiliate crops are grouped under one crop name
*     (eg. Wintercere = Wintercere + Wheat GPS) as per greening obligation
   set cropGroups;

   $$GDXIN "%datDir%/%cropsFile%.gdx"
      $$LOAD cropGroups
   $$GDXIN


*
* --- link crop groups (relevant for crop diversification)
*     to individual groups
*

   parameter  p_cropGroups_to_crops(cropGroups,crops);

   $$GDXIN "%datDir%/%cropsFile%.gdx"
      $$LOAD p_cropGroups_to_crops
   $$GDXIN

*
* --- link crop groups (relevant for crop diversification)
*     to individual groups
*
   p_cropGroups_to_crops("Gras",gras) =1;

   parameter p_efa(crops) "Factors for Ecological focus area";

   $$GDXIN "%datDir%/%cropsFile%.gdx"
      $$LOAD p_efa
   $$GDXIN

  p_efa("Idle")                   =  1  ;
  p_efa("IdleGras")               =  1  ;
  p_efa("CCmustard")              =  0.3;
  p_efa("CCclover")               =  0.3;
  p_efa("CCmustardAESGreening")   =  0.3;
  p_efa("flowerStrip")            =  0  ;
  p_efa("flowerStripGre")         =  1.5;
  p_efa("waterStrip")             =  0  ;
  p_efa("waterStripGre")          =  1  ;
