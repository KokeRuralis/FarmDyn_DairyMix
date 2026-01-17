********************************************************************************
$ontext

   FARMDYN project

   GAMS file : TEMPL.GMS

   @purpose  : General cropping module

   @author   : W.Britz, T.Kuhn, D.Schaefer(last modification), C.Pahmeyer, L.Kokemohr, J.Heinrichs
   @date     : 3.11.10
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy : templ.gms

$offtext
********************************************************************************

    parameter
    p_maxRotShare(*,sys,soil)                         "Maximal rotation share of crops or groups of crops"
    p_minRotShare(*,sys,soil)                         "Minimal rotation share of crops or groups of crops"
    P_critShare(crops,sys,cropShareLevl)              "Crop shares at which further increase in cost occurs"
    p_pastNeedMonthly(crops,soil,till,intens,nut,t,m) "Monthly nutrient need for grazing for each crop,soil, tillage, intensity"
    p_nutSurplusMax(crops,plot,till,intens,nut,t)     "Max N losses per crop and year"
    p_basNut(crops,soil,till,soilNutSour,nut,t)       "Nutrient base deliveries from soil and air"
    p_minChemFert(crops,nut)                          "Minimum of share of N and P from mineral fertilizer"

    ;

    positive variables

    v_croplandActive(t,n)                            "Non-idling land"
    v_croppedLand(landType,soil,t,n)                 "Sum of Crop levels in ha for each year and state of nature"
    v_croppedPlotLand(plot,sys,t,n)                  "Sum of Crop levels in ha for each year and state of nature for a specific plot"
    v_unUsedLand(plot,sys,t,n)                       "Land not used (also not idling for low cost, not eligible for SFP)"
    v_rentOutPlot(plot,t,n)                          "Rent out a specific plot (yearly, need to be improved)"

    v_sumCrop(crops,sys,t,n)                         "Sum of crop acreage, system - organic or conventional"
    v_residuesRemoval(crops,plot,till,intens,t,n)    "Crops in ha which have their residues removed"
    v_residuesOwnConsum(prodsYearly,t,n)             "Residues used for own consumption in straw stables"
    v_rotHa(rot,plot,intens,t,n)                            "Crop levels in ha for each year and state of nature"
    v_cropShareEffect(crops,sys,cropShareLevl,t,n)

    v_nutOverNeed(crops,plot,till,intens,nut,t,n)      "Amount of Ogranic nutrients applied over plant need"
    v_nutTotalApplied(nut,t,n,m)                              "Total kg nutrient applicated to land per month from fertilizer and manure"
    v_nutTotalAppliedYear(nut,t,n)                            "Total kg nutrient applicated to land per year from fertilizer and manure"
    v_nutBalCropSour(crops,plot,till,intens,nut,t,n) "Different nutrient sources entering fertilizing equation - nutbalcrop"
    v_syntDist(crops,plot,till,intens,syntFertilizer,t,n,m)       "Applying of different Synthetic fertilizers to specific crops"

$iftheni.fert %fertilization% =="OrganicFarming"
     v_legPool(nut,t,n)                                "Total Nutrient carry over from legumes to following crops"
     v_legPoolDist(crops,plot,till,intens,nut,t,n)     "Nutrient carry over from legumes to following crops"
     v_legPoolItself(crops,plot,till,intens,nut,t,n)   "Nutrient carry over from legumes to itself"

     v_resiPool(nut,t,n)                               "Total Nutrient carry over from residues following crops"
     v_resiPoolDist(crops,plot,till,intens,nut,t,n)    "Nutrient carry over from residues to following crops"

     v_leachedFert(crops,plot,till,intens,t,n)         "Leached N from fertilization per crop, year and ha"
$endif.fert


$ifi %MIP%==on   sos1 variables

      v_plotCrop(plot,t,n,crops)                   "Binary combination, only one crop on each plot"
;

equations

      sumCrop_(crops,sys,t,n)                    "Sums up hectares over plots, tillage options and intensities"
      croppedLand_(landType,soil,t,n)            "Cropped land per year and SON"
      totPlotLand_(plot,t,n)                     "Definiton of avaialable land in each year"
      plotLand_(plot,t,n)                        "Land balance per crop"

      croppedPlotLand_(plot,sys,t,n)             "Cropped land per year and SON"
      cropLandActive_(t,n)                       "Non-idling land"

$iftheni.cropRot %cropRotations% == true

      cropRotLand_(plot,t,n)                     "Max rotational shares per crop"
      rotComp_(crops,plot,intens,t,n)               "Link between crops and crop rotations, comparative-static"
      rotCompI_(rot,plot,intens,t,n)
$else.cropRot

      cropRotmax_(landType,crops,sys,plot,t,n)            "Max rotational shares per crop"
      cropGrpRotmax_(landType,cropShareGrp,sys,plot,t,n)  "Max rotational shares per crop group"
      cropRotMin_(landType,crops,sys,plot,t,n)            "Min rotational shares per crop"
      cropGrpRotmin_(landType,cropShareGrp,sys,plot,t,n)  "Min rotational shares per crop group"

$endif.cropRot

      cropShareEffect_(crops,sys,cropShareLevl,t,n)  "Determines the current crop acreage aboave a certain threshold (step-wise quadratic function)"

      nutTotalApplied_(nut,t,n,m)                 "total kg nurient applicated to land from fertilizer and manure per month"
      nutTotalAppliedYear_(nut,t,n)               "total kg nurient applicated to land from fertilizer and manure per year"

      nMinMin_(crops,plot,till,intens,nut,t,n)        "Minimum share of mineral N on total N need"
      nutSurplusMax_(crops,plot,till,intens,nut,t,n)  "maximum nutrient surplus allowed exdceeding demand"
      NutBalCropSour_(crops,plot,till,intens,nut,t,n) "Nutrient balance for each crop categorie, source specific"
      NutBalCrop_(crops,plot,till,intens,nut,t,n)     "Nutrient balance for each crop categorie"
      NutBalPast_(crops,plot,till,intens,nut,t,n,m)   "Nutrient balance for grazing"
      NutBalCrop1_(crops,plot,till,intens,nut,t,n)    "Nutrient balance for each crop categorie"
      catchCropMax_(plot,t,n)                         "Constraints acreage of catchcrop to the acreage of crops harvested in summer"
      CatchCropRequiredOrg_(t,n)                      "Requirement of growing catch crops before summer crops under organic production"
      residueRemoval_(crops,plot,till,t,n)            "Possible residues removal is linked to ha of certain crops"
      ownConsumResidue_(prodsYearly,t,n)              "Own consumption of straw residues for straw stables"
$iftheni.fert %fertilization% =="OrganicFarming"
      legPoolIn_(nut,t,n)                             "Total amount N from mineralized legume residues produced"
      legPoolOut_(nut,t,n)                            "Total uptake of N from mineralized legume residues"
      legPoolDistMax_(crops,plot,till,intens,nut,t,n) "Maximum amount of N uptake by a crop, restricted by the area of the crop and the max. mineralisation per hectare"
      legPoolItself_(crops,plot,till,intens,nut,t,n)  "N fixation providing N to the legume itself"

      resiPoolIn_(nut,t,n)                             "Total amount N from mineralized residues"
      resiPoolOut_(nut,t,n)                            "Total uptake of N from mineralized residues"
      resiPoolDistMax_(crops,plot,till,intens,nut,t,n) "Maximum amount of N uptake from residues by a crop, restricted by the area of the crop and the max. mineralisation per hectare"

      leachedFert_(crops,plot,till,intens,t,n)         "Leached N from fertilization per crop, year and ha"
$endif.fert


;



*
*   --- Equation to link resiudes removal to area of certain crops
*
    residueRemoval_( curCrops(crops),plot,till,t_n(tCur(t),nCur)) ..

             sum (  c_p_t_i(crops,plot,till,intens) $ cropsResidueRemo(crops), v_residuesRemoval(crops,plot,till,intens,t,nCur)  )

                =l= sum( c_p_t_i(crops,plot,till,intens) $ cropsResidueRemo(crops),
                                               v_cropHa(crops,plot,till,intens,t,%nCur%)) ;

*
*   --- straw (or bedding material) that is used for own consumption
*
    ownConsumResidue_(prodsResidues,t_n(tCur(t),nCur)) ..
        v_residuesOwnConsum(prodsResidues,t,nCur) =L= sum( c_p_t_i(crops,plot,till,intens) $ (cropsResidueRemo(crops)
                                           )
                           ,  v_residuesRemoval(crops,plot,till,intens,t,nCur)
      *  sum(plot_soil(plot,soil), p_OCoeffResidues(crops,soil,till,intens,prodsResidues,t)) );



$iftheni.cropRot %cropRotations% == true

*
*   --- crop rotation area can not extend total land
*
    cropRotLand_(plot,t_n(tCur(t),nCur)) $ (not sum(plot_lt_soil(plot,"gras",soil),1)) ..

       sum((rot,intens)
              $ sum((crops,till) $c_p_t_i(crops,plot,till,intens),1),
              v_rotHa(rot,plot,intens,t,nCur)) =l= v_totPlotLand(plot,t,nCur);


*    
*   --- each crop cant exceed its rotational share
*
    rotComp_(crops,plot,intens,t_n(tCur(t),nCur)) $ ((not sum(plot_lt_soil(plot,"gras",soil),1))

               $ sum((rot_crops(rot,crops),till) $c_p_t_i(crops,plot,till,intens),1)
                          ) ..

           sum((till)$(c_p_t_i(crops,plot,till,intens)), v_cropHa(crops,plot,till,intens,t,%nCur%))

            =l=    sum(rot_crops(rot,crops), v_rotHa(rot,plot,intens,t,nCur)  * p_cropRotShare(rot,crops));
*
*  --- sum of crops of a rotation cant exceed rotational area
*


    rotCompI_(rot,plot,intens,t_n(tCur(t),nCur)) $ ((not sum(plot_lt_soil(plot,"gras",soil),1))

               $ sum((rot_crops(rot,crops),till) $c_p_t_i(crops,plot,till,intens),1)
                          ) ..

           sum((crops,till)$(c_p_t_i(crops,plot,till,intens)$rot_crops(rot,crops)), v_cropHa(crops,plot,till,intens,t,%nCur%) )

            =e=     v_rotHa(rot,plot,intens,t,nCur)  ;

$endif.cropRot
*
*   --- definition of cropped plot land
*
    croppedPlotLand_(plot,curSys(sys),t_n(tCur(t),%nCur%)) $ (p_plotSize(plot) $ (v_croppedPlotLand.up(plot,sys,t,%nCur%) ne 0)) ..

       v_croppedPlotLand(plot,sys,t,%nCur%) - v_unUsedLand(plot,sys,t,%nCur%)

          =E= sum( c_p_t_i(curCrops(crops),plot,till,intens) $ ((not catchcrops(crops))
                             $ (sameas(sys,till) or (sameas("conv",sys) and not sameas("org",till)))),
                      v_cropHa(crops,plot,till,intens,t,%nCur%));
*
*   --- land endowment definition per plot (initial size plus bought adjacent plots)
*
    totPlotLand_(plot,tCur(t),%nCur%) $ (p_plotSize(plot) $ t_n(t,%nCur%)) ..

       v_totPlotLand(plot,t,%nCur%)

            =E=
*
*            --- initialize of plots
*
             p_plotSize(plot)
*
*            --- plus bought adjacent plots (= merged)
*
$ifi %landBuy% == true + sum(t_n(t1,nCur1) $ (tcur(t1) $ isNodeBefore(%nCur%,nCur1) $ (ord(t1) le ord(t))), v_buyPlot(plot,t1,nCur1))
             ;
*
*   --- land constraint: crop levels plus renting out cannot exceed available land per plot
*                        in each year and SON
*
    plotland_(plot,t_n(tCur(t),%nCur%)) $ p_plotSize(plot) ..
*
           sum(sys,v_croppedPlotLand(plot,sys,t,%nCur%))
*
$ifi %landLease% == true + v_rentOutPlot(plot,t,%nCur%)*p_plotSize(plot)
*
              =E= v_totPlotLand(plot,t,%nCur%);

*
*   --- catchcrop constraint: catchcrop levels cannot exceed available land after harvest of summercrops
*                        in each year and SON (catchcrops are excluded)
*
    catchCropMax_(plot,t_n(tCur(t),%nCur%)) ..

      sum(c_p_t_i(curCrops(catchCrops),plot,till,intens), v_cropHa(catchCrops,plot,till,intens,t,%nCur%))

         =l= sum( c_p_t_i(curCrops(summerHarvest),plot,till,intens),
                                              v_cropHa(summerHarvest,plot,till,intens,t,%nCur%));


*
* --- Requirement of growing catch crops before summer crops under organic production
*
*

      CatchCropRequiredOrg_(tCur(t),%nCur%) $t_n(t,%nCur%) ..

      sum(c_p_t_i(curCrops(Crops),plot,"org",intens)
                 $catchcrops(crops), v_cropHa(crops,plot,"org",intens,t,%nCur%))
            =g=

         sum( c_p_t_i(curCrops(crops),plot,"org",intens) $ summerHarvest(Crops),
                                           v_cropHa(crops,plot,"org",intens,t,%nCur%)) ;


*
*  --- total cropped land in each year and SON
*
   croppedLand_(landType,soil,t_n(tCur(t),%nCur%)) ..

       v_croppedLand(landType,soil,t,%nCur%)
          =e= sum( (curCrops(crops),plot_lt_soil(plot,landType,soil),till,intens)
                    $ c_p_t_i(crops,plot,till,intens), v_cropHa(crops,plot,till,intens,t,%nCur%)
                             $( not catchcrops(crops) ));
*
*  --- reporting: crop hectares of one crop per year
*
   sumCrop_(curCrops(crops),curSys(sys),t_n(tCur(t),%nCur%)) ..

       v_sumCrop(crops,sys,t,%nCur%)
             =e= sum( c_p_t_i(crops,plot,till,intens) $ sys_till(sys,till),
                 v_cropHa(crops,plot,till,intens,t,%nCur%) );
*
*  ---- land under active management, meaning without idle
*
   cropLandActive_(t_n(tCur(t),%nCur%)) ..

        v_croplandActive(t,%nCur%) =e=
             sum(  (c_p_t_i(crops,plot,till,intens)) $ ( not (sameas(crops,"idle") or sameas (crops,"idlegras") or catchcrops(crops)  )  ) ,
                                                          v_cropHa(crops,plot,till,intens,t,%nCur%) )  ;

*
*  --- exclude over fertilization if no crop ha
*
   NutBalCrop1_(c_p_t_i(curCrops(crops),plot,till,intens),nut,t_n(tCur(t),nCur))
           $ ( (v_cropHa.up(crops,plot,till,intens,t,nCur) ne 0) $ fertCrops(crops)) ..

         v_nutOverNeed(crops,plot,till,intens,nut,t,nCur) =L=
                        10000 * v_cropHa(crops,plot,till,intens,t,%nCur%);




   NutBalCropSour_(c_p_t_i(curCrops(crops),plot,till,intens),nut,t_n(tCur(t),nCur))
          $ ( (v_cropHa.up(crops,plot,till,intens,t,nCur) ne 0) $ fertCrops(crops)) ..

* --- Equation lists the N and P need of crops and different nutrient sources. Two GUI settings:
*     Default - nutrient losses are defined by environmental accounting, all possible sources and losses
*     are taken into account
*     FertilizationOrdinance: Matches exactly fertilization planning (Düngebedarfsermittlung)

* --- N and P need of crops which needs to be met.

         
            sum(plot_soil(plot,soil),
                       p_nutNeed(crops,soil,till,intens,nut,t)
            ) * v_cropHa(crops,plot,till,intens,t,%nCur%)

        =E=

* --- Chemcial fertilizer application
         + 
              sum ((curInputs(syntFertilizer),m),
                 v_syntDist(crops,plot,till,intens,syntFertilizer,t,nCur,m) * p_nutInSynt(syntFertilizer,nut))


* ---- Nutrients from manure and digestate application

    $$iftheni.man "%manure%" == "true"

           +  
                sum ( (manApplicType_manType(ManApplicType,curManType),m)
                      $ (v_manDist.up(crops,plot,till,intens,manApplicType,curManType,t,nCur,m) ne 0),
                         v_manDist(crops,plot,till,intens,ManApplicType,curManType,t,nCur,m)

                   * sum( (manChain_applic(curManChain,ManApplicType),nut2_nut(nut2,nut)),
                           p_nut2inMan(nut2,curManType,curManChain))
                )


            + 
               sum ( (manApplicType_manType(ManApplicType,curManType),m)
                    $ (v_manDist.up(crops,plot,till,intens,manApplicType,curManType,t,nCur,m) ne 0),
                       v_manDist(crops,plot,till,intens,ManApplicType,curManType,t,nCur,m)

*                        Default - different N losses from env accounting module

                         * sum( (manChain_type(curManChain,curManType),nut2N),
                                      p_nut2inMan(nut2N,curManType,curManChain)
                                         * (     p_EFapplMan(curCrops,curManType,manApplicType,nut2N,m) $ sameas(nut2N,"NTAN")
                                              +  p_EFApplMin("N2O")
                                              +  p_EFApplMin("NOx")
                                              +  p_EFApplMin("N2")   )
                              ) $ sameas(nut,"N")

                )

    $$endif.man

* --- Nutriens from excretion on pasture
*     Default - different N losses from env accounting module
*     Fertilization Ordinance - standard loss factors provided by ordinance; can be
*     fixed to one mantype as factor is the same for all cattle

    $$iftheni.dh "%cattle%" == "true"

        + sum(  (nut2_nut(nut2,nut),m)
                       $ (sum(actHerds(possHerds,breeds,grazRegime,t,m),p_nutExcreDueV(possHerds,grazRegime,nut2)) $ (p_grazMonth(Crops,m)>0)),
                                    v_nut2ManurePast(crops,plot,till,intens,nut2,t,nCur,m)
                    )  $(pastcrops(crops))

      + sum ( (nut2N,m)
                 $ (sum(actHerds(possHerds,breeds,grazRegime,t,m),p_nutExcreDueV(possHerds,grazRegime,nut2N))  $ (p_grazMonth(Crops,m)>0)),
                         v_nut2ManurePast(curCrops,plot,till,intens,nut2N,t,nCur,m)
                           * (   p_EFPasture("NH3") $ sameas(nut2N,"NTAN")
                               + p_EFPasture("N2O")
                               + p_EFPasture("NOx")
                               + p_EFPasture("N2")    )
               )  $ ( pastcrops(crops) $ sameas(nut,"N"))

    $$endif.dh
   ;


$$iftheni.dh "%cattle%" == "true"

 NutBalPast_(c_p_t_i(pastcrops(crops),plot,till,intens),nut,t_n(tCur(t),nCur),m)
          $ ((v_cropHa.up(crops,plot,till,intens,t,nCur) ne 0)
                  $ (p_grazMonth(crops,m)>0)
                            $ sum((actHerds(possHerds,breeds,grazRegime,t,m),nut2)
                                     $ p_nutExcreDueV(possHerds,grazRegime,nut2),1)
                                     )..


*     --- at least 50 percent of nutrient need for grazing outputs per month have to be met by excreta of grazing animals

                sum(plot_soil(plot,soil),

                    p_pastNeedMonthly(pastcrops,soil,till,intens,nut,t,m) * v_cropHa(crops,plot,till,intens,t,%nCur%)) * 0.5

                =l=
*     --- N excreted during grazing on pasture

                 +[sum( (nut2) $ ( sameas(nut2,"norg") or sameas(nut2,"ntan") ),
*     --- excretion by herds which graze only for a part of the year

                         v_nut2ManurePast(crops,plot,till,intens,nut2,t,nCur,m)
*
*                       --- N losses from excretion
*
                        -       v_nut2ManurePast(crops,plot,till,intens,"NTAN",t,nCur,m)
                                *   p_EFpasture("NH3")

                        -      (v_nut2ManurePast(crops,plot,till,intens,"NTAN",t,nCur,m)
                             +  v_nut2ManurePast(crops,plot,till,intens,"Norg",t,nCur,m))
                                * (  p_EFpasture("N2O")
                                   + p_EFpasture("NOx")
                                   + p_EFpasture("N2")
                                   ))

                            ]$( pastCrops(crops) $ sameas(nut,"N"))

*     --- P excreted during grazing pasture

                   + (
                         v_nut2ManurePast(crops,plot,till,intens,"P",t,nCur,m))
                           $(pastCrops(crops) $ sameas(nut,"P")$( (p_grazMonth(crops,m)>0) $ sum(actHerds(possHerds,breeds,grazRegime,t,m)
                                                                   $ sum(nut2,p_nutExcreDueV(possHerds,grazRegime,nut2)),1)))
    $$endif.dh
;

    $$ifthen.FO %duev% == false
*
*   --- nutrient surplus max over per ha restriction [ERASE?]
*
       nutSurplusMax_( c_p_t_i(curCrops(crops),plot,till,intens),nut,t_n(tCur(t),nCur))
        $ (v_cropHa.up(crops,plot,till,intens,t,nCur) ne 0) ..

          p_nutSurplusMax(crops,plot,till,intens,nut,t) * v_cropHa(crops,plot,till,intens,t,%nCur%)
               =G=  v_nutOverNeed(crops,plot,till,intens,nut,t,nCur);

    $$endif.FO
*
*   --- minimum share of mineral fertilizer restiction
*
    nMinMin_(c_p_t_i(curCrops(crops),plot,till,intens),nut,t_n(tCur(t),nCur))
        $ (  (v_cropHa.up(crops,plot,till,intens,t,nCur) ne 0)
                $ p_minChemFert(crops,nut) $ (not (sameas(till,"org") or lower(intens) or veryLow(intens))) ) ..

       sum ((curInputs(syntFertilizer),m),
                      v_syntDist(crops,plot,till,intens,syntFertilizer,t,nCur,m)
                                                   * p_nutInSynt(syntFertilizer,nut)
              $$iftheni.fert %Fertilization% == Default

                          *   (1  - p_EFApplMinNH3(syntFertilizer)
                                  - p_EFApplMin("N2O")
                                  - p_EFApplMin("NOx")
                                  - p_EFApplMin("N2")
                              )
               $$endif.fert
              )
              =G=

                v_cropHa(crops,plot,till,intens,t,%nCur%) * p_minChemFert(crops,nut)
*
*               -- assume average fertilizer losses of 10% N with Default is active, to align with nutBalCropSour_
*
              $$ifi %Fertilization% == Default * 0.9
                  *  sum(plot_soil(plot,soil),p_nutNeed(crops,soil,till,intens,nut,t));


*   --- overall N amount applicated to crops in each month (organic as well as synthetic fertilizer N)

    nutTotalApplied_(nut,t_n(tCur(t),nCur),m) ..

       v_nutTotalApplied(nut,t,nCur,m) =e=

$iftheni.man %manure% == true

          sum( (c_p_t_i(curCrops(crops),plot,till,intens),manApplicType_manType(ManApplicType,curManType),nut2_nut(nut2,nut))
                  $ (v_manDist.up(crops,plot,till,intens,manApplicType,curManType,t,nCur,m) ne 0 ),
                     v_manDist(crops,plot,till,intens,ManApplicType,curManType,t,nCur,m)
                            * sum(manChain_applic(curManChain,ManApplicType), p_nut2inMan(nut2,curManType,curManChain))   )

$endif.man
$iftheni.dh "%cattle%" == "true"
          + sum( (c_p_t_i(curCrops(crops),plot,till,intens),nut2_nut(nut2,nut))
                $ (pastCrops(crops) $ (sum(grasscrops $(p_grazMonth(grassCrops,m)>0),1))),
                         v_nut2ManurePast(crops,plot,till,intens,nut2,t,nCur,m)  )
$endif.dh

          + sum ((c_p_t_i(crops,plot,till,intens),curInputs(syntFertilizer)),
                        v_syntDist(crops,plot,till,intens,syntFertilizer,t,nCur,m)
                             * p_nutInSynt(syntFertilizer,nut)   );


*   --- overall N amount applicated to crops in each year (organic as well as synthetic fertilizer N)

    nutTotalAppliedYear_(nut,t_n(tCur(t),nCur)) ..

       sum(m,v_nutTotalApplied(nut,t,nCur,m))   =e=    v_nutTotalAppliedYear(nut,t,nCur);

**********************************************************************************************************
*
*   General cropping model definition
*
**********************************************************************************************************

    model m_land
                  /
      sumCrop_
      croppedLand_
      totPlotLand_
      plotLand_
      croppedPlotLand_
      cropLandActive_

$iftheni.cropRot %cropRotations% == true

      cropRotLand_
      rotComp_
      rotCompI_
$else.cropRot
      cropRotMax_
      cropGrpRotMax_
      cropGrpRotMin_
      cropRotMin_
$endif.cropRot

      catchCropMax_
      CatchCropRequiredOrg_
      NutBalCropSour_
      NutBalCrop1_

$ifi %cattle%==true      NutBalPast_
*      nMinMin_
      residueRemoval_
      ownConsumResidue_
      nutTotalApplied_
      nutTotalAppliedYear_

/
;
