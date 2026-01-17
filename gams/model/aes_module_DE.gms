$ontext

   FARMDYN project

   GAMS file : aes_module_DE.GMS

   @purpose  : Variables and equations related to agri-environmental schemes

   @author   : T.Kuhn
   @date     : 13.05.20
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy : templ.gms

$offtext
********************************************************************************

 set flowerStrips(crops)  "Flower strips under AES"  / flowerStrip, flowerStripGre/ ;
 set waterStrips(crops) "Strips along surface waters under AES" / waterStrip, waterStripGre / ;
 set strips(crops) "Flower and other strips" /set.flowerStrips, set.waterStrips/ ;

 set aesCatchCrops(catchCrops) "All catch crops of AES schemes" /CCmustardAES,CCmustardAESGreening/;

 set aesCrops(crops) "All catch crops and strips of AES schemes" / set.strips, set.aesCatchCrops / ;
 mainCrops(strips)     = no;
 fertCrops(strips)     = yes;

 set aesSchemes /DivRot,FlowerStrips,CatchCropsAES,StripsWaterAES/;

 selCrops("FlowerStrip") = YES;
 selCrops("waterStrip")     $ ( %MetersLandAlongSurfaceWaters% gt 0 ) = YES;
 selCrops("CCmustardAES")   $ ( %ShareLandWFDarea% gt 0 ) = YES;

 $$iftheni.gre "%greening%"=="true"

    selCrops("FlowerStripGre") = YES;
    selCrops("waterStripGre")     $ ( %MetersLandAlongSurfaceWaters% gt 0 ) = YES;
    selCrops("CCmustardAESGreening")   $ ( %ShareLandWFDarea% gt 0 ) = YES;

 $$endif.gre
*
* --- Sets related to agri-environmental schemes
*

* --- Elments of sets related to AES are partly defined in the corresponding data files
*     as they depend on regional charachteristics

  set cropGroupAESRestr
      cropGroupAESRestrCrops(cropGroupAESRestr,crops)
      cropGroupAESMin(cropGroupAESRestr)
      cropGroupAESMax(cropGroupAESRestr)
  ;


 Parameter
             p_aesPayDiVRot                               "Payment for diverse crop rotation"
             p_DivRotMax                                  "Maximum share of crop in rotation for diverse crop rotation (AES)"
             p_DivRotMin                                  "Minimum share of crop in rotation for diverse crop rotation (AES)"
             p_DivRotCropNum                              "Minimum number of crops in rotatoin for diverse crop rotation (AES)"
             p_DivRotGrouRestr(cropGroupAESRestr)         "Minimum or maximum share of certain crop groups for diverse crop roatoin (AES)"

             p_aesPayFlowerStrips(crops)                  "Payments for different flower strips"
             p_maxFloStr                                  "Maximum share of total arable land for flower strips"

             p_CCMaxAEs                                   "Maximum share of catch crops in WFD area qualified for AES"
             p_CCMinAES                                   "Minmum share of catch crops in WFD area needed for AES"
             p_ShareLandWFD                               "Share of arable land in WFD area"
             p_aesPayCC(crops)                            "Payments for different flower strips"

             p_LandAlongSurfaceWaters                     "Arable land neighbouring surface waters in meters"
             p_SSWMinWidthAES                             "Minimum width of strips along surface waters for AES payments"
             p_SSWMaxWidthAES                             "Maximum width of strips along surface waters for AES payments"
             p_aesPaySSW(crops)                           "Payments for different surface water strips"
 ;

Positive variable

   v_aesPremSchemes(aesSchemes,t,n)   "Premium for different AES"
   v_aesPrem(t,n)                     "Sum of premiums payed for all AES"
   ;

 set aesTriggers/ divRotMaxCrop               "maximum share of crops, crop specific"
                  DivRotMax                   "maximum share of crops, summarized"
                  DivRotNumCrop               "minimum share and minimum number of crops in rotation, crop specific"
                  DivRotNum                   "minimum share and minimum number of crops in rotation, summarized"
                  DivRotCropGroupMax          "maximum share of crop groups, crop group specific"
                  DivRotCropGroupMin          "maximum share of crop groups, crop group specific"
                  DivRotCropGroupMinSingleT   "minimum share of crop groups, summarized"
                  DivRotCropGroupMaxSingleT   "maximum share of crop groups, summarized"
                  sumDivRot                   "All restrictions related to diverse crop rotation"
                  ShareCC                     "Mnimum amount catch crops to get AES CC payments"
                  AreaSSW                     "Minimum width of strips along surface waters"
 /;

 set triggerAesDim / "",set.crops /;



 Binary variable

   v_triggerAes(aesTriggers,*,t,n)             "Binary triggers relating to AES"
   ;

 Equations

   aesPrem_(t,n)                                      "Summarizes different AES payments"
   aesPremDivRot_(t,n)                                "Premium for diverse crop rotation"

   triggerDivRotMaxcrop_(crops,t,n)                   "Diverse crop rotation: maximum share of crops, crop specific"
   triggerDiVRotMax_(t,n)                             "Diverse crop rotation: maximum share of crops, summarized"
   triggerDiVRotNumcrop_(crops,t,n)                   "Diverse crop rotation: minimum share and minimum number of crops in rotation, crop specific"
   triggerDiVRotNum_(t,n)                             "Diverse crop rotation: minimum share and minimum number of crops in rotation, summarized"
   triggerDivRotCropGroupMax_(cropGroupAESRestr,t,n)  "Diverse crop rotation: maximum share of crop groups, crop group specific"
   triggerDivRotCropGroupMaxSingleT_(t,n)             "Diverse crop rotation: maximum share of crop groups, summarized"
   triggerDivRotCropGroupMin_(cropGroupAESRestr,t,n)  "Diverse crop rotation: minimum share of crop groups, crop group specific"
   triggerDivRotCropGroupMinSingleT_(t,n)             "Diverse crop rotation: minimum share of crop groups, summarized"
   sumTriggerDivRot_(t,n)                             "Summarizes all restrictions rerlated to diverse crop rotation"

   FloStrMaxArabLand_ (t,n)                           "Restricts amount of flower strips depending on total arable land"
   aesPremFloStr_(t,n)                                "Premium for flower strips"

   CCMaxAES_(t,n)                                     "Maximum amount of catch crops for AES premium"
   CCMinAES_(t,n)                                     "Minimum amount of catch crops for AES premium"
   aesPremCC_(t,n)                                    "Premium for catch crops"

   SSWMinAES_(t,n)                                    "Minimum area for strips along surface waters for AES premium"
   SSWMaxAES_(t,n)                                    "Maximum area for strips along surface waters for AES premium"
   aesPremSSW_(t,n)                                   "Premium for surface water strips"

   ;

* --- All equations relation to diverse crop rotation (DCR).

*
* --- (DCR 1a) Every crop is not allowed to cover more than maximum % of arable land. The binary trigger equals one
*     if crop share is above maximum allowe share of arable land for a single crop.

  triggerDivRotMaxcrop_(curCrops(arabCrops),t_n(tCur,nCur)) $ ( (not sameas(arabCrops,"idle")) $ (not catchcrops(arabCrops))  )..

        sum( c_p_t_i(arabcrops,plot,till,intens), v_cropHa(arabcrops,plot,till,intens,tCur,%nCur%))
          -  v_triggerAes("DivRotMaxcrop",arabcrops,tCur,nCur) * p_nArabLand  =l=  p_nArabLand * p_DivRotMax;

*
* --- (DCR 1b) Transfer crop specific binary trigger into single, crop independent trigger. The trigger is one if the share
*     of only one crop exceeds the maxiumum allowed land.

  triggerDiVRotMax_(t_n(tCur,nCur)) ..

    sum(curcrops(arabCrops) $ (not sameas(arabCrops,"idle") $ (not catchcrops(arabCrops)) ) , v_triggerAes("DivRotMaxcrop",arabcrops,tCur,nCur))

      - v_triggerAes("DivRotMax","",tCur,nCur) * sum(curcrops(arabCrops) $ (not sameas(arabCrops,"idle") $ (not catchcrops(arabCrops)) ),1) =l= 0;

*
* --- (DCR 2a) Restrictions combining the requirement that (1) a crop has to be grown at least on % of area and (2) at least
*     certain amount of different crops have to be present. Binary trigger equals 0 if a crop is grown on less than 10%
*     of the land. Trigger can be 1 (or 0) when crop is grown on at least 10% of land.

  triggerDiVRotNumcrop_(curCrops(arabCrops),t_n(tCur,nCur))
                                              $ ( (not sameas(arabCrops,"idle")) $ (not strips(curCrops)) $ (not catchcrops(arabCrops)) )..

    sum(c_p_t_i(arabcrops,plot,till,intens), v_cropHa(arabcrops,plot,till,intens,tCur,%nCur%))
                +     v_triggerAes("DivRotNumCrop",arabcrops,tCur,nCur) * p_nArabLand  =g= p_nArabLand *  p_DivRotMin       ;

*
* --- (DCR 2b) Summarizes crop specific trigger into single, crop independent trigger. Trigger becomes 1 if less than certain
*     number of crops are grown, can become 0 (or 1) if more than five crops are present with sufficient area.

  triggerDiVRotNum_(t_n(tCur,nCur))  ..

    sum (curcrops(arabcrops) $ ( (not sameas(arabCrops,"idle")) $ (not strips(curCrops)) $ (not catchcrops(arabCrops)) ),
         (1-v_triggerAes("DivRotNumCrop",arabcrops,tCur,nCur)) )

                          + v_triggerAes("DivRotNum","",tCur,nCur) * p_DivRotCropNum =g= p_DivRotCropNum  ;

*
* --- (DCR 3a) Certain group of crops are not allowed to exceed a certain percentage of land, e.g. cereals not on more more
*     than 66% of arable land.

  triggerDivRotCropGroupMax_(cropGroupAESMax(cropGroupAESRestr),t_n(tCur,nCur))   ..

    sum (c_p_t_i(crops,plot,till,intens) $ cropGroupAESRestrCrops(cropGroupAESRestr,crops), v_cropHa(crops,plot,till,intens,tCur,%nCur%) )

                      -   v_triggerAes("DivRotCropGroupMax",cropGroupAESRestr,tCur,nCur) * p_nArabLand

                                  =l= p_nArabLand * p_DivRotGrouRestr(cropGroupAESMax);

* --- (DCR 3b) Summarizing crop group specific trigger into single trigger
*
  triggerDivRotCropGroupMaxSingleT_(t_n(tCur,nCur)) ..

    sum(cropGroupAESRestr, v_triggerAes("DivRotCropGroupMax",cropGroupAESRestr,tCur,nCur) )

                                 - v_triggerAes("DivRotCropGroupMaxSingleT","",tCur,nCur) *card(cropGroupAESRestr)  =l= 0;

* --- (DCR 4a) Certain group of crops need to exceed a certain percentage of land, e.g. legumes on at least
*      10% of arable land

  triggerDivRotCropGroupMin_(cropGroupAESMin(cropGroupAESRestr),t_n(tCur,nCur))    ..

    sum(c_p_t_i(crops,plot,till,intens) $ cropGroupAESRestrCrops(cropGroupAESRestr,crops),  v_cropHa(crops,plot,till,intens,tCur,%nCur%) )

                   +   v_triggerAes("DivRotCropGroupMin",cropGroupAESRestr,tCur,nCur)   * p_nArabLand

                               =g=     p_nArabLand * p_DivRotGrouRestr(cropGroupAESMin)  ;
*
* --- (DCR 4b) Summarizing crop group specific trigger into single trigger
*

  triggerDivRotCropGroupMinSingleT_(t_n(tCur,nCur))    ..

    sum(cropGroupAESRestr, v_triggerAes("DivRotCropGroupMin",cropGroupAESRestr,tCur,nCur))

                                 - v_triggerAes("DivRotCropGroupMinSingleT","",tCur,nCur) * card(cropGroupAESRestr)  =l= 0;
*
* --- (DCR 5a) Summarizing triggers for diverse crop rotation into single trigger. If one of the triggers is equal 1,
*     the summary trigger also has to be 1 and no payments are realized.

  sumTriggerDivRot_(t_n(tCur,nCur)) ..

    v_triggerAes("SumDivRot","",tCur,nCur) * 4  =g=   v_triggerAes("DivRotMax","",tCur,nCur)
                                                    + v_triggerAes("DivRotNum","",tCur,nCur)
                                                    + v_triggerAes("DivRotCropGroupMaxSingleT","",tCur,nCur)
                                                    + v_triggerAes("DivRotCropGroupMinSingleT","",tCur,nCur);

* --- (DCR 5b) Calculates payements for diverse crop rotations. If the summary trigger equals 1, the requirements
*     are not fullfilled and the payments are zero.

  aesPremDivRot_(t_n(tCur,nCur))  ..

    v_aesPremSchemes("DivRot",tCur,nCur)  =e=  p_nArabLand  *  p_aesPayDiVRot  *  ( 1 - v_triggerAes("sumDivRot","",tCur,nCur)) ;


* --- All equations relation to flower strips (FS) and flower areas.
*     Restrictions are based on https://recht.nrw.de/lmi/owa/br_bes_text?anw_nr=1&gld_nr=7&ugl_nr=7861&bes_id=33024&menu=1&sg=0&aufgehoben=N

*     Restrictions linked to maximum size of flower areas and special restrictions for areas below 1 ha are not clear. Need to
*     be clarified with extension service of LWK or the like [TK 6.7.2020]

* --- (FS 1)  FS on maximum 10% on arable landType

  FloStrMaxArabLand_(t_n(tCur,nCur)) ..

    sum(c_p_t_i(curCrops(flowerStrips),plot,till,intens), v_cropHa(flowerStrips,plot,till,intens,tCur,%nCur%)  )
                =l= p_maxFloStr * p_nArabLand ;


* --- (FS 2) Calculate payment for FS

  aesPremFloStr_(t_n(tCur,nCur))  ..

    v_aesPremSchemes("FlowerStrips",tCur,nCur) =e= sum(c_p_t_i(curCrops(flowerStrips),plot,till,intens),

                                                        v_cropHa(flowerStrips,plot,till,intens,tCur,%nCur%) *  p_aesPayFlowerStrips(flowerStrips)  )   ;

* --- All equations in relation to catch crop (cc) cultivation (only for farms in area of Water Framework Directive possible).

* --- (CC 1) Minimum amount of CC based on share of land in WFD area (e.g. for NRW, at least 20% of land in WFD area
*     are required to have CC, otherwise no payments). Equation comprises binary trigger which is zero if catch crop area
*     is below required share and one if equal/above required share.

  CCMinAES_(t_n(tCur,nCur))  ..

    sum(c_p_t_i(curCrops(aesCatchCrops),plot,till,intens), v_cropHa(aesCatchCrops,plot,till,intens,tCur,%nCur%) )

                 =g=      p_ShareLandWFD *  p_CCMinAES * p_nArabLand   *  v_TriggerAes("ShareCC","",tCur,nCur);

*
* --- (CC 2) Maximum amount of CC based on land in WFD area (e.g. in NRW, the maximum of 50% of land in WFD area can receive
*     payments). Binary trigger linked to equation CC 1 becomes zero, if minimum is not fullfilled. In this case,
*     CC 2 ensures, that AES CC are zero. That prevents to receive payments between zero and the minimum amount (e.g. in NRW
*     for receiving payements for 1% CC in relevant area), i.d. CC AES area can be zero, above minimum threshold and below
*     maximum threshold.

  CCMaxAES_(t_n(tCur,nCur)) ..

    sum(c_p_t_i(curCrops(aesCatchCrops),plot,till,intens), v_cropHa(aesCatchCrops,plot,till,intens,tCur,%nCur%) )

                =l=  p_ShareLandWFD *  p_CCMaxAES * p_nArabLand       *  v_TriggerAes("ShareCC","",tCur,nCur);

*
* --- (CC3) Calculate payments for CC
*
  aesPremCC_(t_n(tCur,nCur))  ..

    v_aesPremSchemes("CatchCropsAES",tCur,nCur) =e=  sum(c_p_t_i(curCrops(aesCatchCrops),plot,till,intens),

                                                        v_cropHa(aesCatchCrops,plot,till,intens,tCur,%nCur%) * p_aesPayCC(curcrops)  )    ;

* --- All equations in relation to strips along surface waters (SSW)

*
* --- (SSW1) Minimum area of strips along surface waters dervided from meters along surface water and minimum width, converted from m2 to ha.
*     SSW1 conceptually corresponds to equation CC1.

  SSWMinAES_(t_n(tCur,nCur))  ..

    sum(c_p_t_i(curcrops(waterStrips),plot,till,intens), v_cropHa(waterStrips,plot,till,intens,tCur,%nCur%) )

                =g=     ( p_LandAlongSurfaceWaters *  p_SSWMinWidthAES  /10000 )        *  v_triggerAes("AreaSSW","",tCur,nCur)  ;

* --- (SSW2) Minimum area of strips along surface waters dervided from meters along surface water and minimum width, converted from m2 to ha.
*     SSW2 conceptually corresponds to equation CC2.

  SSWMaxAES_(t_n(tCur,nCur)) ..

    sum(c_p_t_i(curCrops(waterStrips),plot,till,intens), v_cropHa(waterStrips,plot,till,intens,tCur,%nCur%) )

                 =l=   ( p_LandAlongSurfaceWaters *  p_SSWMaxWidthAES  /10000 )    *  v_triggerAes("AreaSSW","",tCur,nCur)  ;

* --- (SSW3) Calculate payments for strips

  aesPremSSW_(t_n(tCur,nCur))  ..

    v_aesPremSchemes("StripsWaterAES",tCur,nCur) =e= sum(c_p_t_i(curCrops(waterStrips),plot,till,intens),

                                                          v_cropHa(waterStrips,plot,till,intens,tCur,%nCur%) * p_aesPaySSW(waterStrips) );

* --- Summarizes different AES payments into single variable

  aesPrem_(t_n(tCur,nCur))  ..

    v_aesPrem(tCur,nCur) =e= sum(aesSchemes, v_aesPremSchemes(aesSchemes,tCur,nCur) );

model m_aes
      /
                  aesPrem_
                  aesPremDivRot_
                  triggerDivRotMaxcrop_
                  triggerDiVRotMax_
                  triggerDiVRotNumcrop_
                  triggerDiVRotNum_
                  sumTriggerDivRot_
                  triggerDivRotCropGroupMax_
                  triggerDivRotCropGroupMaxSingleT_
                  triggerDivRotCropGroupMin_
                  triggerDivRotCropGroupMinSingleT_
                  FloStrMaxArabLand_
                  aesPremFloStr_

                  CCMaxAES_
                  CCMinAES_
                  aesPremCC_

                  SSWMaxAES_
                  SSWMinAES_
                  aesPremSSW_

                  /;
