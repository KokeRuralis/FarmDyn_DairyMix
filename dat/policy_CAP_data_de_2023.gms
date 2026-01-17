********************************************************************************
$ontext

   FARMDYN project

   GAMS file : Swiss Agr-Policy

   @purpose  :
   @author   : Till Kuhn
   @date     : 19.05.2023
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy :

$offtext
********************************************************************************

*****************************************************************************
* --- Direct payment
*****************************************************************************

* --- Sets, parameters and data for redistributive support, which pays the first
*     ha more

  set paymRedisStep "Additional direct payments for first ha of farm"
                       /  0_40
                        40_60 /;

  Parameter p_sfPremRed(paymRedisStep,t)  "CAP single farm premium for first ha of land (redistributive support)" 
            p_sfPrem(landType,soil,tFut)  "CAP single farm premiums per ha of land"
                                                             ;

  p_sfPremRed("0_40",t) = 70;
  p_sfPremRed("40_60",t) = 40; 


**************************************************************************
* --- CONDITIONALITY (Good agricultural and environmental condition - GAEC)
**************************************************************************

$$iftheni.con "%conditionalityCapPillar1%" == "true"

  set farmCharTrigger "Trigger for different farm characteristics"
         / 10ha 
           organicFarm
           GrassOnArab75Rest50
           GrassLand75Rest50
           GrassOnArab75
           GrassLand75
            /;

  set CAPCondTriggers "Trigger for different elements of conditionality and its summation"
             /   setAside
                 rotation
                 soilCover
                 sumTrigger
                 / ;

* --- Define all data for restrictions

   parameter p_cap23Restrictions(*) "All information for conditionality" ;

   p_cap23Restrictions("GAEC6soilCover_Minimum")      =  0.8  ;

* --- GAEC7 enforces plot specific crop rotations, in FarmDyn reflected in maximum share. 
*     1/3 of arable land needs annual change of crop groups, 1/3 needs annual  change or
*     cultivation of catch crops/undersowing and change every 3. year and, 1/3 needs change every 3. year

*     The following exemplary calculation provides the maximum crop shares for maize in a hypothetical maize-WW 
*     rotation WITHOUT and WITH catch crop cultivation over 6 years.
*                                   WITHOUT catch crop cultivation:        WITH catch crop cultivation:   
*     1/3 of area annual change:    M - WW - M - WW - M - WW               M - WW - M - WW - M - WW 
*     1/3 of area an. change or CC: M - WW - M - WW - M - WW               M - CC - M  - WW  -  M  - CC - M - WW 
*     1/3 of area every 3. year:    M - M - WW -  M - M - WW               M - M - WW -  M - M - WW  

*     Without catch crop, maize can be grown with an average share over 6 years of 10/18 (56%)

      p_cap23Restrictions("GAEC7rotationCropShareMax")       =  10/18  ; 

*     With catch crop, maize can be grown with an average share over 6 years of 11/18 (61%)

      p_cap23Restrictions("GAEC7rotationCropShareMax_CCAdd") =  11/18 - 10/18 ;

*    In addtion, the calculation shows that on 2/18 of the crop rotation average CC needs to be grown to increase
*    the share of a single crop form 10/18 to 11/18. This means that 1% of CC grown allows to increase the share of
*    a single crop by 1/18 / 2/18 = 0.5%.
*    Note that the maximum increase is limited to 1/18 by putting an upper bound on the respective variable, i.d. additional
*    CC cultivation does not result in the possibility to increase maximum crop shares.

     p_cap23Restrictions("GAEC7rotationCropShareMax_CCcropShareTransfer") =  (1/18) / (2/18) ;

* --- GAEC 8, defines the minium set-aside

     p_cap23Restrictions("GAEC8setAside_Minimum")       =  0.04  ;

* --- Provide sets and parameters to group crops for crop rotation restriction

   set cropGroups "Grouping crops for crop rotation restrictions" ;

$$GDXIN "%datDir%/%cropsFile%.gdx"
   $$LOAD cropGroups
$$GDXIN

* --- Link crop groups to individual crops

    parameter  p_cropGroups_to_crops(cropGroups,crops);

$$GDXIN "%datDir%/%cropsFile%.gdx"
    $$LOAD p_cropGroups_to_crops
$$GDXIN

* --- Load set with crop excluded from GAEC 7

   set cropGroupsExceptionGAEC7 "Crops excluded from GAEC 7 under CAP 2023"

$$GDXIN "%datDir%/%cropsFile%.gdx"
    $$LOAD cropGroupsExceptionGAEC7
$$GDXIN
  ;

$$endif.con

**************************************************************************
* --- ECO-SCHEMES (Good agricultural and environmental condition - GAEC)
**************************************************************************

$$iftheni.es "%ecoSchemesCapPillar1%" == "true"

  set ESTriggers "Trigger for different elements of eco-schemes"               
             /  ES1_1per
                ES2Sum
                ES2CropsMax
                ES2CropsMaxSum
                ES2CropsMinSim
                ES2CropsMinSimSumCount              
                ES2CropsMinRestr
                ES2CropsMinRestrSum
                ES2ShareGroup
                ES2ShareGroupSum
                ES2CropCount
              / ;

  set esSchemes "Different eco-schemes of pillar 1 CAP 2023" 
            /
           ES1additionalSetAside
           ES2diverseCropRotation
            /
           ;

  parameter p_cap23ecoSchemesRequirm(esSchemes,*) "All requirments for eco-schemes" ;

  p_cap23ecoSchemesRequirm("ES1additionalSetAside","1per")   = 0.01 ;
  p_cap23ecoSchemesRequirm("ES1additionalSetAside","1_2per") = 0.01 ;
  p_cap23ecoSchemesRequirm("ES1additionalSetAside","2_6per") = 0.04 ;  

* --- The same crop exists as numerous elements to reflect that payments for the first ha are 
*     different to more ha. 

     set ES1crops(crops) "Crops for ES 1, differentiated to capture different payments" /
           idleES1_1
           flowerStripES1_1
           idleES1_1_2
           flowerStripES1_1_2
           idleES1_2_6
           flowerStripES1_2_6
                    / ;    

     parameter p_esPayment(esSchemes,*) ;

* --- ES 1: Additional set-aside

     p_esPayment("ES1additionalSetAside","idleES1_1")           =  1300 ;
     p_esPayment("ES1additionalSetAside","flowerStripES1_1")    =  1300 + 150 ;
     p_esPayment("ES1additionalSetAside","idleES1_1_2")         =  500  ;
     p_esPayment("ES1additionalSetAside","flowerStripES1_1_2")  =  500 + 150 ;
     p_esPayment("ES1additionalSetAside","idleES1_2_6")         =  300   ;
     p_esPayment("ES1additionalSetAside","flowerStripES1_2_6")  =  300 + 150 ;

* --- ES 2: Diverse crop rotation
 
     p_esPayment("ES2diverseCropRotation","payment")  = 45    ;

     p_cap23ecoSchemesRequirm("ES2diverseCropRotation","MaxRotShare")  = 0.3 ;
     p_cap23ecoSchemesRequirm("ES2diverseCropRotation","MinRotShare")  = 0.1 ;
     p_cap23ecoSchemesRequirm("ES2diverseCropRotation","CropNumbers")  = 5 ;

* --- [to do] maybe move set in the cropping files

     set cropGroupES2/legumes, cereals /;

     set cropGroupES2_crops(cropGroupES2,crops) /
                            legumes.set.leg
                            cereals.set.cere
                                           / ;
     Parameter 
     p_DivRotGrouRestrMax(cropGroupES2)  "Eco-scheme 2, maximum share of crop groups"
     p_DivRotGrouRestrMin(cropGroupES2) "Eco-scheme 2,  minimum share of crop groups";

     p_DivRotGrouRestrMax("cereals") = 2/3 ;
     p_DivRotGrouRestrMin("legumes") = 0.1  ;

     set cropcount "Set to count number of crops with binaries"
             /1,2,3,4,5,6,7,8,9,10 /;

     Parameter p_number(cropcount) "Parameter to count number of crops with binaries";

     p_number("1") = 1;
     p_number("2") = 2;
     p_number("3") = 3;
     p_number("4") = 4;
     p_number("5") = 5;
     p_number("6") = 6;
     p_number("7") = 7;
     p_number("8") = 8;
     p_number("9") = 9;
     p_number("10") = 10;


$$endif.es 