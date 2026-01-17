********************************************************************************
$ontext

   FarmDyn project

   GAMS file : EMPTY.GMS

   @purpose  : Data and sets for GreenRelease technology
   @author   :
   @date     : 28.02.19
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy :

$offtext
********************************************************************************
* --- General:
*
*     Additional technology is included into set till, onmulti statement allows adding the element to already defined set.
*     Adding cropping technology requires to re-define crop operations and varialbe costs of crops for which technology is available.
*     This is included later in the code in p_machNeed and p_fieldWorkHourNeed, taken for new technology automatically into account.
*     Validation parameter allows to compare technology against normal (=plough) technology.
*
* ---- Technology specific:
*
*     The GreenRelease technology increases the effectiveness of plant protection products and lowers the needed
*     amount of active ingredients and potentially the needed numbers of application.
*

$onmulti

  set till / greenR / ;
*   c_p_t_i(potatoes,plot,"plough","normal") = No;
$offmulti

*
* ---- Include technology and relevant crop in c_p_t_i and c_t_i sets.
*
  c_p_t_i(potatoes,plot,"GreenR","normal") $ ( p_plotSize(plot)  $ curcrops(potatoes) ) = YES ;

*
* ---- Add the different tillage / intensity combination for potatoes to the tech-eval reporting paramaeter
*

  techEval_c_t_i(potatoes,till,intens) $ sum(plot,c_p_t_i(potatoes,plot,till,intens))   = YES ;

*
* --- Define crop operations for technology. Operations which differ between the technologies needs to be defined
*     technology specific here.
*     Generally, crop operations of the new technology have to be equal to the normal technology and only changes need
*     to be defined.

$onmulti

* --- Passages for herbicide WITHOUT GreenRelease: Assumption that additional to Fungicides in Phytophtora,
*     1 passage fungicide against Alternaria, 2 Herbicide application
*     11 passages against Phytophtora based on RWZ

   p_crop_op_per_till(potatoes,"Herb","jun2","plough",intens) $ sum(plot,c_p_t_i(potatoes,plot,"plough",intens)) =  2 ;
   p_crop_op_per_till(potatoes,"Herb","jul1","plough",intens) $ sum(plot,c_p_t_i(potatoes,plot,"plough",intens)) =  3 ;
   p_crop_op_per_till(potatoes,"Herb","jul2","plough",intens) $ sum(plot,c_p_t_i(potatoes,plot,"plough",intens)) =  3 ;
   p_crop_op_per_till(potatoes,"Herb","aug1","plough",intens) $ sum(plot,c_p_t_i(potatoes,plot,"plough",intens)) =  3 ;
   p_crop_op_per_till(potatoes,"Herb","aug2","plough",intens) $ sum(plot,c_p_t_i(potatoes,plot,"plough",intens)) =  3 ;

* --- Fungicide costs for standard potatoes WITHOUT Green derived from RWZ. 367 Euro for fungicides against Phytophtora,
*     40 Euro against Alternaria.

   p_costQuant(potatoes,"plough",intens,"Fung") =  32 + 123 + 145 + 41 + 26      + 40 ;

$offmulti

   Parameter p_GreenReleaseEff;
   Parameter p_GreenReleasePrice;

   $$setglobal GreenReleasePrice  24
   $$setglobal GreenReleaseEff    0.7

   p_GreenReleasePrice    =  %GreenReleasePrice%;
   p_GreenReleaseEff      =  %GreenReleaseEff%;

*
*  --- Define Crop operation in relation to new technology.
*


* --- All operations except pesticide application are the same for with/without GreenRelease.

   p_crop_op_per_till(potatoes,operation,labPeriod,"GreenR",intens) $ (not sameas (operation,"Herb") $ sum(plot,c_p_t_i(potatoes,plot,"GreenR",intens)) )
          =   p_crop_op_per_till(potatoes,operation,labPeriod,"plough",intens) ;

* --- Pesticide application differs WITH GreenRelease. 3 passages are always included for herbicide application and
*     fungicide against Alternaria.Number of passages with GreenRelease depends on reduction efficency. To avoid
*     e.g. 0-33 passages, round to the nearest integer value.

  p_crop_op_per_till(potatoes,"Herb","jun2","GreenR",intens)  $ sum(plot,c_p_t_i(potatoes,plot,"GreenR",intens))  =       round(2 * (1 - p_GreenReleaseEff)) ;
  p_crop_op_per_till(potatoes,"Herb","jul1","GreenR",intens)  $ sum(plot,c_p_t_i(potatoes,plot,"GreenR",intens))  = 1  +  round(2 * (1 - p_GreenReleaseEff)) ;
  p_crop_op_per_till(potatoes,"Herb","jul2","GreenR",intens)  $ sum(plot,c_p_t_i(potatoes,plot,"GreenR",intens))  = 1  +  round(2 * (1 - p_GreenReleaseEff)) ;
  p_crop_op_per_till(potatoes,"Herb","aug1","GreenR",intens)  $ sum(plot,c_p_t_i(potatoes,plot,"GreenR",intens))  =       round(3 * (1 - p_GreenReleaseEff)) ;
  p_crop_op_per_till(potatoes,"Herb","aug2","GreenR",intens)  $ sum(plot,c_p_t_i(potatoes,plot,"GreenR",intens))  = 1  +  round(2 * (1 - p_GreenReleaseEff)) ;


* --- Define input costs in realtions to new technology.
*

* --- All costs excpet fungicide costs are the same for with/without GreenRelease.
*

   p_costQuant(potatoes,"GreenR",intens,inputs) $ ( not sameas (inputs,"Fung"))
            = p_costQuant(potatoes,"plough",intens,inputs) ;

* --- Costs for fungicide WITH GreenRelease technology. Costs consists of 1) fungicide costs depending GreenRelease
*     reduction efficnency, 2) costs for GreenRelease itself depending on number of passages, and 3)
*

   p_costQuant(potatoes,"GreenR",intens,inputs) $  sameas (inputs,"Fung")
                          =    ( 32 + 123 + 145 + 41 + 26 ) * (1 -p_GreenReleaseEff)
                             +   ( sum( labPeriod, p_crop_op_per_till(potatoes,"Herb",labPeriod,"GreenR","normal")) - 3 ) * p_GreenReleasePrice
                                +   40
                                     ;
