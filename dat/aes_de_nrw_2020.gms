********************************************************************************
$ontext

   FARMDYN project

   GAMS file : aes_de_nrw_2020.GMS

   @purpose  : Data for agri-environmental schemes in NRW, status 2020
   @author   : Till Kuhn
   @date     : 24.06.20
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy :

$offtext
********************************************************************************
* --- Payments for different AES per ha based on
*     https://www.landwirtschaftskammer.de/foerderung/laendlicherraum/aum/index.htm

    p_aesPayDiVRot        = 90 ;

    p_aesPayFlowerStrips("flowerStrip")    = 1200;
    p_aesPayFlowerStrips("flowerStripGre") = 1200 - 380 ;


    p_aesPayCC("CCmustardAES")   = 97;
    p_aesPayCC("CCmustardAESGreening")   = 97 - 75;

*
* ---- Parameter/data and sets related to diverse crop rotation (DCR)
*

* --- Minimum number of crops required in rotation

    p_DivRotCropNum = 5 ;

* --- Minimum and maximum share of crops

    p_DivRotMax = 0.3 ;
    p_DivRotMin = 0.1 ;

* --- Sets and parameters linked to the requirements that certain groups of crops have to
*     be above or below a certain share of the arable land, e.g. maximum cereals on 66% of land,
*     minimum legumes of 10% of land.


    set cropGroupAESRestr "Restricted crop groups (DCR)" /cerealMax, legumeMin/;
    triggerAesDim(cropGroupAesRestr) = yes;

    set cropGroupAESMin(cropGroupAESRestr) "Crop groups with minimum requirement (DCR)" /legumeMin/ ;
    set cropGroupAESMax(cropGroupAESRestr) "Crop groups with maximum requirement (DCR)" /cerealMax/ ;

    set cropGroupAESRestrCrops (cropGroupAESRestr,crops) "Linking crop groups to crops"
                             /
                        (cerealMax).(set.cere)
                        (legumeMin).(set.leg)
                             /;

* --- Providing minimum and maximum shares of certain crop groups.

    p_DivRotGrouRestr("cerealMax") = 0.66 ;
    p_DivRotGrouRestr("legumeMin") = 0.1  ;

*
* --- Parameter/data and sets related to flower strips (FS)
*

* --- Maximum share of arable land for FS

    p_maxFloStr = 0.1 ;

*
* --- Parameters/data and sets related to catch crop (CC)
*

* --- Share of arable land in WFD area given in GUI

    p_ShareLandWFD = %ShareLandWFDarea% ;


* --- Maximum share of arable land in WFD area which is qualitifed for CC payements
*     under aes

    p_CCMaxAEs = 0.5 ;
    p_CCMinAES = 0.2 ;

* --- Data/parameters provided for surface waters strips (SSW)
*

    p_aesPaySSW("waterStrip") = 1100;
    p_aesPaySSW("waterStripGre") = 1100 - 380;

* --- Minimum and maximum width of strips along surface waters in meters

    p_SSWMinWidthAES = 5 ;
    p_SSWMaxWidthAES = 30 ;

    p_LandAlongSurfaceWaters = %MetersLandAlongSurfaceWaters% ;

*
* --- For FS, CC and SSW: Data on costs (p_costQuant, crops_de.gms) and field operations (p_crop_op_per_tilla, cropop_de.gms) are provided
*     here as they are NRW and not Germany specific.
*

*     For FS: assumption that FS stays for 5 years and is mowed twice a year. Management dervided based on
*     https://www.agrar.basf.de/Dokumente/Nachhaltigkeit/bluehstreifen-bluehflaechen.pdf
*     Seed cost are assumed to be 300 Euro per ha, devided on 5 years.
*     For analysis, data and assumptions need to be validated.

    p_costQuant("flowerStrip",till,intens,"seed")   = 300/5 ;

    p_crop_op_per_tilla("flowerStrip","plow","AUG2",till)          =  0.2 ;
    p_crop_op_per_tilla("flowerStrip","SeedBedCombi","AUG2",till)  =  0.2 ;
    p_crop_op_per_tilla("flowerStrip","sowmachine","AUG2",till)    =  0.2 ;
    p_crop_op_per_tilla("flowerStrip","mowing","MAR2",till)        =  1  ;
    p_crop_op_per_tilla("flowerStrip","mowing","AUG1",till)        =  1  ;

* --- Costs and field operations are the same for flower strip and Greening flower strip

    p_costQuant("FlowerStripGre",till,intens,inputs)  = p_costQuant("flowerStrip",till,intens,inputs)  ;
    p_crop_op_per_tilla("flowerStripGre",operation,labPeriod,till) = p_crop_op_per_tilla("flowerStrip",operation,labPeriod,till) ;

* --- For CC: Costs and crop operations are the same for "normal mustard" (definded in cropop_de,crop_de) and mustard for AES

    p_costQuant("CCmustardAES",till,intens,inputs)  = p_costQuant("CCmustard",till,intens,inputs);
    p_costQuant("CCmustardAESGreening",till,intens,inputs)  = p_costQuant("CCmustard",till,intens,inputs);

    p_crop_op_per_tilla("CCmustardAES",operation,labPeriod,till)         =  p_crop_op_per_tilla("CCmustard",operation,labPeriod,till);
    p_crop_op_per_tilla("CCmustardAESGreening",operation,labPeriod,till) =  p_crop_op_per_tilla("CCmustard",operation,labPeriod,till);

* --- For SSW: Asumption that grass is planted and renewed every 5 years. Once a year the strip is mowed.
*     For analysis, data and assumptions need to be validated.

    p_costQuant("waterStrip",till,intens,"seed")   = 300/5 ;

    p_crop_op_per_tilla("waterStrip","plow","AUG2",till)          =  0.2 ;
    p_crop_op_per_tilla("waterStrip","SeedBedCombi","AUG2",till)  =  0.2 ;
    p_crop_op_per_tilla("waterStrip","sowmachine","AUG2",till)    =  0.2 ;
    p_crop_op_per_tilla("waterStrip","mowing","JUL2",till)        =  1  ;

* --- Costs and field operations are the same for water strips and Greening water strip

    p_costQuant("waterStripGre",till,intens,inputs)  = p_costQuant("waterStrip",till,intens,inputs)  ;
    p_crop_op_per_tilla("waterStripGre",operation,labPeriod,till) = p_crop_op_per_tilla("waterStrip",operation,labPeriod,till) ;
