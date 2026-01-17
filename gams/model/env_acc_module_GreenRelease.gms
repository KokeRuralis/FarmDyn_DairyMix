********************************************************************************
$ontext

   FARMDYN project

   GAMS file : ENV_ACC_MODULE.GMS

   @purpose  : Equations to calculate environmental impact from GreenRelease

   @author   : T.Kuhn, W.Britz
   @date     : 22.07.15
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy : templ.gms

$offtext
********************************************************************************

* --- Define the SETS in relation to the GreenRelease technology

* --- Definition of all plant protection products used in the model

  set pestProd /             BetasanaSC,
                             KezuroSC,
                             GoltixGold,
                             Stemat,
                             Hasten,
                             Debut,
                             HeroldSC,
                             Lentipur700,
                             Boxer,
                             SencorLiquid,
                             Shark,
                             MercuryPro,
                             Mirage,
                             Folpan,
                             Revytrex,
                             Traciafin,
                             Soleil,
                             Kayak,
                             CometWithRevy,
                             RevytrexWithCom,
                             ZorvecEndavia,
                             RivalDuo,
                             Carneol,
                             RevusTop,
                             CarialFlex,
                             RanmanTop,
                             Tanos,
                             Shirlan,
                             CymbalFlow,
                             BanjoForte,
                             Signum,
                             Pirimor,
                             Teppeki,
                             KarateZeon,
                             Coragen,
                             Mospilan,
                             CCC720,
                             Moddus,
                             Prodax,
                             Camposan,
                             Fazor
                                 /;


  set herProd(pestProd)   /  BetasanaSC,
                             KezuroSC,
                             GoltixGold,
                             Stemat,
                             Hasten,
                             Debut,
                             HeroldSC,
                             Lentipur700,
                             Boxer,
                             SencorLiquid,
                             Shark    / ;

   set herGR(pestProd)   /    BetasanaSC,
                              KezuroSC,
                              GoltixGold,
                              Stemat,
                              Debut,
                              SencorLiquid,
                              HeroldSC,
                              Lentipur700,
                              Shark
                         / ;

  set fungProd(pestProd)  /  MercuryPro,
                             Mirage,
                             Folpan,
                             Revytrex,
                             Traciafin,
                             Soleil,
                             Kayak,
                             CometWithRevy,
                             RevytrexWithCom,
                             ZorvecEndavia,
                             RivalDuo,
                             Carneol,
                             RevusTop,
                             CarialFlex,
                             RanmanTop,
                             Tanos,
                             Shirlan,
                             CymbalFlow,
                             BanjoForte,
                             Signum / ;

  set fuConGR(pestProd)       / Carneol,
                               RanmanTop,
                               Shirlan,
                               BanjoForte,
                               Folpan
                              /;

  set fuSysGR(pestProd)     / MercuryPro,
                             ZorvecEndavia,
                             RivalDuo,
                             RevusTop,
                             CarialFlex,
                             Tanos,
                             CymbalFlow,
                             Signum,
                             Mirage,
                             Revytrex,
                             Traciafin,
                             Soleil,
                             Kayak,
                             RevytrexWithCom,
                             CometWithRevy
                            /;

  set InseProd(pestProd)  /  Pirimor,
                             Teppeki,
                             KarateZeon,
                             Coragen,
                             Mospilan
                           / ;

  set InseGR(pestProd)     / Pirimor,
                             Teppeki,
                             KarateZeon,
                             Coragen,
                             Mospilan
                           / ;

  set GrowConProd(pestProd)   / CCC720,
                                Moddus,
                                Prodax,
                                Camposan,
                                Fazor
                              /;

* --- Number of passages

  set passage /1*15/ ;

* --- Different pesticide load indicators

  set pesticideIndi / HL,TL,FL /;

* --- Defintion of PARAMETERS

   Parameter

    p_pestSequ(crops,pestProd,passage)      "Spraying sequence"
    p_pestPrice(pestProd)                   "Price of pesticide product"
    p_GreenReleaseEff                       "Effectiveness of GreenRelease"
    p_GreenReleasePrice                     "Price of GreenRelease"
    p_reducGreenR(crops,pestProd)           "Reduction caused by GreenRelease"
    p_pesticideLoad(pestProd,pesticideIndi) "Different pesticide load indicators "
    ;


* --- Definition of spraying sequences and prices of pesticides

   p_pestSequ("Sugarbeet","BetasanaSC","1")  = 1.5   ;
   p_pestSequ("Sugarbeet","KezuroSC","1")    = 0.9   ;
   p_pestSequ("Sugarbeet","GoltixGold","1")  = 0.9   ;
   p_pestSequ("Sugarbeet","Stemat","1")      = 0.5   ;
   p_pestSequ("Sugarbeet","Hasten","1")      = 0.8   ;
   p_pestSequ("Sugarbeet","Debut","1")       = 0.17  ;
   p_pestSequ("Sugarbeet","BetasanaSC","2")  = 1.5   ;
   p_pestSequ("Sugarbeet","KezuroSC","2")    = 0.9   ;
   p_pestSequ("Sugarbeet","GoltixGold","2")  = 0.9   ;
   p_pestSequ("Sugarbeet","Stemat","2")      = 0.5   ;
   p_pestSequ("Sugarbeet","Hasten","2")      = 0.8   ;
   p_pestSequ("Sugarbeet","Debut","2")       = 0.21 ;
   p_pestSequ("Sugarbeet","Pirimor","3")     = 0.3   ;
   p_pestSequ("Sugarbeet","BetasanaSC","4")  = 1.5   ;
   p_pestSequ("Sugarbeet","KezuroSC","4")    = 0.9   ;
   p_pestSequ("Sugarbeet","GoltixGold","4")  = 0.9   ;
   p_pestSequ("Sugarbeet","Stemat","4")      = 0.5   ;
   p_pestSequ("Sugarbeet","Hasten","4")      = 0.8   ;
   p_pestSequ("Sugarbeet","Debut","4")       = 0.21 ;
   p_pestSequ("Sugarbeet","Teppeki","5")     = 0.14  ;
   p_pestSequ("Sugarbeet","MercuryPro","6")  = 1.0   ;

   p_pestSequ("Potatoes","Boxer","1")          =  4.0 ;
   p_pestSequ("Potatoes","SencorLiquid","1")   =  0.4 ;
   p_pestSequ("Potatoes","ZorvecEndavia","2")  =  0.4 ;
   p_pestSequ("Potatoes","RivalDuo","3")       =  2.0 ;
   p_pestSequ("Potatoes","Carneol","3")        =  0.4 ;
   p_pestSequ("Potatoes","RevusTop","4")       =  0.6 ;
   p_pestSequ("Potatoes","Coragen","4")        =  0.06 ;
   p_pestSequ("Potatoes","CarialFlex","5")     =  0.6 ;
   p_pestSequ("Potatoes","RanmanTop","5")      =  0.5 ;
   p_pestSequ("Potatoes","Tanos","6")          =  0.7 ;
   p_pestSequ("Potatoes","Shirlan","6")        =  0.4 ;
   p_pestSequ("Potatoes","RanmanTop","7")      =  0.5 ;
   p_pestSequ("Potatoes","CymbalFlow","7")     =  0.5 ;
   p_pestSequ("Potatoes","Fazor","8")          =  5 ;
   p_pestSequ("Potatoes","RevusTop","9")       =  0.6 ;
   p_pestSequ("Potatoes","Mospilan","9")       =  0.25 ;
   p_pestSequ("Potatoes","Shirlan","10")       =  0.4 ;
   p_pestSequ("Potatoes","CymbalFlow","10")    =  0.5 ;
   p_pestSequ("Potatoes","BanjoForte","11")    =  1 ;
   p_pestSequ("Potatoes","Signum","11")        =  0.25;
   p_pestSequ("Potatoes","RanmanTop","12")     =  0.5 ;
   p_pestSequ("Potatoes","Shirlan","13")       =  0.4 ;
   p_pestSequ("Potatoes","Shark","13")         =  1 ;

   p_pestSequ("WinterWheat","HeroldSC","1")    =  0.4  ;
   p_pestSequ("WinterWheat","Lentipur700","1") =  1.25 ;
   p_pestSequ("WinterWheat","CCC720","2")      =  1.0  ;
   p_pestSequ("WinterWheat","Mirage","3")      =  1.1  ;
   p_pestSequ("WinterWheat","Folpan","3")      =  1.5  ;
   p_pestSequ("WinterWheat","CCC720","3")      =  0.3  ;
   p_pestSequ("WinterWheat","Moddus","3")      =  0.15 ;
   p_pestSequ("WinterWheat","Revytrex","4")    =  1.5  ;
   p_pestSequ("WinterWheat","Traciafin","5")   =  0.6  ;
   p_pestSequ("WinterWheat","Soleil","5")       =  0.75 ;

   p_pestSequ("WinterBarley","HeroldSC","1")        =  0.4  ;
   p_pestSequ("WinterBarley","Lentipur700","1")     =  1.25 ;
   p_pestSequ("WinterBarley","KarateZeon","2")      =  0.075 ;
   p_pestSequ("WinterBarley","Kayak","3")           =  1.25 ;
   p_pestSequ("WinterBarley","Prodax","3")          =  0.5 ;
   p_pestSequ("WinterBarley","RevytrexWithCom","4") =  1.5 ;
   p_pestSequ("WinterBarley","CometWithRevy","4")   =  0.5 ;
   p_pestSequ("WinterBarley","Camposan","5")        =  0.4 ;

* --- Prices of pesticide products

   p_pestPrice("BetasanaSC")  =     9.2 ;
   p_pestPrice("KezuroSC")    =     30.36 ;
   p_pestPrice("GoltixGold")  =     18.8 ;
   p_pestPrice("Stemat")      =     17.95 ;
   p_pestPrice("Debut")       = 120.23 ;
   p_pestPrice("Hasten")      = 8.9 ;
   p_pestPrice("Pirimor")     = 49.68 ;
   p_pestPrice("Teppeki")     = 183.37 ;
   p_pestPrice("MercuryPro")  =     26.55 ;
   p_pestPrice("HeroldSC")    = 81.42 ;
   p_pestPrice("Lentipur700") =     8.5 ;
   p_pestPrice("CCC720")      =     3.22 ;
   p_pestPrice("Mirage")      =     18.85 ;
   p_pestPrice("Folpan")      =     10.9 ;
   p_pestPrice("Moddus")      =     56.33 ;
   p_pestPrice("Traciafin")   =     37.8 ;
   p_pestPrice("Revytrex")    =     33.6 ;
   p_pestPrice("Soleil")      =     18.3 ;
   p_pestPrice("KarateZeon")  =     104.48 ;
   p_pestPrice("Kayak")       =     13.25 ;
   p_pestPrice("Prodax")      =     34.8 ;
   p_pestPrice("CometWithRevy")   = 29.1 ;
   p_pestPrice("RevytrexWithCom") = 29.1 ;
   p_pestPrice("Camposan")      =   21.45 ;
   p_pestPrice("Boxer")         =   10.95 ;
   p_pestPrice("SencorLiquid")  =   46.17 ;
   p_pestPrice("ZorvecEndavia") =   97.79 ;
   p_pestPrice("Carneol")       =   32.38 ;
   p_pestPrice("RivalDuo")     =    18.48 ;
   p_pestPrice("RevusTop")     =    62.68 ;
   p_pestPrice("Coragen")      =    259.3 ;
   p_pestPrice("CarialFlex")   =    46 ;
   p_pestPrice("RanmanTop")    =    51.35 ;
   p_pestPrice("Tanos")        =    38.35 ;
   p_pestPrice("Shirlan")      =    24.85 ;
   p_pestPrice("CymbalFlow")   =    18.74 ;
   p_pestPrice("Fazor")        =  24.05 ;
   p_pestPrice("Mospilan")     =    79.5 ;
   p_pestPrice("BanjoForte")   =    24.5 ;
   p_pestPrice("Signum")       =    55.26 ;
   p_pestPrice("Shark")        =    45.2 ;

* --- Pesticide Load indicator

table p_pesticideLoad(pestProd,pesticideIndi)

                         HL                    TL                      FL
    BetasanaSC            0.1750000       0.426753564         0.424914516
    KezuroSC                0.1                    0.041560771         0.032660198
    GoltixGold            0.15                0.143374876              0.358848542
    Stemat                    0                   0.090840067          0.074522386
    Debut                       0.2666667          0.036047652         0.104432061
    Pirimor                   0.8000000       1.024452317              0.704782222
    Teppeki                   0.116666667    0.240818249               0.311536565
    MercuryPro            0.475               0.347322822              0.130395291
    Boxer                  0.225              0.180544311              1.094242729
    SencorLiquid        0                    0.016797345                0.002881832
    ZorvecEndavia       0.525                 0.026297891              0.053680226
    RivalDuo                0.35              0.028720684              0.006351801
    Carneol                   0.35            0.048186581              0.031959862
    RevusTop                0                0.062733362                0.20916237
    Coragen                0                      0.401303164          0.444430128
    CarialFlex            0.566666667        0.401303164               0.444430128
    RanmanTop               0                     8.214683239          0.368784572
    Tanos                       0.56666667       0.068252123           0.165069376
    Shirlan                   0.45            0.061986064              0.187199697
    CymbalFlow            1.3                   0.170081914            0.471554089
    Fazor                       0                 0.170081914          0.471554089
    Mospilan                0.033333333          0.122038146           0.387354012
    BanjoForte            0                       0.101773982          0.64271652
    Signum                    0                   0.028330504          0.020807142
    Shark                       0                     0.314965268               0.00305011
    HeroldSC                0.5                 1.798791321            0.281180894
    Lentipur700           0                       0.009948079          0.008249042
    CCC720                    0.125           0.027581348              0.034598525
    Mirage                    0                   0.374130141          0.379383555
    Folpan                    0.45            0.014891067              0.244351714
    Moddus                 0.475              0.014891067              0.244351714
    Revytrex                0.875             0.011070059              0.03378165
    Traciafin               0.125             0.282707295              0.251576099
    Soleil                    0.95            0.015193235              0.005609733
*    HeroldSC               0.5                 1.024452317            0.704782222
    KarateZeon            0.316666667            0.041292957            0.736223263
    Kayak                       0                     0.072668167                0.385634145
    Prodax                    0                       0.327186252                0.452747424
    RevytrexWithCom        0.875           0.037111535                 0.010790108
    CometWithRevy          0.4                  0.023394597             0.018248218
    Camposan                0.575             0.009968357              0.02706481
*    Lentipur700          0                     0.210643994            1.076027205

       ;


* ---- Define Price per ha and reduction effectiveness of technology

*           $$setglobal GreenReleasePrice  5

* ---- p_GreenReleaseEff of 0.1 means reduction to 10% or reduction of 90%

*           $$setglobal GreenReleaseEff    0.9

         p_GreenReleasePrice    =  %GreenReleasePrice%;
         p_GreenReleaseEff      =  %GreenReleaseEff%;

* --- For now: Only contact fungicides in potatoes are relevant

*   p_reducGreenR(crops,herGR)    $ sum(passage, p_pestSequ(crops,herGR,passage))    = 1 - %GreenReleaseEff% ;
   p_reducGreenR(crops,fuConGR)  $ sum(passage, p_pestSequ(crops,fuConGR,passage))  = 1 - %GreenReleaseEff% ;
*   p_reducGreenR(crops,fuSysGR)  $ sum(passage, p_pestSequ(crops,fuSysGR,passage))  = 1 - %GreenReleaseEff% ;
*   p_reducGreenR(crops,InseGR)   $ sum(passage, p_pestSequ(crops,InseGR,passage))  = 1 - %GreenReleaseEff% ;

* --- Variables to calculate pesticide load indicators

Variable
   v_pesticideLoad(crops,pestProd,pesticideIndi,t,n)
   ;

Equation
   pesticideLoad_(crops,pestProd,pesticideIndi,t,n)
   ;

* --- Calcuation of pesticide load indicator

   pesticideLoad_(curcrops,pestProd,pesticideIndi,tCur(t),nCur) $ ( t_n(t,nCur)
                        $ (sum (passage,p_pestSequ(curcrops,pestProd,passage)) ) )  ..

    v_pesticideLoad(curcrops,pestProd,pesticideIndi,t,nCur) =e=

      sum ( ( c_p_t_i(curCrops,plot,till,intens), passage),   v_cropHa(curcrops,plot,till,intens,t,%nCur%) * p_pestSequ(curcrops,pestProd,passage))

                           * p_reducGreenR(curcrops,pestProd) *  p_pesticideLoad(pestProd,pesticideIndi) ;

* --- [to keep in mind] possibility to replicate equation without p_reducGreenR to have direct comparision and better validation

  model m_env /
                pesticideLoad_
             / ;
