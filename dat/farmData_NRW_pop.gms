********************************************************************************
$ontext

   FarmDyn project

   GAMS file : FARMDATA_NRW_pop.GMS

   @purpose  : Generating gdx for NRW farm population, enables run of
               whole population from GUI

   @author   : Till Kuhn
   @date     : 10.11.20
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy :

$offtext
********************************************************************************

* --- (1) Load excel with farm data in GAMS. This includes the set farmIds with all farms of the population
*         as well as an parameter p_dataPopLoaded with all farm charachteristics provided.

* ---- The code for the excel read GDXXRW has to be changed depending on the loaded data file as follows:
*      - change name and path of file to load
*      - specify which excel sheet as well as  column contians the farm IDs/farm names/...
*        farmIds should be located in first column, plot ID in second column
*      - specify which excel sheet as well as row/column matrix contains the information to load in the parameter
*      - character variables need to be introduced as acronyms if needed, otherwise UNDF
*      - UNDF needs to be allowed when loading parameters

* --- Idea: Load farmIds, plot size, and plot characteristics from Plotfile;

set farmIds;
set plotID;
set plotSize;

parameter p_dataPlotLoaded(farmIds,plotID,*);
parameter p_dataFarmLoaded(farmIds,*);
parameter p_farmData(*,*,*);

acronym on,off,false,true,num,deep_Litter,slatted_floor;

* --- NOTE - if I want to avoid UNDF in file, acronyms must be introduced

* --- USE OF PLOT AND FARM DATA TO CREATE FARM DATA

$ontext
* --- Load farmIds, dset allows for duplicates

   $$call  gdxxrw ..\dat\22_05_19_RR_Sample_QM.xlsx  dset=farmIds  rng=Crops_Sample!A2:A297 rDim =1
   $$gdxIn 22_05_19_RR_Sample_QM.gdx
   $$load  farmIds
   display farmIds ;

* --- Load plotIDs

   $$call  gdxxrw ..\dat\22_05_19_RR_Sample_QM.xlsx  set=plotID  rng=Crops_Sample!B2:B582 rDim =1
   $$gdxIn 22_05_19_RR_Sample_QM.gdx
   $$load  plotID
   display plotID ;

* --- Load parameter p_dataPlotLoaded from excel

   $$onUNDF
     $$call  gdxxrw ..\dat\22_05_19_RR_Sample_QM.xlsx par=p_dataPlotLoaded rng=Crops_Sample!A1:AV297 cDim=1 rDim=2
     $$gdxIn 22_05_19_RR_Sample_QM.gdx
     $$load  p_dataPlotLoaded
   $$offUNDF
     display p_dataPlotLoaded;

* --- Load parameter p_dataFarmLoaded from excel

   $$onUNDF
     $$call  gdxxrw ..\dat\22_05_19_RR_Sample_QM.xlsx par=p_dataFarmLoaded rng=BWA_Sample!A1:AD9 cDim=1 rDim=1
     $$gdxIn 22_05_19_RR_Sample_QM.gdx
     $$load  p_dataFarmLoaded
    $$offUNDF
     display p_dataFarmLoaded;

$offtext

* --- Option to unload all data in gdx and then reload, allows to execute statements above only once
*     and reduces time needed for execution
*
*    execute_unload "..\dat\farmData_temp_store.gdx" p_dataPlotLoaded,p_dataFarmLoaded,plotID,farmIds;
*$ontext
        $$gdxIn farmData_temp_store.gdx
        $$load plotID
        $$load farmIds
        $$onUNDF
        $$load p_dataPlotLoaded
        $$load p_dataFarmLoaded
        $$offUNDF

        display plotID,farmIds,p_dataPlotLoaded,p_dataFarmLoaded;

*$offtext

*
* --- Process loaded data and save all required information in p_dataFarmLoaded
*

* --- Define AKs for all farms

      p_farmData("dummy","global","Aks") = num ;
      p_farmData(farmIds,"global","Aks") = 5 ;

* --- Switch farm branches on depending on present arable land and animal type

      p_farmData("dummy","global","farmBranchArable")    = on ;
      p_farmData("dummy","global","farmBranchDairy")     = on ;
      p_farmData("dummy","global","farmBranchBeef")      = on ;
      p_farmData("dummy","global","farmBranchFattners")  = on ;
*      p_farmData("dummy","global","farmBranchSows")      = on ;

      p_farmData(farmIds,"global","farmBranchArable")  = on ;
      p_farmData(farmIds,"global","farmBranchArable") $ (p_dataFarmLoaded(farmIds,"arableland") = 0)  = off ;

      p_farmData(farmIds,"global","farmBranchDairy")     $ (p_dataFarmLoaded(farmIds,"cows") gt 0)   = on ;
      p_farmData(farmIds,"global","farmBranchBeef")      $ (p_dataFarmLoaded(farmIds,"bulls") gt 0)  = on ;
      p_farmData(farmIds,"global","farmBranchFattners")   $ (p_dataFarmLoaded(farmIds,"pigs") gt 0)   = on ;
*      p_farmData(farmIds,"global","farmBranchSows")       $ (p_dataFarmLoaded(farmIds,"sows") gt 0)   = on ;

* --- NOTE: 470 BWA actually has Bulls and dairy, not reflected in test file, other BWA fit perfect

* --- Key parameters for dairy and moterh cows
*     NOTE define for all farms, see then if it causes problems

     p_farmData("dummy","global","milkYield")       = num ;
     p_farmData("dummy","global","cowPrem")         = num ;
     p_farmData("dummy","global","crossBreeding")   = true ;
     p_farmData("dummy","global","useMaleSexing")   = true ;
     p_farmData("dummy","global","useFemaleSexing") = true ;

     p_farmData(farmIds,"global","milkYield")       = 90 ;
     p_farmData(farmIds,"global","cowPrem")         = eps ;
     p_farmData(farmIds,"global","crossBreeding")   = true ;
     p_farmData(farmIds,"global","useMaleSexing")   = true ;
     p_farmData(farmIds,"global","useFemaleSexing") = true ;

* --- Premiums, the same for all farmBranchSows

     p_farmData("dummy","global","SFB")       = num ;
     p_farmData("dummy","global","orgPrem")   = num ;
     p_farmData(farmIds,"global","SFB")        = 320 ;
     p_farmData(farmIds,"global","orgPrem")    = 215 ;

* --- Aks and work
*    NOTE: not sure if Aks are enough, different way to calculate it?
     p_farmData("dummy","global","Aks")            = num ;
     p_farmData("dummy","global","allForOffFarm")  = true ;
     p_farmData(farmIds,"global","Aks")             = 10 ;
     p_farmData(farmIds,"global","allForOffFarm")  = false ;

* --- Present land

     p_farmData("dummy","global","nArabLand")       = num ;
     p_farmData("dummy","global","nPastLand")       = num ;

     p_farmData(farmIds,"global","nArabLand") = p_dataFarmLoaded(farmIds,"arableLand");
     p_farmData(farmIds,"global","nPastLand") = p_dataFarmLoaded(farmIds,"grassLand");

* --- Herd parameters
*     NOTE: How to deal with nHeifs, not in data, see if required for model

     p_farmData("dummy","global","nCows")       = num ;
*     p_farmData("dummy","global","nHeifs")     = num ;
     p_farmData("dummy","global","nBulls")      = num ;
     p_farmData("dummy","global","nCalves")     = num ;
*     p_farmData("dummy","global","nMotherCows") = num ;
*     p_farmData("dummy","global","nSows")       = num ;
     p_farmData("dummy","global","nFattners")   = num ;

     p_farmData(farmIds,"global","nCows")       =  p_dataFarmLoaded(farmIds,"cows") ;
*     p_farmData(farmIds,"global","nHeifs")     = num ;
     p_farmData(farmIds,"global","nBulls")      = p_dataFarmLoaded(farmIds,"bulls") ;
*     p_farmData(farmIds,"global","nCalves")     =  ;
*     p_farmData(farmIds,"global","nMotherCows") = num ;
*     p_farmData(farmIds,"global","nSows")       =  p_dataFarmLoaded(farmIds,"sows") ;
     p_farmData(farmIds,"global","nFattners")   =  p_dataFarmLoaded(farmIds,"pigs") ;

* --- Stable inventory

     p_farmData("dummy","global","cowStableInv")        = slatted_floor ;
     p_farmData("dummy","global","heifersStableInv")    = slatted_floor ;
     p_farmData("dummy","global","bullsStableInv")      = slatted_floor ;
     p_farmData("dummy","global","calvesStableInv")     = slatted_floor ;
     p_farmData("dummy","global","motherCowStableInv")  = deep_litter ;

     p_farmData(farmIds,"global","cowStableInv")   $ (p_dataFarmLoaded(farmIds,"cows")  gt 0)     = slatted_floor ;
     p_farmData(farmIds,"global","bullsStableInv")   $ (p_dataFarmLoaded(farmIds,"bulls")  gt 0)  = slatted_floor ;

* --- Only crops with yield are put into farm

    p_farmData(farmIds,"yields","winterWheat") = sum ( plotID, p_dataPlotLoaded(farmIds,plotID,"mean_WW")) /
                                                                  p_dataFarmLoaded(farmIds,"plotNumbers") ;

    p_farmData(farmIds,"yields","Potatoes") = sum ( plotID, p_dataPlotLoaded(farmIds,plotID,"mean_pot")) /
                                                                  p_dataFarmLoaded(farmIds,"plotNumbers") ;

    p_farmData(farmIds,"yields","MaizSil") = sum ( plotID, p_dataPlotLoaded(farmIds,plotID,"mean_sm")) /
                                                                  p_dataFarmLoaded(farmIds,"plotNumbers") ;

    p_farmData(farmIds,"yields","Sugarbeet") = sum ( plotID, p_dataPlotLoaded(farmIds,plotID,"mean_sb")) /
                                                                  p_dataFarmLoaded(farmIds,"plotNumbers") ;

*     p_farmData(farmIds,"yields","winterWheat") = sum ( plotID, p_dataPlotLoaded(farmIds,plotID,"mean_tri")) /
*                                                               p_dataFarmLoaded(farmIds,"plotNumbers") ;

     p_farmData(farmIds,"yields","WinterBarley") = sum ( plotID, p_dataPlotLoaded(farmIds,plotID,"mean_wb")) /
                                                                  p_dataFarmLoaded(farmIds,"plotNumbers") ;

     p_farmData(farmIds,"yields","WinterRape")  = sum ( plotID, p_dataPlotLoaded(farmIds,plotID,"mean_wra")) /
                                                                   p_dataFarmLoaded(farmIds,"plotNumbers") ;

     p_farmData(farmIds,"yields","WinterRye") = sum ( plotID, p_dataPlotLoaded(farmIds,plotID,"mean_wrye")) /
                                                                  p_dataFarmLoaded(farmIds,"plotNumbers") ;

     p_farmData(farmIds,"yields","gra1") = 6 ;
     p_farmData(farmIds,"yields","gra2") = 6 ;
     p_farmData(farmIds,"yields","gra3") = 6 ;
     p_farmData(farmIds,"yields","gra4") = 6 ;
     p_farmData(farmIds,"yields","gra5") = 6 ;

     option dispwidth = 15;
     option p_farmData:2:1:1;
     display p_farmData;

* --- Prepare for Python

* --- introduce missing globls (these are set to off / false / zero)

     alias(items,*);
     p_farmData(farmIds,"global",items) $ ( (not  p_farmData(farmIds,"global",items)) $ (p_farmData("dummy","global",items) eq on))   = off;
     p_farmData(farmIds,"global",items) $ ( (not  p_farmData(farmIds,"global",items)) $ (p_farmData("dummy","global",items) eq true)) = false;
     p_farmData(farmIds,"global",items) $ ( (not  p_farmData(farmIds,"global",items)) $ (p_farmData("dummy","global",items) eq num))  = eps;
     p_farmData(farmIds,"global",items) $ ( (not  p_farmData(farmIds,"global",items)) $ (p_farmData("dummy","global",items) eq deep_litter))    = deep_litter;
     p_farmData(farmIds,"global",items) $ ( (not  p_farmData(farmIds,"global",items)) $ (p_farmData("dummy","global",items) eq slatted_floor))  = slatted_floor;

* --- replace the acronyms (not supported by Python API) by manual settings (all negative)

     p_farmData(farmIds,"global",items) $ (  p_farmData(farmIds,"global",items) eq on)            = -1;
     p_farmData(farmIds,"global",items) $ (  p_farmData(farmIds,"global",items) eq off)           = -2;
     p_farmData(farmIds,"global",items) $ (  p_farmData(farmIds,"global",items) eq true)          = -3;
     p_farmData(farmIds,"global",items) $ (  p_farmData(farmIds,"global",items) eq false)         = -4;
     p_farmData(farmIds,"global",items) $ (  p_farmData(farmIds,"global",items) eq deep_litter)   = -5;
     p_farmData(farmIds,"global",items) $ (  p_farmData(farmIds,"global",items) eq slatted_floor) = -6;

    execute_unload "..\dat\farmData_de.gdx" p_farmData,farmIds;
