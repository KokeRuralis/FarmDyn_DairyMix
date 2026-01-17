********************************************************************************
$ontext

   FarmDyn project

   GAMS file : Emissions_DE.GMS

   @purpose  : Emissions factors for on farm emissions
   @author   :
   @date     : 27.11.19
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy :

$offtext
********************************************************************************
$$iftheni.h %herd% == true
* Haenel et al. (2018) p. 140 Table 4.22, p.145, p. 155, p.168, p.214, p.194 IPCC p.10.30 tab.10.12 values in %
   parameters p_Ym(*,*) " CH4 conversion factor for enteric fermentation"
           / "fatHerd".""  0.46
             "sows".""     0.71/ ;
$$endif.h

$$iftheni.manure %manure% ==true
* Haenel et al. (2018) p.108 and p. 185. Assumption. Biogas behaves like pigslurry
   parameter p_BO(manChain) "Maximum methane producing capacity"
         /LiquidPig            0.3
          LiquidCattle         0.23
          LightLiquidCattle    0
          SolidCattle          0.23
          LiquidBiogas         0.3
          LiquidImport         0.3 /;

* Haenel et al. (2018) p.108 and p. 185. Assumption. Biogas behaves like pigslurry
  table p_MCF(manStorage,manChain) " methane conversion factors for each manure management system, 0.17  means 17%"

                    LiquidPig   LiquidCattle    LightLiquidCattle   SolidCattle  LiquidBiogas  LiquidImport
        storsub       0.25          0.17              0                 0.17            0.25        0.25
        stornocov     0.15          0.1               0                 0.17            0.25        0.25
        storstraw     0.25          0.17              0                 0.17            0.25        0.25
        storfoil      0.25          0.17              0                 0.17            0.25        0.25
;

* KTBL-Schrift 502 p.2
  parameter p_avDmMan(manChain) "average dry matter content of cattle manure, 0.11 means 11%"
       /LiquidPig               0.054
        LiquidCattle            0.091
        LightLiquidCattle       0.0
        SolidCattle             0.25
        LiquidBiogas            0.06
        LiquidImport            0.054 /;

* KTBL-Schrift 502 p.2
  parameter p_oTSMan(manChain) "share of volatile solids(organische Trockensubstanz) as share of total dry matter"
      /LiquidPig               0.74
       LiquidCattle            0.8
       LightLiquidCattle       0.0
       SolidCattle             0.85
       LiquidBiogas            0.72
       LiquidImport            0.74 /;

* IPCC 2006 p.10.41
  parameter p_densM "denisty of methane in kg/m3";
      p_densM = 0.67;

$$iftheni.dh %cattle% == true
*Haenel et al. (2018), p. 108
  parameter p_MCFPast  "methane conversion factor for cattle manure excreted on pastures, 0.01 means 1% of VS excretion"
           /0.01/;

*--- Cattle, partial emission factor for NH3-N from housing (related to TAN) in kg kg-1
*     Haenel et al. (2018), p. 108
    p_EFSta("NH3","SolidCattle")        = 0.197;
    p_EFSta("NH3","LiquidCattle")       = 0.197;
    p_EFSta("NH3","LightLiquidCattle")  = 0.197;

*--- Cattle, partial emission factor for NH3-N from storage (related to TAN) in kg kg-1
*     Haenel et al. (2018), p. 109
    p_EFSto("NH3","SolidCattle")        = 0.15;
    p_EFSto("NH3","LiquidCattle")       = 0.15;
    p_EFSto("NH3","LightLiquidCattle")  = 0.15;

*--- Cattle, partial emission factors for direct N2O-N from housing and storage applied to total N in system in kg kg-1
*     Haenel et al. (2018) p. 110
    p_EFStaSto("N2O","SolidCattle")        =   0.01 ;
    p_EFStaSto("N2O","LightLiquidCattle")  =   0.005;
    p_EFStaSto("N2O","LiquidCattle")       =   0.005;

*--- Stable and Storage: NO losses  (Haenel et al. (2018) p. 54)
    p_EFStaSto("NOx",manChain)    =   0.1 * p_EFStaSto("N2O",manChain);

*--- Stable and Storage: N2 losses (Haenel et al. (2018) p. 54)
    p_EFStaSto("N2",manChain)     =   3  * p_EFStaSto("N2O",manChain);

*--- Pasture: NH3 losses (Haenel et al. (2018) p.137 /EMEP(2013): 3B , pp. 27)
    p_EFpasture("NH3")   =   0.1 ;

*--- Pasture: N2O direct losses (Haenel et al. (2018) p. 332; IPCC (2006) 11.11, table 11.1)
    p_EFpasture("N2O")   =   0.02 ;

*--- Pasture: NO  losses (Haenel et al. (2018) p. 332, STEHFEST UND BOUWMAN (2006)
    p_EFpasture("NOx")   =   0.012;

*--- Pasture: N2  losses ( R�semann et al. 2015, pp. 324) (depreciated?)
    p_EFpasture("N2")    =   0.14;

$$endif.dh

$$iftheni.pig %pigherd% == true

*  --- Stable: NH3 losses (R�semann et al. 2015 pp. 180)

   $$ifi "%farmBranchSows%"        == "on"      p_EFSta("NH3","liquidPig")       =  0.34;
   $$ifi "%farmBranchfattners%"    == "on"      p_EFSta("NH3","liquidPig")       =  0.3 ;

*  --- Storage: NH3 losses (Haenel et al. (2018) p.187)
   p_EFSto("NH3","liquidPig")       =  0.105;

*  --- Stable and Storage: N2O losses (Haenel et al. 2015 pp. 188)
   p_EFStaSto("N2O","liquidPig")    =  0.005 ;

*  --- Stable and Storage: NO losses  (Haenel et al. 2015 pp. 188)
   p_EFStaSto("NOx","liquidPig")    = 0.1 *  p_EFStaSto("N2O","liquidPig") ;

*  --- Stable and Storage: N2 losses (Haenel et al. 2015 pp. 188)
   p_EFStaSto("N2","liquidPig")     = 3 * p_EFStaSto("N2O","liquidPig")  ;

$endif.pig

$$iftheni.herd not %herd%==true

*   --- Stable: NH3 losses  (R�semann et al. 2015 pp. 47, 10, 103)
    p_EFSta("NH3",manChain)       = 0.197;

*   --- Storage: NH3 losses (R�semann et al. 2015 pp. 47, 10, 103)
    p_EFSto("NH3",manChain)       = 0.105;

*   --- Stable and Storage: N2O losses (R�semann et al. 2015, pp. 104)
    p_EFStaSto("N2O",manChain)    =   0.005 ;

*   --- Stable and Storage: NO losses  (R�semann et al. 2015, pp. 104)
    p_EFStaSto("NOx",manChain)    =   0.1 * p_EFStaSto("N2O",manChain);

*   --- Stable and Storage: N2 losses (R�semann et al. 2015, pp. 104)
    p_EFStaSto("N2",manChain)     =   3  * p_EFStaSto("N2O",manChain);
$$endif.herd


*
* --- Factors to calculate NH3 loss from application, enters equations on fertilizing and environmental accounting
*
*     Assumptions for slurry that in months where no crops are grown, manure is incorporated in 8 h for spreading and tail hose, except for FO 2017 which
*     prescribes incorporation of 4 hours
*

  $$iftheni.dh %cattle% == true

*     --- NH3-N emission factors for application of slurry and digested manure (related to TAN) in kg kg-1  Haenel et al. (2018), pp. 111

      p_EFapplMan(grasscrops(crops),manType,"applSpreadCattle","NTAN",m) $ manApplicType_manType("applSpreadCattle",manType) = 0.6  ;
      p_EFapplMan(grasscrops(crops),manType,"applTailhCattle","NTAN",m)  $ manApplicType_manType("applTailhCattle",manType)  = 0.54 ;
      p_EFapplMan(grasscrops(crops),manType,"applInjecCattle","NTAN",m)  $ manApplicType_manType("applInjecCattle",manType)  = 0.24 ;
      p_EFapplMan(grasscrops(crops),manType,"applTShoeCattle","NTAN",m)  $ manApplicType_manType("applTShoeCattle",manType)  = 0.36 ;

      p_EFapplMan(arablecrops(crops),manType,"applInjecCattle","NTAN",m) $ manApplicType_manType("applInjecCattle",manType)   = 0.24 ;
      p_EFapplMan(arablecrops(crops),manType,"applTShoeCattle","NTAN",m) $ manApplicType_manType("applTShoeCattle",manType)   = 0.36 ;

      p_EFapplMan(arablecrops(crops),manType,"applSpreadCattle","NTAN",m) $ ( sum(sys, monthGrowthCrops(crops,sys,m)) $ manApplicType_manType("applSpreadCattle",manType))  = 0.5  ;
      p_EFapplMan(arablecrops(crops),manType,"applTailhCattle","NTAN",m)  $ (sum(sys, monthGrowthCrops(crops,sys,m)) $ manApplicType_manType("applTailhCattle",manType))   = 0.46 ;

      p_EFapplMan(arablecrops(crops),manType,"applSpreadCattle","NTAN",m) $ (sum(sys, (not monthGrowthCrops(crops,sys,m)))$ manApplicType_manType("applSpreadCattle",manType)) = 0.40 ;
      p_EFapplMan(arablecrops(crops),manType,"applTailhCattle","NTAN",m)  $ (sum(sys, (not monthGrowthCrops(crops,sys,m)))$ manApplicType_manType("applTailhCattle",manType))  = 0.24 ;

*     --- NH3 losses from solid manure application Haenel et al. (2018) p.112

      p_EFapplMan(arablecrops(crops),manType,"applSolidSpread","NTAN",m) $ manApplicType_manType("applSolidSpread",manType)  = 0.9 ;
      p_EFapplMan(grasscrops(crops),manType,"applSolidSpread","NTAN",m)  $ manApplicType_manType("applSolidSpread",manType)  = 0.9 ;

*     --- NH3 losses liquid manure application Haenel et al. (2018) p.111
      p_EFapplMan(grasscrops(crops),manType,"applSpreadLightCattle","NTAN",m) $ manApplicType_manType("applSpreadLightCattle",manType) = 0.2  ;
      p_EFapplMan(grasscrops(crops),manType,"applTailhLightCattle","NTAN",m)  $ manApplicType_manType("applTailhLightCattle",manType)  = 0.14 ;
      p_EFapplMan(grasscrops(crops),manType,"applInjecLightCattle","NTAN",m)  $ manApplicType_manType("applInjecLightCattle",manType)  = 0.04 ;
      p_EFapplMan(grasscrops(crops),manType,"applTShoeLightCattle","NTAN",m)  $ manApplicType_manType("applTShoeLightCattle",manType)  = 0.08 ;
      p_EFapplMan(arablecrops(crops),manType,"applSpreadLightCattle","NTAN",m)$ manApplicType_manType("applSpreadLightCattle",manType) = 0.2  ;
      p_EFapplMan(arablecrops(crops),manType,"applTailhLightCattle","NTAN",m) $ manApplicType_manType("applTailhLightCattle",manType)  = 0.18 ;
      p_EFapplMan(arablecrops(crops),manType,"applInjecLightCattle","NTAN",m) $ manApplicType_manType("applInjecLightCattle",manType)  = 0.04 ;
      p_EFapplMan(arablecrops(crops),manType,"applTShoeLightCattle","NTAN",m) $ manApplicType_manType("applTShoeLightCattle",manType)  = 0.08 ;

  $$endif.dh


*  --- NH3 losses pig slurry application Haenel et al. (2018) p.189

  $$iftheni.ph %pigherd% == true

      p_EFapplMan(grasscrops(crops),manType,"applSpreadPig","NTAN",m)  $ manApplicType_manType("applSpreadPig",manType)  = 0.3  ;
      p_EFapplMan(grasscrops(crops),manType,"applTailhPig","NTAN",m)   $ manApplicType_manType("applTailhPig",manType)   = 0.21 ;
      p_EFapplMan(grasscrops(crops),manType,"applInjecPig","NTAN",m)   $ manApplicType_manType("applInjecPig",manType)   = 0.06 ;
      p_EFapplMan(grasscrops(crops),manType,"applTShoePig","NTAN",m)   $ manApplicType_manType("applTShoePig",manType)   = 0.12 ;

      p_EFapplMan(arablecrops(crops),manType,"applInjecPig","NTAN",m)  $ manApplicType_manType("applInjecPig",manType)   = 0.06 ;
      p_EFapplMan(arablecrops(crops),manType,"applTShoePig","NTAN",m)  $ manApplicType_manType("applTShoePig",manType)   = 0.12 ;

      p_EFapplMan(arablecrops(crops),manType,"applSpreadPig","NTAN",m) $ (sum(sys, monthGrowthCrops(crops,sys,m)) $ manApplicType_manType("applSpreadPig",manType)) = 0.25 ;
      p_EFapplMan(arablecrops(crops),manType,"applTailhPig","NTAN",m)  $ (sum(sys, monthGrowthCrops(crops,sys,m)) $ manApplicType_manType("applTailhPig",manType))  = 0.175;

      p_EFapplMan(arablecrops(crops),manType,"applSpreadPig","NTAN",m) $ (sum(sys, (not monthGrowthCrops(crops,sys,m)))$ manApplicType_manType("applSpreadPig",manType)) = 0.13 ;
      p_EFapplMan(arablecrops(crops),manType,"applTailhPig","NTAN",m)  $ (sum(sys, (not monthGrowthCrops(crops,sys,m)))$ manApplicType_manType("applTailhPig",manType))  = 0.0925;

  $$endif.ph

*  --- NH3 losses biogas digestate application Haenel et al. (2018) p. 64 (p.111 same as cattle slurry)

  $$iftheni.biogas %biogas% == true

     p_EFapplMan(grasscrops(crops),manType,"applSpreadBiogas","NTAN",m) $ manApplicType_manType("applSpreadBiogas",manType)  = 0.6  ;
     p_EFapplMan(grasscrops(crops),manType,"applTailhBiogas","NTAN",m)  $ manApplicType_manType("applTailhBiogas",manType)   = 0.54 ;
     p_EFapplMan(grasscrops(crops),manType,"applInjecBiogas","NTAN",m)  $ manApplicType_manType("applInjecBiogas",manType)   = 0.24 ;
     p_EFapplMan(grasscrops(crops),manType,"applTShoeBiogas","NTAN",m)  $ manApplicType_manType("applTShoeBiogas",manType)   = 0.36 ;

     p_EFapplMan(arablecrops(crops),manType,"applInjecBiogas","NTAN",m) $ manApplicType_manType("applInjecBiogas",manType)   = 0.24 ;
     p_EFapplMan(arablecrops(crops),manType,"applTShoeBiogas","NTAN",m) $ manApplicType_manType("applTShoeBiogas",manType)   = 0.36 ;

     p_EFapplMan(arablecrops(crops),manType,"applSpreadBiogas","NTAN",m) $ ( sum(sys, monthGrowthCrops(crops,sys,m)) $ manApplicType_manType("applSpreadBiogas",manType)) =  0.5  ;
     p_EFapplMan(arablecrops(crops),manType,"applTailhBiogas","NTAN",m) $ ( sum(sys, monthGrowthCrops(crops,sys,m)) $ manApplicType_manType("applTailhBiogas",manType))   =  0.46 ;

     p_EFapplMan(arablecrops(crops),manType,"applSpreadBiogas","NTAN",m) $ (sum(sys, (not monthGrowthCrops(crops,sys,m)))$ manApplicType_manType("applSpreadBiogas",manType)) =  0.40  ;
     p_EFapplMan(arablecrops(crops),manType,"applTailhBiogas","NTAN",m) $ (sum(sys, (not monthGrowthCrops(crops,sys,m)))$ manApplicType_manType("applTailhBiogas",manType))   =  0.24  ;

  $$endif.biogas

*  --- NH3 losses imported slurry application Haenel et al. (2018) p.189 (same as pig slurry)

  $$iftheni.import "%AllowManureImport%" == "true"

     p_EFapplMan(grasscrops(crops),manType,"applSpreadImport","NTAN",m) $ manApplicType_manType("applSpreadImport",manType)  = 0.3  ;
     p_EFapplMan(grasscrops(crops),manType,"applTailhImport","NTAN",m)  $ manApplicType_manType("applTailhImport",manType)   = 0.21 ;
     p_EFapplMan(grasscrops(crops),manType,"applInjecImport","NTAN",m)  $ manApplicType_manType("applInjecImport",manType)   = 0.06 ;
     p_EFapplMan(grasscrops(crops),manType,"applTShoeImport","NTAN",m)  $ manApplicType_manType("applTShoeImport",manType)   = 0.12 ;

     p_EFapplMan(arablecrops(crops),manType,"applInjecImport","NTAN",m)  $ manApplicType_manType("applInjecImport",manType)  = 0.06 ;
     p_EFapplMan(arablecrops(crops),manType,"applInjecImport","NTAN",m)  $ manApplicType_manType("applInjecImport",manType)  = 0.12 ;

     p_EFapplMan(arablecrops(crops),manType,"applSpreadImport","NTAN",m) $ ( sum(sys, monthGrowthCrops(crops,sys,m)) $ manApplicType_manType("applSpreadImport",manType)) = 0.25 ;
     p_EFapplMan(arablecrops(crops),manType,"applTailhImport","NTAN",m)  $ ( sum(sys, monthGrowthCrops(crops,sys,m)) $ manApplicType_manType("applTailhImport",manType))   = 0.175;

     p_EFapplMan(arablecrops(crops),manType,"applSpreadImport","NTAN",m)   $ (sum(sys, (not monthGrowthCrops(crops,sys,m)))$ manApplicType_manType("applSpreadImport",manType)) = 0.13 ;
     p_EFapplMan(arablecrops(crops),manType,"applTailhImport","NTAN",m)    $ (sum(sys, (not monthGrowthCrops(crops,sys,m))))$ manApplicType_manType("applTailhImport",manType))  = 0.0925;

  $$endif.import

* --- p_EFapplMan has to be 1 for Norg and P

     p_EFapplMan(crops,manType,manApplicType,nut2,m)
         $ ( (not sameas (nut2,"NTAN")) $  manApplicType_manType(manApplicType,manType) ) = 0 ;

$endif.manure

*
* --- NH3 losses from min fertilizer application, Haenel et al. (2018) p.325. Orginal emission factor is in kg Nh3 not NH3-N, therefore conversion by 14/17

     p_EFApplMinNH3("AHL") = 0.098  * (14/17) ;
     p_EFApplMinNH3("ASS") = 0.0082 * (14/17) ;

* --- N2O from fertilizer application IPCC (2006) 11.11, Haenel et al. (2018) p.326, Stehfest and Bouwman(2006)
*    N2 Roesemann et al. 2015, pp. 316-317
     p_EFApplMin("N2O")  = 0.01 ;
     p_EFApplMin("NOx")  = 0.012;
     p_EFApplMin("N2")   = 0.07 ;

*--  indirect N2O losses IPCC(2006)-11.24, Table 11.3. ( Haenel et al. (2018) , p. 56)
   p_EFN2Oind    =   0.01;

*--  indirect N2O losses from leached N ( Haenel et al. (2018) , p. 365 and IPCC (2006) Table 11.24 table 11.3)
   p_EFN2OindLeach    =   0.0075;


*  --- CO2 emission from the application of lime IPCC (2006) 11.27
*      100/56 for consideration of CaO in CaCO3 (assumption is that liming is done with limestone only) and 44/12 to transform from CO2-C to CO2 weight
*      times 1000 to change from t/t to kg/t (only for limestone) 0,5 is the cao share of total weight
   p_EFlime("lime") = 0.12 * (100/56) * 44/12 * 1000 * 0.5;
*   p_EFlime("KAS")  = 0.12  * (0.128/0.27) * p_nutInSynt("KAS","N") * 44/12 ;

*  --- Table of input data for calculation of N2O emissions from crop residues
*       assumption maizcorn is same as CCM wheatccm is wheat DÜNGEVERORDNUNG(2007, Anlage 1, Tabelle 1), IPCC(2006)-11.17

   Table p_cropResi(crops,resiEle)
*                     ha/ha                 kg/kg              kg/kg   kg/(kg FM)  kg/kg    kg (kg DM)-1
                     duration   freqHarv   DMyield   DMresi   aboveRat   aboveN   belowRat   belowN
   winterwheat          1          1          0.86     0.86      0.8      0.005     0.23      0.009
   summercere           1          1          0.86     0.86      0.8      0.005     0.28      0.009
   WheatGPS             1          1          0.86     0.86      0.8      0.005     0.23      0.009
   WinterBarley         1          1          0.86     0.86      0.7      0.005     0.22      0.014
   MaizCorn             1          1          0.86     0.86      1        0.009     0.22      0.007
   MaizCCM              1          1          0.86     0.86      1        0.009     0.22      0.007
   MaizSil              1          1          0.28     0.28      0        0.0038    0.22      0.007
   WinterRape           1          1          0.91     0.86      1.7      0.007     0.22      0.01
   Sugarbeet            1          1          0.23     0.18      0.7      0.004     0.2       0.014
   Potatoes             1          1          0.22     0.15      0.2      0.002     0.2       0.014
   Summerbeans          1          1          0.86     0.86      1        0.015     0.4       0.022
   Summerpeas           1          1          0.86     0.86      1        0.015     0.4       0.022
*   rye                 1          1          0.86     0.86      0.9      0.005     0.22      0.011
*   summerbarley        1          1          0.86     0.86      0.8      0.005     0.22      0.014
*   oat                 1          1          0.86     0.86      1.1      0.005     0.25      0.008
*   triticale           1          1          0.86     0.86      0.9      0.005     0.22      0.009
*   otherpulses         1          1          0.86     0.86      1        0.015     0.4       0.022
*   fodderbeet          1          1          0.12     0.16      0.4      0.0025    0.2       0.014
*   clover              0.33       0.33       0.2      0.2       0.3      0.0052    0.8       0.016
    alfalfa             1          1          0.2      0.2       0.3      0.006     0.4       0.019
*   arablegrass         0.4        0.33       0.2      0.2       0.3      0.0048    0.8       0.012
*   permanentgrass      0.1        0.33       0.2      0.2       0.3      0.005     0.8       0.012

   ;
   p_cropResi(grassCrops,"duration")$(not sameas(grassCrops,"idlegras")) = 0.1   ;
   p_cropResi(grassCrops,"DMyield") $(not sameas(grassCrops,"idlegras")) = 0.2   ;
   p_cropResi(grassCrops,"DMresi")  $(not sameas(grassCrops,"idlegras")) = 0.2   ;
   p_cropResi(grassCrops,"aboveRat")$(not sameas(grassCrops,"idlegras")) = 0.3   ;
   p_cropResi(grassCrops,"aboveN")  $(not sameas(grassCrops,"idlegras")) = 0.005 ;
   p_cropResi(grassCrops,"belowRat")$(not sameas(grassCrops,"idlegras")) = 0.8   ;
   p_cropResi(grassCrops,"belowN")  $(not sameas(grassCrops,"idlegras")) = 0.012 ;

***********************************************************************************
* --- Parameters fpor calculation of P losses (SALCA Phophor; Prasuhn 2006)
***********************************************************************************

* --- Average soil loss per year in kg per ha
   p_erosion = 3;

* --- share of eroded soil reaching surface waters
   p_lossfactor = 0.2;

* --- P content of the eroded soil in kg P per t
   p_PContSoil = 0.950;

* --- P accumaulation in eroded soil
   p_PAccuSoil = 1.86;

* --- Average amount of P lost htrough leaching
   p_PLossLeach("grass")    = 0.06;
   p_PLossLeach("arable")   = 0.07;
   p_PLossLeach("idle")     = 0.05;
   p_PLossLeach("idleGras") = 0.05;

* --- Correction factor for P leaching for soil types
   p_soilFactleach = 1;

* --- Correction factor for P content classes
   p_PSoilClass = 1;

* --- P fertilization factor
   p_PLossFert("low")    = (1.2-1)/(80-0);
   p_PLossFert("medium") = (1.4-1)/(80-0);
   p_PLossFert("high")   = (1.7-1)/(80-0);

* --- Average amount of P lost through run off
   p_PLossRun("grass")     =0.25;
   p_PLossRun("arable")    =0.175;
   p_PLossRun("idle")      =0.1;
   p_PLossRun("idleGrass") =0.1;

* --- Correction factor for P leaching for soil types
   p_soilFactRun = 1;

* --- Correction factor for P leaching for slope of fields
   p_slopeFactor = 1;

***********************************************************************************
* --- Parameters for N leachign losses (SACLA NITRAT; Richner 2016)
***********************************************************************************
*  ---  Leaching factor for fertilization from Richner (2014) p.20
  table p_EfLeachFert(m,crops)
               WinterWheat  SummerCere  WinterRape   MaizSil  WinterBarley  Potatoes  Sugarbeet  MaizCorn  MaizCCM  Summerpeas  Summerbeans  WheatGPS
      JAN         0.5          1         0.2           1         0.5           1         1         1         1         1           1           0.5
      FEB         0.3          0.5       0.1           1         0.3           1         1         1         1         1           1           0.3
      MAR         0.1          0.3       0             1         0.1           0.5       0.5       1         1         0.5         0.5         0.1
      APR         0            0.1       0             0.8       0             0.3       0.3       0.8       0.8       0.3         0.3         0
      MAY         0            0         0             0.7       0             0         0         0.7       0.7       0           0           0
      JUN         0            0         0             0         0             0         0         0         0         0           0           0
      JUL         1            0         1             0         1             0         0         0         0         0           0           1
      AUG         1            1         0.8           0         1             0         0         0         0         1           1           1
      SEP         1            1         0             0         1             0         0         0         0         1           1           1
      OCT         1            1         0             0         1             1         1         0         0         1           1           1
      NOV         1            1         0.2           1         1             1         1         1         1         1           1           1
      DEC         1            1         0.2           1         1             1         1         1         1         1           1           1
;
*  ---  Lea1hing factor for fertilization on cut grasland from personal communication with Nemecek(Agroscope)
    p_EfLeachFert("JAN",gras) =   0.2;
    p_EfLeachFert("FEB",gras) $(sum((grasOutputs,m),p_grasAttr(gras,grasOutputs,m))>6)  =   0.1;
    p_EfLeachFert("FEB",gras) $(sum((grasOutputs,m),p_grasAttr(gras,grasOutputs,m))<=6) =   0.2;
    p_EfLeachFert("NOV",gras) $(sum((grasOutputs,m),p_grasAttr(gras,grasOutputs,m))>6)  =   0.1;
    p_EfLeachFert("NOV",gras) $(sum((grasOutputs,m),p_grasAttr(gras,grasOutputs,m))<=6) =   0.2;
    p_EfLeachFert("DEC",gras) =   0.2;


*  ---  Leaching from mineralization from Richner (2014) p.12
  parameter p_LeachNorm(m)
     /JAN   0
      FEB   0
      MAR   5.8
      APR   9.1
      MAY  11.6
      JUN  14.9
      JUL  17.4
      AUG  20.7
      SEP  23.2
      OCT  11.6
      NOV   5.8
      DEC   0/;


*  ---  Extra mineralization from month with intense cultivation in kg N per ha; Richner (2014) p.19
  parameter p_CfNLeachTill(m)
  / JAN          0
    FEB          0
    MAR          4
    APR          6
    MAY          8
    JUN         10
    JUL         12
    AUG         17
    SEP         15
    OCT          8
    NOV          4
    DEC          0/;

*  ---  correction factor for reduced mineralization under grassland Richner (2014)
   parameter p_CfNLeachGrass(crops);
     p_CfNLeachGrass(grassCrops) $(sum((grasOutputs,m),p_grasAttr(grassCrops,grasOutputs,m))<=6) = 2.24 * 12;
     p_CfNLeachGrass(grassCrops) $(sum((grasOutputs,m),p_grasAttr(grassCrops,grasOutputs,m))>6)  = 1.72 * 12;
     p_CfNLeachGrass(grassCrops) $(sum((grasOutputs,m),p_grasAttr(grassCrops,grasOutputs,m))>10)  = 1.2 * 12;

*  --- leaching factor for grazing Richner (2014)

   parameter p_leachPast(m)
      /JAN    0.078
       FEB    0.069
       MAR    0.069
       APR    0.051
       MAY    0.051
       JUN    0.051
       JUL    0.051
       AUG    0.051
       SEP    0.051
       OCT    0.069
       NOV    0.078
       DEC    0.078/;


**********************************************************************************
* Data for derivation of humus balance
**********************************************************************************


*  ---  Humus degradation through crop cultivation LFL Exceltool nach VDLUFA (2014)

   parameter p_humCrop(crops)
        /WinterWheat               400
         SummerCere                400
         WinterRape                400
         MaizSil                   800
         WinterBarley              400
         Potatoes                 1000
         Sugarbeet                1300
         MaizCorn                  800
         MaizCCM                   800
         Summerpeas               -160
         Summerbeans              -160
         WheatGPS                  400
         idle                     -180
         set.catchCrops           -100
        /;
*  ---  Effect of crop residues on humus LFL Exceltool nach VDLUFA (2014)

   parameter p_resiInc(crops)
       /WinterWheat                  7
        SummerCere                   7
        WinterRape                   7
        WinterBarley                 7
        Sugarbeet                    1.3
        MaizCorn                     7
        MaizCCM                      7
        set.catchCrops               0.8
       /;

*  ---  Humus factor of organic fertilizers LFL Exceltool nach VDLUFA (2014)
    parameter p_humfact(ManApplicType)
       /applSpreadPig         5
        applTailhPig          5
        applInjecPig          5
        applTShoePig          5
        applSpreadCattle     11
        applTailhCattle      11
        applInjecCattle      11
        applTShoeCattle      11
        applSolidSpread      34
        applSpreadBiogas      8
        applTailhBiogas       8
        applInjecBiogas       8
        applTShoeBiogas       8
        applSpreadImport      5
        applTailhImport       5
        applInjecImport       5
        applTShoeImport       4
       /;

********************************************************************************
*Particulate matter formation calculation
********************************************************************************

* --- Particulate matter emissions from stable stage in kg emission per year and animal Haenel et al. (2018) p.139,157,165,170,175,197,205,217,365
*TSP:  Total suspended matter
*Pm2,5 and PM10: Particulate matter emission
   $$iftheni.h %herd% ==true

     Table p_EFpmfHerds(herds,feedregime,manchain,emissions)
                                                     TSP        PM10      PM25
     $$iftheni.cat %cattle% == true
       cows.          noGraz.    solidCattle         0.94       0.43      0.28
       cows.          noGraz.    liquidCattle        1.81       0.83      0.54
       mCalvsRais.    noGraz.    solidCattle         0.35       0.16      0.1
       fCalvsRais.    noGraz.    solidCattle         0.35       0.16      0.1
* for calves Haenel et al. 2018 do not report emission factors for slurry based system so same factor is used
       mCalvsRais.    noGraz.    liquidCattle        0.35       0.16      0.1
       fCalvsRais.    noGraz.    liquidCattle        0.35       0.16      0.1
       heifs.         noGraz.    solidCattle         0.52       0.24      0.16
       heifs.         noGraz.    liquidCattle        0.69       0.32      0.21
       bulls.         noGraz.    solidCattle         0.52       0.24      0.16
       bulls.         noGraz.    liquidCattle        0.69       0.32      0.21
       motherCow.     noGraz.    solidCattle         0.52       0.24      0.16
       motherCow.     noGraz.    liquidCattle        0.69       0.32      0.21
     $$endif.cat

     $$iftheni.sows "%farmBranchSows%"        == "on"
       sows.          normfeed.  liquidPig           0.62       0.17      0.01
       youngPiglets.  normfeed.  liquidPig           0.27       0.05      0.002
     $$endif.sows

     $$iftheni.fat "%farmBranchfattners%"    == "on"
       Fattners.      normfeed.  liquidPig           0.3        0.14      0.006
     $$endif.fat
     ;
   $$endif.h

* --- Sets for calculation of particulatematter emissions from cropping (own estimation)
*   --- cultivation operations
          set cultiOperation(operation) /plow,chiselPlow,seedBedCombi,sowMachine,directSowMachine,
                                         circHarrowSow,springTineHarrow,weederLight,weederIntens,
                                         stubble_shallow,stubble_deep,rotaryHarrow,potatoLaying/;
*   --- harvest operations
          set harvestOperation(operation)/combineCere,combineRape,combineMaiz,potatoHarvest,uprootBeets,mowing,chopper/;
*   --- processing (cleaning and drying)
          set dryingOperation(operation)/store_n_dry_8,store_n_dry_4,store_n_dry_beans,
                                         store_n_dry_rape,store_n_dry_corn,grinding/;

* --- Emission factor for particulatematter emission from EMEP (2016) 3.D p.20
* --- cleaning and drying are combined, Grass only for hay making
Parameter p_EFpmfCrops(crops,operation,emissions);

    p_EFpmfCrops(crops,cultiOperation(operation),"PM10")            = 0.25;
    p_EFpmfCrops(crops,cultiOperation(operation),"PM25")            = 0.015;
    p_EFpmfCrops("Winterwheat",harvestOperation(operation),"PM10")  = 0.49;
    p_EFpmfCrops("Winterwheat",dryingOperation(operation),"PM10")   = 0.19 + 0.56;
    p_EFpmfCrops("Winterwheat",harvestOperation(operation),"PM25")  = 0.02;
    p_EFpmfCrops("Winterwheat",dryingOperation(operation),"PM25")   = 0.009 + 0.168;
    p_EFpmfCrops("winterBarley",harvestOperation(operation),"PM10") = 0.41;
    p_EFpmfCrops("winterBarley",dryingOperation(operation),"PM10")  = 0.16 + 0.43;
    p_EFpmfCrops("winterBarley",harvestOperation(operation),"PM25") = 0.016;
    p_EFpmfCrops("winterBarley",dryingOperation(operation),"PM25")  = 0.008 + 0.129;
    p_EFpmfCrops(grasscrops(crops),harvestOperation(operation),"PM10") $(sum(m,p_grasAttr(grassCrops,"hay",m))>0) = 0.25;
    p_EFpmfCrops(grasscrops(crops),harvestOperation(operation),"PM25") $(sum(m,p_grasAttr(grassCrops,"hay",m))>0) = 0.01;

* --- Correction of atomic weight of N emissions (own calculation based on science)

    p_corMass(emissions)=1;
    p_corMass("N2O")    =1.571428571;
    p_corMass("NOx")    =2.142857143;
    p_corMass("N2")     =1;
    p_corMass("NH3")    =1.214285714;
    p_corMass("N2Oind") =1.571428571;
    p_corMass("NO3")    =4.428571429;

********************************************************************************
*  --- Midpoint characterizationfactors according to ReCiPe 2016 hierarchist 100years
********************************************************************************

parameter  p_emCat(emCat,emissions)
/
  GWP     .N2O        298
  GWP     .N2Oind     298
  GWP     .CH4         34
  GWP     .CO2          1
  FEP     .P            1
  MEP     .NO3          0.07
  MEP     .NH3          0.1
  MEP     .NOx          0.04
  ODPinf  .N2O          0.011
  ODPinf  .N2Oind       0.011
  PMFP    .NO3          0.08
  PMFP    .NH3          0.24
  PMFP    .NOx          0.11
  PMFP    .PM25         1
  PMFP    .PM10         1
  POFP    .NOx          1
  POFP    .NO3          0.74
  TAP     .NO3          0.27
  TAP     .NH3          1.96
  TAP     .NOx          0.36
$iftheni.upstream "%upstreamEF%" == "true"
  ALOP    .m2aA_eq      1
  GWP     .CO2_eq       1
  FDP     .oil_eq       1
  FETPinf .FETP_DCB_eq  1
  FEP     .P_eq         1
  HTPinf  .HTP_DCB_eq   1
  IRP_HE  .U235_eq      1
  METPinf .METP_DCB_eq  1
  MEP     .N_eq         1
  MDP     .Fe_eq        1
  NLTP    .m2_eq        1
  ODPinf  .CFC11_eq     1
  PMFP    .PM10_eq      1
* Somehow wrong unit in greendelta software
  POFP    .NMVOC_eq     0.18
  TAP     .SO2_eq       1
  TETPinf .TETP_DCB_eq  1
  ULOP    .m2aU_eq      1
  WDP     .m3_eq        1
$endif.upstream
/;

*
* ---- Calculation of cereal units (Getreideeinheitenschlüssel) based on
*      https://www.bmel-statistik.de/fileadmin/daten/SJT-3120100-2008.pdf
*
*      For now: onyl arable crops
*      No data found for MaizCCM and WheatGPS, therefore selected "sonstige Hauptfutterfrüchte"

     p_cerealUnit("WinterWheat")  = 1.07 ;
     p_cerealUnit("WinterBarley") = 1.00 ;
     p_cerealUnit("SummerCere")   = 1.00 ;
     p_cerealUnit("WinterRape")   = 2.46 ;
     p_cerealUnit("Potatoes")     = 0.22 ;
     p_cerealUnit("Sugarbeet")    = 0.27 ;
     p_cerealUnit("MaizCorn")     = 1.10 ;
     p_cerealUnit("MaizCCM")      = 0.60 ;
     p_cerealUnit("Summerpeas")   = 1.04 ;
     p_cerealUnit("Summerbeans")  = 0.86 ;
     p_cerealUnit("WheatGPS")     = 0.60 ;
     p_cerealUnit("MaizSil")      = 0.18 ;
     p_cerealUnit("Idle")         = 0    ;
     p_cerealUnit("WCresidues")   = 0.10 ;
     p_cerealUnit("WBresidues")   = 0.10 ;
     p_cerealUnit("SCresidues")   = 0.10 ;

* --- Values need checking in relation to units
     p_cerealUnit("milk")         = 0.86 ;
     p_cerealUnit("oldcow")       = 0.10 ;
*     p_cerealUnit("mCalvsSold")   = 0.10 ;
*     p_cerealUnit("fCalvsSold")   = 0.10 ;
