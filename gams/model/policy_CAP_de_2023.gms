$ontext

   FARMDYN project

   GAMS file : aes_module_ch.GMS

   @purpose  : Variables and equations related to CAP 2023-2027 implementation
               in Germany

   @author   : Till Kuhn
   @date     : 10.05.2023
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy : templ.gms

$offtext
********************************************************************************
* --- [TO DO] [discuss with David] nCur always with %
* --- [TO DO] [discuss with David} worked with p_M for big number, in AES file smaller numbers where used (made by WB?). Check if this causes problems, ask others...

* --- [TO DO] TILL - INCLUDE CROPS FOR CAP IN CROPPING STRUCTURE, FOR NOW IN COEFFGEN.GMS
* --- [TO DO] idle under eco-schemes was canceled out to work without labor, data, yield defined - e.g. Missing crop yields in file: %system.fn%, line: 
*             maybe change to more elegant way when crops are defined via ktbl/crop data
* --- [TO DO] Currently, KTBL and different idles for eco-schemes is not working, will be fixed when included in crop structure

* --- Load data file 

$$include '%datdir%/%policyCAPDataFile%.gms'

  scalar p_M /10000/;                 


 $$iftheni.es "%ecoSchemesCapPillar1%" == "true"
  
* --- For eco-schemes, certain crops need to be actived

  selCrops("idleES1_1")          = YES;
  selCrops("idleES1_1_2")        = YES;
  selCrops("idleES1_2_6")        = YES;
  selCrops("flowerStripES1_1")   = YES;
  selCrops("flowerStripES1_1_2") = YES;
  selCrops("flowerStripES1_2_6") = YES;
  $$endif.es
  

Positive variables

$$iftheni.con "%conditionalityCapPillar1%" == "true"
  v_haCropGroups(cropGroups,t,n)          "Ha in different groups of crops"
  v_GAEC7ShareIncrease(t,n)               "Additional maximum share of single crop when catch crops are grown (e.g. between 0% and 5%)"
$$endif.con

$$iftheni.es "%ecoSchemesCapPillar1%" == "true"
  v_esPrem(t,n)                           "Payments for all eco-schemes"
  v_esPremSchemes(esSchemes,t,n)          "Payments for specific eco-schemes" 
$$endif.es
 
  v_sfPrem(t,n)                           "Single farm premium"
  v_sfPremRedi(t,n)                        "Single farm premium for first ha (redistributive support)"



$$iftheni.con "%conditionalityCapPillar1%" == "true"
$$ifi %MIP%==on Binary Variables
   v_triggerFarmChar(farmCharTrigger,t,n)        "Binary triggers for farm characteristics"
   v_triggerConditionality(CAPCondTriggers,t,n)  "Binary triggers for conditonality of CAP 2023"
$$endif.con
   ;

$$iftheni.es "%ecoSchemesCapPillar1%" == "true"
$$ifi %MIP%==off  Positive Variable
$$ifi %MIP%==on  Binary Variables  
  v_triggerES(ESTriggers,*,t,n)
  ;
$$endif.es
 
Equations

$$iftheni.con "%conditionalityCapPillar1%" == "true"

  triggerFarmChar10Ha_(t,n)                     "Provides trigger, 1 if farm is larger than 10 ha"
$$ifi not "%orgTill%"=="off"  triggerFarmCharConv_(t,n) "Provides trigger, 1 if farm is convetional"
  triggerGrassOnArab75Rest50_(t,n)              "Provides trigger, 1 if farm has grass on arable above 75 ha and rest below 50 ha"
  triggerGrassOnArab75Rest50Rest_(t,n)          "Provides trigger, 1 if farm has grass on arable above 75 ha and rest below 50 ha"
  triggerGrassLand75Rest50_(t,n)                "Provides trigger, 1 if farm has permanent grassland above 75 ha and rest below 50 ha"
  triggerGrassLand75Rest50Rest_(t,n)            "Provides trigger, 1 if farm has permanent grassland above 75 ha and rest below 50 ha"
  triggerGrassOnArab75_(t,n)                    "Provides trigger, 1 if farm has grass on arable above 75 ha"
  triggerGrassLand75_(t,n)                      "Provides trigger, 1 if farm has permanent grassland above 75 ha"
  
  GAEC6soilCover_(t,n)                          "GAEC 6 which ensures soil cover during winter"
  haCropGroups_(cropGroups,t,n)                 "Grouping of crops in line with GAEC regulations"
  GAEC7RotationShareIncrease_(t,n)              "GAEC 7, increase of maximum crop shares depending on catch crop cultivation"
  GAEC7Rotation_(cropGroups,t,n)                "GAEC 7, ensures crop rotation, reflected in maximum crop shares"
  GAEC8SetAside_(t,n)                           "GAEC 8, obligatory set-aside"
  sumTrigger_(t,n)                              "Summarizes all binary triggers for fullfilling conditionality"

$$endif.con

$$iftheni.es "%ecoSchemesCapPillar1%" == "true"

  ES1aAdditionalSetAside1_(t,n)                 "Eco-scheme 1, additional set-aside exactly 1%"
  ES1aAdditionalSetAside1a_(t,n)                "Eco-scheme 1, additional set-aside exactly 1%, only possible when conditionality is fullfilled"
  ES1aAdditionalSetAside1_2_(t,n)               "Eco-scheme 1, additional set-aside of 1% to 2%, only possible when conditionality is fullfilled"
  ES1aAdditionalSetAside2_6_(t,n)               "Eco-scheme 1, additional set-aside of 2% to 6%, only possible when conditionality is fullfilled"
  ES1payment_(t,n)                              "Eco-scheme 1, payment for additional set-aside"

  ES2DivRotMaxShare_(crops,t,n)                 "Eco-scheme 2, diverse rotation requires maximum share of crops"
  ES2DivRotMaxShareSum_(t,n)                    "Eco-scheme 2, summarizes  crop specifc triggers for maximum share"
  ES2DivRotMinShareSim_(crops,t,n)              "Eco-scheme 2, ensures minimum share of crops for simulation and counting"
  ES2DivRotCountCrops_(cropcount,t,n)           "Eco-scheme 2, counts number of crops above thesholds"
  ES2DivRotCountCropsRestrict_(t,n)             "Eco-scheme 2, ensures that sufficient crops are present"
  ES2DivRotMinShareLeg_(crops,t,n)              "Eco-scheme 2, ensures minimum share of crops in line with regulation"
  ES2DivRotMinShareLegSum_(t,n)                 "Eco-scheme 2, summarizes  crop specifc triggers for minimum share"
  ES2DivRotMaxShareGroup_(cropGroupES2,t,n)     "Eco-scheme 2, diverse rotation requires maximum share of crop groups"
  ES2DivRotMinShareGroup_(cropGroupES2,t,n)     "Eco-scheme 2, diverse rotation requires minimum share of crop groups"
  ES2DivRotShareGroupSum_(t,n)                  "Eco-scheme 2, summarizes triggers of crop groups"
  ES2DivRotSumTrig_(t,n)                        "Eco-scheme 2, summarizing all triggers for diverse rotation"
  ES2payment_(t,n)                              "Eco-scheme 2, payment for diverse crop rotation"

  esPrem_(t,n)                                  "All payments for eco-schemes"

$$endif.es

  sfPremFarm_(t,n)                             "Single farm premium, link to hasFarm variable"
  sfPremFarm1_(t,n)                            "Single farm premium, link to croppedLand variable"
  sfPremFarm2_(t,n)                            "Single farm premium, link to conditoinality"
  sfPremFarmRedi_(t,n)                         "Additional payments for first ha, CAP income redistribution"


    ;
$$iftheni.con "%conditionalityCapPillar1%" == "true"

**************************************************************************
* --- CONDITIONALITY (Good agricultural and environmental condition - GAEC)
**************************************************************************
* --- Requirements that need to be met to receive direct payments. Only restritions of relevance for FarmDyn reflected.    

* --- Certain requirements depend on farm characteristics, e.g. farm size. Binary triggers are included
*     to make them only binding if certain fam characteristics are present. Genererally, binary trigger becomes
*     1, if farm characteristic is not met wich allows farmers to not follow measure.

* --- If farms above 10 ha, trigger becomes 1, measures need to be followed for direct payments.

      triggerFarmChar10Ha_(t_n(tCur(t),%nCur%)) ..
      
         sum((plot_landType(plot,"arab"),sys) $ p_plotSize(plot),v_croppedPlotLand(plot,sys,t,%nCur%))
               - (v_triggerFarmChar("10ha",tCur,%nCur%) * p_M) =l= 10;

* --- If farm is conventional and not organic, trigger becomes 1
* --- [Note] not tested as organic farming is currently not working

$$iftheni.organic not "%orgTill%"=="off"

      triggerFarmCharConv_(t_n(tCur(t),%nCur%)) ..           
              v_org(tCur,%nCur%) =g= 1 
                      - (v_triggerFarmChar("organicFarm",tCur,%nCur%) * p_M) ; 

$$endif.organic

* --- If on arable land grassland, set-aside, legumes or their combination is above 75%
*     and the rest of the is below 50 ha, then trigger can be 0.

*[To do] check if really only grass on arable land is covered, seems to be permanent grassland
*[To do] summarize crop groups like legumes, set-aside into set and load it here (needs to be done for KTBL and )

      triggerGrassOnArab75Rest50_(t_n(tCur(t),%nCur%)) ..
        
         sum(c_p_t_i(curCrops(grassCrops),plot,till,intens),
                 v_cropHa(grassCrops,plot,till,intens,tCur,%nCur%)) =g=
                    sum((plot,sys) $ p_plotSize(plot),v_croppedPlotLand(plot,sys,t,%nCur%)) * 0.75       
                             - v_triggerFarmChar("GrassOnArab75Rest50",tCur,%nCur%) * p_M  ;
              
        triggerGrassOnArab75Rest50Rest_(t_n(tCur(t),%nCur%)) ..

         sum((plot,sys) $ p_plotSize(plot),v_croppedPlotLand(plot,sys,t,%nCur%))
           - sum(c_p_t_i(curCrops(grassCrops),plot,till,intens), v_cropHa(grassCrops,plot,till,intens,tCur,%nCur%))
                - (v_triggerFarmChar("GrassOnArab75Rest50",tCur,%nCur%) * p_M) =l= 50
                      ;

* --- If 75% of farm land is permanent grassland/other grass crops and the rest of the farm land is below 50 ha,
*     the trigger can be 0. 

      triggerGrassLand75Rest50_(t_n(tCur(t),%nCur%)) ..
* [To do] check if all relevant grass crops (permenaten + arable) are covered
         sum(c_p_t_i(curCrops(grassCrops),plot,till,intens),
                 v_cropHa(grassCrops,plot,till,intens,tCur,%nCur%) ) =g=
                    sum((plot,sys) $ p_plotSize(plot),v_croppedPlotLand(plot,sys,t,%nCur%)) * 0.75       
                             - v_triggerFarmChar("GrassLand75Rest50",tCur,%nCur%) * p_M  ;
 
     triggerGrassLand75Rest50Rest_(t_n(tCur(t),%nCur%)) ..

    sum((plot,sys) $ p_plotSize(plot),v_croppedPlotLand(plot,sys,t,%nCur%))
           - sum(c_p_t_i(curCrops(grassCrops),plot,till,intens), v_cropHa(grassCrops,plot,till,intens,tCur,%nCur%))
                - (v_triggerFarmChar("GrassLand75Rest50",tCur,%nCur%) * p_M) =l= 50
                      ;

* --- If on arable land grassland, set-aside, legumes or their combination is above 75%, the trigger can be 0.
*     No limitation on other arable land.

   triggerGrassOnArab75_(t_n(tCur(t),%nCur%)) ..
        
          sum(c_p_t_i(curCrops(grassCrops),plot,till,intens),
                 v_cropHa(grassCrops,plot,till,intens,tCur,%nCur%)) =g=
                    sum((plot,sys) $ p_plotSize(plot),v_croppedPlotLand(plot,sys,t,%nCur%)) * 0.75       
                             - v_triggerFarmChar("GrassOnArab75",tCur,%nCur%) * p_M  ;

* --- If 75% of farm land is permanent grassland/other grass crops the trigger can be 0.   
*     No limitations on other arable land.

      triggerGrassLand75_(t_n(tCur(t),%nCur%)) ..
* [To do] check if all relevant grass crops (permenaten + arable) are covered
         sum(c_p_t_i(curCrops(grassCrops),plot,till,intens),
                 v_cropHa(grassCrops,plot,till,intens,tCur,%nCur%) ) =g=
                    sum((plot,sys) $ p_plotSize(plot),v_croppedPlotLand(plot,sys,t,%nCur%)) * 0.75       
                             - v_triggerFarmChar("GrassLand75",tCur,%nCur%) * p_M  ;

* --- GAEC 6 Minimum soil cover in winter

* --- On at least 80% of arable land there must be soil covered between 15.11 and 15.1 by...
*     winter crops, catch crops, stubble idle after grain legumes and cereals (maize, to soil cultivaton),
*     mulch from harvest (no soil cultivation)

  GAEC6soilCover_(t_n(tCur,nCur))  ..

* --- List all crops of relevance

* --- Conceptual: vorstellen der  Früchte in Selbstfolge, dann gleicht es sich durch durchschnittliche
*     Betrachtung aus

*    -- Winter crops

     sum( c_p_t_i(winterCrops,plot,till,intens), v_cropHa( winterCrops,plot,till,intens,tCur,%nCur%) )

*    -- Catch crops

  +   sum( c_p_t_i(catchcrops,plot,till,intens), v_cropHa(catchcrops,plot,till,intens,tCur,%nCur%) )

* --- [to do] introduce exceptions
*    -- Sommerung: Stoppel Brache nach Körnerleg. und Getreide inkl. Mais (link to tillage)
*    -- Sommerung: Mulchende, nicht wendende BB (Grubber, Scheibenegge)
*    -- Ausnahmen: schwere Böden, Mindestbodenbedeckung nur bis 1.10
*    -- Ausnahmen: frühe Sommerung (Aussat vor 31.3 bei Sommregetr. ohne Mais, Leguminosen, Kartoffeln, Ackergras)
*       Mindestbodenbedeckung bis 15.11

* --- [to do] exceptions depending on farm characteristics?


                =g=   p_nArabLand *   p_cap23Restrictions("GAEC6soilCover_Minimum")  *  v_triggerConditionality("soilCover",tCur,nCur)
                                     ;

* --- GAEC 7 Crop rotation on arable land

*     Regulation refers to plot specific changes, FarmDyn refelcts the resulting maximum crop shares. Please see
*     CAP data file for corresponding calculation.

* --- Sum up crop hectares to group  crops (e.g. group maize for CCM, MaizSil etc.) as crops are 
*     summarized for regulation.

      haCropGroups_(cropGroups,t_n(tCur(t),%nCur%))
                     $ ( sum(c_p_t_i(curCrops(crops),plot,till,intens) $ (plot_landType(plot,"arab")
                          $ p_cropGroups_to_crops(cropGroups,crops)
                          ),1) )
                                 ..

         v_haCropGroups(cropGroups,t,%nCur%)
             =e= sum((c_p_t_i(curCrops(crops),plot,till,intens))
                      $ (p_cropGroups_to_crops(cropGroups,crops) $ plot_landType(plot,"arab"))
                      
                          ,
                         v_cropHa(crops,plot,till,intens,t,%nCur%)) ;

* --- Depending on catch crops calculation, the maximum share of a crop can increase. 
*     CC share is calculated and transfers into a possible % increase of the maximum crop shares.
*     Put upper limit of value to reflect that the increase is limited and additonal catch crops do not increase the maximum crop shares.  

     GAEC7RotationShareIncrease_(t_n(tCur,nCur))  ..

          v_GAEC7ShareIncrease(tCur,nCur) =l=
                     (  sum( c_p_t_i(catchcrops,plot,till,intens), v_cropHa( catchcrops,plot,till,intens,tCur,%nCur%) )
                                  / (p_nArabLand)  ) 
                                         * p_cap23Restrictions("GAEC7rotationCropShareMax_CCcropShareTransfer")                               
                                                  ;

          v_GAEC7ShareIncrease.up(tCur,nCur) = p_cap23Restrictions("GAEC7rotationCropShareMax_CCAdd") ;                               

* --- Different crop groups are not allowed to exceed ceratin share of land, certain crop groups are excluded.
*     Here, v_GAEC7ShareIncrease(tCur,nCur) reflects the higher allowed share when catch crops are grown and is e.g. for Germany
*     betwenn 0% and 5%.
*     Binary trigger depending on farm characteristics become 1, if farm e.g exceeds 10 ha, refelcting that the regulation
*     does not apply for certain farms.
*     [to do] - [NOTE] groups may need redefinition for KTBL data

   GAEC7Rotation_(cropGroups,t_n(tCur,nCur))
     $ (sum(c_p_t_i(curCrops(crops),plot,till,intens) $ (plot_landType(plot,"arab")      
         $ p_cropGroups_to_crops(cropGroups,crops)),1)
          $ (not cropGroupsExceptionGAEC7(cropGroups))
              )..
 
                v_haCropGroups(cropGroups,tCur,%nCur%)

                     =l=     p_nArabLand *  ( p_cap23Restrictions("GAEC7rotationCropShareMax")  + v_GAEC7ShareIncrease(tCur,nCur) )

* --- Trigger is 0 if requirement not fullfilled - then no direct payments

                                               +  (  (1 -  v_triggerConditionality("rotation",tCur,nCur)) * p_M)  

* --- Trigger is 0 if certain farm characteristics are not fullfilled - then not binding restriction

                                               +  ( (1 - v_triggerFarmChar("10ha",tCur,%nCur%))                * p_M)                               
         $$ifi not "%orgTill%"=="off"          +  ( (1 - v_triggerFarmChar("organicFarm",tCur,%nCur%))         * p_M)
                                               +  ( (1-  v_triggerFarmChar("GrassOnArab75Rest50",tCur,%nCur%))  * p_M) 
                                               +  ( (1-  v_triggerFarmChar("GrassLand75Rest50",tCur,%nCur%))    * p_M)
                                     ;  

* --- GAEC 8: Obligatory set-aside

*[to do] are there factors for landscape elements?

  GAEC8SetAside_(t_n(tCur,nCur))  ..

    sum( c_p_t_i("idle",plot,till,intens), v_cropHa("idle",plot,till,intens,tCur,%nCur%) )
                         
                               + p_landscapeElements

                 =g=     p_nArabLand *  p_cap23Restrictions("GAEC8SetAside_Minimum") 

* --- Trigger is 0 if requirement not fullfilled - then no direct payments
                 
                            -  ( (1 - v_triggerConditionality("setAside",tCur,nCur)) * p_M )

* --- Trigger is 0 if certain farm characteristics are not fullfilled - then not binding restriction

                             -  ( (1 - v_triggerFarmChar("10ha",tCur,%nCur%))         * p_M)                               
                             -  ( (1 - v_triggerFarmChar("GrassOnArab75",tCur,%nCur%)) * p_M)
                             -  ( (1 - v_triggerFarmChar("GrassLand75",tCur,%nCur%))   * p_M)
                                        ;


* --- Sumarizes all trigger of conditonallity to one. Summarizing trigger can only be 1, if all other triggers equal 1.

  sumTrigger_(t_n(tCur,nCur)) ..

    v_triggerConditionality("sumTrigger",tCur,nCur) * 3  =l=      v_triggerConditionality("setAside",tCur,nCur)
                                                               +  v_triggerConditionality("rotation",tCur,nCur)
                                                               +  v_triggerConditionality("soilCover",tCur,nCur)
                                                          ;
$$endif.con

**************************************************************************
* ---  SINGLE FARM PAYMENT (DIRECT PAYMENTS - Einkommensgrundstützung)
**************************************************************************

* --- Single farm premium conditional on having a farm

  sfPremFarm_(t_n(tCur(t),nCur))  ..

    v_sfPrem(t,nCur) =L= v_hasBranch("cap",t,%nCur%)
                             * sum(plot_lt_soil(plot,landType,soil) $ v_totPlotLand.up(plot,t,nCur),
                                     v_totPlotLand.up(plot,t,nCur) * p_sfPrem(landType,soil,tCur));

* ---  Single farm premium calculation depending on cultivated land

  sfPremFarm1_(t_n(tCur(t),nCur))  ..

     v_sfPrem(t,nCur) =L= sum((landType,soil),
                                    v_croppedLand(landType,soil,t,%nCur%) * p_sfPrem(landType,soil,tCur));

* --- Single farm premium depending on conditonality

  sfPremFarm2_(t_n(tCur(t),nCur))  ..

     v_sfPrem(t,nCur) =L= sum(plot_lt_soil(plot,landType,soil),
                                v_totPlotLand.up(plot,t,nCur) * p_sfPrem(landType,soil,tCur))

                                 $$iftheni.con "%conditionalityCapPillar1%" == "true"

                                            * v_triggerConditionality("sumTrigger",tCur,nCur)

                                  $$endif.con
                                  ;

* --- Redistribution of direct payment: Additional payments are made for the first ha (Umverteilungseinkommensstützung für Nachhaltigkeit).
*     Also only payed if condionality is fullfilled (then trigger is 1).

   sfPremFarmRedi_(t_n(tCur(t),nCur))  ..
       
       v_sfPremRedi(t,nCur)   =e= (  (p_totalLand * p_sfPremRed("0_40",t))                       $ (p_totalLand < 40)
       
                                 + (40 * p_sfPremRed("0_40",t) +  (p_totalLand - 40) *  p_sfPremRed("40_60",t))  
                                                          $ ( (p_totalLand > 40) and (p_totalLand < 60)) 

                                 + ( 40 * p_sfPremRed("0_40",t) +  20 * p_sfPremRed("40_60",t))  $ (p_totalLand > 60)   )
                     
                                  $$iftheni.con "%conditionalityCapPillar1%" == "true"

                                            * v_triggerConditionality("sumTrigger",tCur,nCur)

                                  $$endif.con
                                                ;
  


$$iftheni.es "%ecoSchemesCapPillar1%" == "true"

**************************************************************************
* --- ECO-SCHEMES (Good agricultural and environmental condition - GAEC)
**************************************************************************
*
* --- Additional optional annual measures, financed by CAP pillar 1 and largely
*     identical in all federal states. Only possible, if conditionality is fullfilled.

* --- ES 1 ADDITIONAL SET-ASIDE

* --- Payments for additioinal set-aside, also flower strips/areas or old gras possible, payments are 
*     higher for first % of additional set-aside. Only possible if conditionality is fullfilled. The different payments
*     are reflected by different crops. No restriction introduced to make the model to grow the first % of crops first (e.g. IdleES1_1),
*     as this will be ensured by higher payments.

* --- [TO DO] add furhter crops (e.g. old gras), update crop data on idle and strips

* --- ES1: First stept of additional set-aside has to meet exact 1% of arable land, binary trigger used. Trigger is 1, if exactly 1%
*     of land is used as set-aside

 ES1aAdditionalSetAside1_(t_n(tCur,nCur))  ..

    sum( c_p_t_i("idleES1_1",plot,till,intens), v_cropHa("idleES1_1",plot,till,intens,tCur,%nCur%) ) 
          +  sum( c_p_t_i("flowerStripES1_1",plot,till,intens), v_cropHa("flowerStripES1_1",plot,till,intens,tCur,%nCur%) ) 

                 =e=   p_nArabLand *    p_cap23ecoSchemesRequirm("ES1additionalSetAside","1per")
                        *  v_triggerES("ES1_1per","",tCur,nCur) ;

* --- ES1: Equation to ensure that eco-scheme is only used when conditionality is met

 ES1aAdditionalSetAside1a_(t_n(tCur,nCur))  ..

    sum( c_p_t_i("idleES1_1",plot,till,intens), v_cropHa("idleES1_1",plot,till,intens,tCur,%nCur%) ) 
         +  sum( c_p_t_i("flowerStripES1_1",plot,till,intens), v_cropHa("flowerStripES1_1",plot,till,intens,tCur,%nCur%) ) 

                 =l=   p_nArabLand *   p_cap23ecoSchemesRequirm("ES1additionalSetAside","1per")
                    $$ifi %conditionalityCapPillar1% == "true"     *  v_triggerConditionality("sumTrigger",tCur,nCur)
                     ;   

* --- ES1: Equation which restricts the amount of set-aside to 1-2% of arable land, depending
*     on having conditionality fullfilled

   ES1aAdditionalSetAside1_2_(t_n(tCur,nCur))  ..

     sum( c_p_t_i("idleES1_1_2",plot,till,intens), v_cropHa("idleES1_1_2",plot,till,intens,tCur,%nCur%) ) 
           +   sum( c_p_t_i("flowerStripES1_1_2",plot,till,intens), v_cropHa("flowerStripES1_1_2",plot,till,intens,tCur,%nCur%) ) 
              
                 =l=   p_nArabLand *    p_cap23ecoSchemesRequirm("ES1additionalSetAside","1_2per")  
                     $$ifi %conditionalityCapPillar1% == "true"     *  v_triggerConditionality("sumTrigger",tCur,nCur) 
                          ;

* --- ES1: Equation which restricts the amount of set-aside to 2-6% of arable land, depending
*     on having conditionality fullfilledled

   ES1aAdditionalSetAside2_6_(t_n(tCur,nCur))  ..

     sum( c_p_t_i("idleES1_2_6",plot,till,intens), v_cropHa("idleES1_2_6",plot,till,intens,tCur,%nCur%) ) 
           +   sum( c_p_t_i("flowerStripES1_2_6",plot,till,intens), v_cropHa("flowerStripES1_2_6",plot,till,intens,tCur,%nCur%) ) 
          
               =l=   p_nArabLand *   p_cap23ecoSchemesRequirm("ES1additionalSetAside","2_6per")
                 $$ifi %conditionalityCapPillar1% == "true"     *  v_triggerConditionality("sumTrigger",tCur,nCur) 
                             ;

* --- ES1: Payments for eco-scheme 1                             

   ES1payment_(t_n(tCur,nCur))..

    v_esPremSchemes("ES1additionalSetAside",tCur,nCur) =e= 

       sum( c_p_t_i(ES1crops,plot,till,intens), v_cropHa(ES1crops,plot,till,intens,tCur,%nCur%)  
        
                        * p_esPayment("ES1additionalSetAside",ES1crops)  ) ;

* --- ES2 DIVERSE CROP ROTATION

* --- The diverse crop rotation scheme consists of several requirements which need to be fullfilled. 

* --- Please note that the representation in FarmDyn is not fully reflect the possibilities to fullfill the eco-schemes as
*     (1) Farms which have more than the required number of crops (e.g. more than 5) do not have to meet the minimum amount
*     of area for all crops (e.g. 10 ha) but can also combine crops (e.g. 1x6 ha & 1x4 ha). This is reflected in FarmDyn by
*     having minimum crop shares of 5%, excluding combinations with very small areas of one crop.
*     (2) Only crop roations which up to 10 crops are reflected. However, higher number of crops are possible and are handeled
*     as if 10 crops were present.

* --- ES2 - Maximum share: Ensures that crops do not exceed certain share of arable land. If they do, trigger for specific crop
*     must be zero. If they are below the maximum share, trigger can also be 1.

  ES2DivRotMaxShare_(curCrops(arabCrops),t_n(tCur,nCur)) $ ( (not sameas(arabCrops,"idle")) 
                                                         $ (not ES1crops(arabCrops))
                                                         $ (not catchcrops(arabCrops)) 
                                                           )..

        sum( c_p_t_i(arabcrops,plot,till,intens), v_cropHa(arabcrops,plot,till,intens,tCur,%nCur%))
             -  (1 - v_triggerES("ES2CropsMax",arabcrops,tCur,nCur)) * p_M  
                        =l=  p_nArabLand * p_cap23ecoSchemesRequirm("ES2diverseCropRotation","MaxRotShare") ;

* --- ES2 - Maximum share: Transfer crop specific triggers into single, crop independet trigger. Summarizing trigger can be 1, if non of the crop specifc
*     triggers are 0, i.d. all crops stay below the allowed maximum.

  ES2DivRotMaxShareSum_(t_n(tCur,nCur)) ..

    sum(curcrops(arabCrops) $  ( (not sameas(arabCrops,"idle"))  $ (not ES1crops(arabCrops)) $ (not catchcrops(arabCrops))  ),
                          (1 - v_triggerES("ES2CropsMax",arabcrops,tCur,nCur))  )
                                       -   ( 1 - v_triggerES("ES2CropsMaxSum","",tCur,nCur)) * p_M
                                                      =l= 0 ;

* --- ES2 - Minimum share of crops for simulation. Equations ensures that all crops accounted for the diverse rotation are above a minimum threshold. This threshold 
*     is below the legal limit to allow also combinations of crops (e.g. 2 x 5 ha) when more than the required amount of crops is present. Equation also used
*     to count the number of crops. Trigger becomes 1 if crop is above certan threshold.


  ES2DivRotMinShareSim_(curCrops(arabCrops),t_n(tCur,nCur))
                                              $ ( (not sameas(arabCrops,"idle")) $  (not ES1crops(arabCrops))   $ (not catchcrops(arabCrops)) )..

            sum(c_p_t_i(arabcrops,plot,till,intens), v_cropHa(arabcrops,plot,till,intens,tCur,%nCur%))
                      +   (1 - v_triggerES("ES2CropsMinSim",arabcrops,tCur,nCur)) * p_M  
                               =g= p_nArabLand *  0.05      ;




* --- ES2 - Crop counting: Trigger becomes 1, if certain amount of crops are present. v_triggerES("ES2CropsMinSim",arabCrops,tCur,nCur) counts the crops over 5% are,
*     trigger v_triggerES("ES2CropCount",cropcount,..)  becomes 1 if certain amount of crops are present, e.g. 5 crops present, v_triggerES("ES2CropCount","1",..)
*     to  v_triggerES("ES2CropCount","5",...) is 1.

    ES2DivRotCountCrops_(cropcount,t_n(tCur,nCur))
                                             ..
  
                     sum (curCrops(arabCrops) $ ( (not sameas(arabCrops,"idle")) $  (not ES1crops(arabCrops))   $ (not catchcrops(arabCrops)) )
                                                   , v_triggerES("ES2CropsMinSim",arabCrops,tCur,nCur) ) +

                                     (1 - v_triggerES("ES2CropCount",cropcount,tCur,nCur) ) * p_M

                                        =g=  p_number(cropcount)  
                      ;

* --- ES2 - Crop counting: Summarizing crop counting in one trigger, which can be 1 if more crops then required are present.
  
   ES2DivRotCountCropsRestrict_(t_n(tCur,nCur)) .. 
    
             sum ( cropcount, v_triggerES("ES2CropCount",cropcount,tCur,nCur) )  + 
                             (1 - v_triggerES("ES2CropsMinSimSumCount","",tCur,nCur)) * p_nArabLand 
                               =g= p_cap23ecoSchemesRequirm("ES2diverseCropRotation","CropNumbers")  ;

* --- ES2 - Minimum share of crops from legislation: Crops need to be present with a minimum share (e.g. all crops 10% when 5 crops) given by legislation.
*     Trigger becomes 1 for all crops, which are present in sufficient land.

  ES2DivRotMinShareLeg_(curCrops(arabCrops),t_n(tCur,nCur))
                                              $ ( (not sameas(arabCrops,"idle")) $  (not ES1crops(arabCrops))   $ (not catchcrops(arabCrops)) )..

            sum(c_p_t_i(arabcrops,plot,till,intens), v_cropHa(arabcrops,plot,till,intens,tCur,%nCur%))
                      +   (1 - v_triggerES("ES2CropsMinRestr",arabcrops,tCur,nCur)) * p_M  
                               =g= p_nArabLand *  p_cap23ecoSchemesRequirm("ES2diverseCropRotation","MinRotShare")       ;

* --- ES2 - Minimum share of crops from legislation: This equation sums all crops above the required minimum land share and  
*     ensures that enough crops from legislation do so. The required amount of crops exceeding the required amount varies with the number of crops
*     as crops can be summarized when more then the required area is present. Their minimum amount is ensured by the equation ES2DivRotMinShareSim_.
*     The sumarizing tigger v_triggerES("ES2CropsMinRestrSum",...) can be 1, if sufficient crops exceed the minimum threshold


 ES2DivRotMinShareLegSum_(t_n(tCur,nCur)) .. 
                                                            
      sum (curcrops(arabcrops) $ ( (not sameas(arabCrops,"idle")) $  (not ES1crops(arabCrops))  $ (not catchcrops(arabCrops)) ),
               v_triggerES("ES2CropsMinRestr",arabcrops,tCur,nCur) ) 
                        +  (1 - v_triggerES("ES2CropsMinRestrSum","",tCur,nCur))  * p_nArabLand    
                                =g=  5 -  ( sum ( cropcount, v_triggerES("ES2CropCount",cropcount,tCur,nCur) )  - 5) ;


* --- ES2 - Maximum share of crop groups (e.g. cereals maximum 2/3). Trigger must be 0, if farms exceed maximum share for specific
*     crop group, otherwise it can also be 1.

* -- [to do] check for groups and introduce more generic structure in line with KTB

  ES2DivRotMaxShareGroup_(cropGroupES2,t_n(tCur,nCur)) $ p_DivRotGrouRestrMax(cropGroupES2) ..

    sum (c_p_t_i(crops,plot,till,intens) $ cropGroupES2_crops(cropGroupES2,crops), v_cropHa(crops,plot,till,intens,tCur,%nCur%) )

                      -   (1 - v_triggerES("ES2ShareGroup",cropGroupES2,tCur,nCur) ) * p_nArabLand

                                  =l= p_nArabLand * p_DivRotGrouRestrMax(cropGroupES2);

* --- ES2 - Minimum share of crop groups (e.g. minimum legumes of 10%). Trigger must be 0, if farms does not meet minimum share for specific
*     crop group, otherwise it can also be 1.

  ES2DivRotMinShareGroup_(cropGroupES2,t_n(tCur,nCur)) $ p_DivRotGrouRestrMin(cropGroupES2) ..

    sum (c_p_t_i(crops,plot,till,intens) $ cropGroupES2_crops(cropGroupES2,crops), v_cropHa(crops,plot,till,intens,tCur,%nCur%) )

                      +   (1 - v_triggerES("ES2ShareGroup",cropGroupES2,tCur,nCur) ) * p_nArabLand

                                  =g= p_nArabLand * p_DivRotGrouRestrMin(cropGroupES2);

* --- ES2 - Crop group restrions: Transfer crop group specific triggers into single, crop independet trigger. Summarizing trigger can be 1, if all 
*     crop specifc triggers are 1. p_nArabland is included instead of random large number.

  ES2DivRotShareGroupSum_(t_n(tCur,nCur)) ..

    sum( cropGroupES2,  (1 - v_triggerES("ES2ShareGroup",cropGroupES2,tCur,nCur)) )   
                                 
                       -   ( 1 - v_triggerES("ES2ShareGroupSum","",tCur,nCur)) * p_nArabland
                  
                                   =l= 0 ;


* --- ES2: Summarizing all triggers for diverse crop rotation, include also trigger from conditonality to make sure
*     that diverse crop rotation is only used when conditonlity is met. Summarizing trigger can only be 1, if all other
*     triggers are 1, too. Construction also works if condionality is switched off.


  ES2DivRotSumTrig_(t_n(tCur,nCur)) ..

    v_triggerES("ES2Sum","",tCur,nCur) * ( 4  
           $$ifi %conditionalityCapPillar1% == "true"   + 1
                                          )
                                                       =l=    v_triggerES("ES2CropsMaxSum","",tCur,nCur)
                                                            + v_triggerES("ES2CropsMinSimSumCount","",tCur,nCur)
                                                            + v_triggerES("ES2ShareGroupSum","",tCur,nCur)
                                                            + v_triggerES("ES2CropsMinRestrSum","",tCur,nCur)
         $$ifi %conditionalityCapPillar1% == "true"         + v_triggerConditionality("sumTrigger",tCur,nCur) 
                                                                    
                                                                  ;

* --- ES2: Calculation of payment                              

* --- [to do] Check if payment is made for all land or exlcuding ES1 or set-aside etc. Than exclude it via parameter as it will only be in place
*     when conditionallity is fullfilled (p_totalland *0.1)

   ES2payment_(t_n(tCur,nCur))..

    v_esPremSchemes("ES2diverseCropRotation",tCur,nCur) =e= 

                  p_nArabLand  *  p_esPayment("ES2diverseCropRotation","payment")  
                  
                                 *   v_triggerES("ES2Sum","",tCur,nCur)      
                                ;

* --- Summarizes all payments for eco-schemes

  esPrem_(t_n(tCur,nCur))  ..

    v_esPrem(tCur,nCur) =e= sum(esSchemes, v_esPremSchemes(esSchemes,tCur,nCur) );


$$endif.es


model m_policy_CAP
        /
$$iftheni.con "%conditionalityCapPillar1%" == "true"
        
        triggerFarmChar10Ha_ 
 $$ifi not "%orgTill%"=="off"  triggerFarmCharConv_
        triggerGrassOnArab75Rest50_
        triggerGrassOnArab75Rest50Rest_
        triggerGrassLand75Rest50_
        triggerGrassLand75Rest50Rest_
        triggerGrassOnArab75_
        triggerGrassLand75_
        
        GAEC6soilCover_
        haCropGroups_
        GAEC7RotationShareIncrease_
        GAEC7Rotation_
        GAEC8SetAside_
        sumTrigger_
$$endif.con
  
$$iftheni.es "%ecoSchemesCapPillar1%" == "true"
        ES1aAdditionalSetAside1_
        ES1aAdditionalSetAside1a_
        ES1aAdditionalSetAside1_2_
        ES1aAdditionalSetAside2_6_
        ES1payment_
        
        ES2DivRotMaxShare_
        ES2DivRotMaxShareSum_
        ES2DivRotMinShareSim_
        ES2DivRotCountCrops_
        ES2DivRotMinShareLeg_
        ES2DivRotCountCropsRestrict_
        ES2DivRotMinShareLegSum_
        ES2DivRotMaxShareGroup_
        ES2DivRotMinShareGroup_
        ES2DivRotShareGroupSum_
        ES2DivRotSumTrig_
        ES2payment_
        
        esPrem_
$$endif.es

        sfPremFarm_
        sfPremFarm1_
        sfPremFarm2_
        sfPremFarmRedi_

        /;
