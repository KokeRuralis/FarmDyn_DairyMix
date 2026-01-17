********************************************************************************
$ontext

   CAPRI project

   GAMS file : YIELDS_KOELN.GMS

   @purpose  :
   @author   :
   @date     : 07.06.22
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy :

$offtext
********************************************************************************

parameter p_yield(n,*) /
n20  .      SummerPeas                                                                 33.1
n19  .      SummerPeas                                                                 22.7
n18  .      SummerPeas                                                                 36
n17  .      SummerPeas                                                                 32.2
n16  .      SummerPeas                                                                 32
n15  .      SummerPeas                                                                 36.9
n14  .      SummerPeas                                                                 32
n13  .      SummerPeas                                                                 28.5
n12  .      SummerPeas                                                                 27.5
n11  .      SummerPeas                                                                 26.7
n10  .      SummerPeas                                                                 30.3
n9   .     SummerPeas                                                                  19.2
n8   .     SummerPeas                                                                  23.9
n7   .     SummerPeas                                                                  29.2
n6   .     SummerPeas                                                                  27.4
n5   .     SummerPeas                                                                  39.6
n4   .     SummerPeas                                                                  27.9
n3   .     SummerPeas                                                                  26
n2   .     SummerPeas                                                                  32.5
n1   .     SummerPeas                                                                  22.9
n20  .      Winterwheat                                                            77.3
n19  .      Winterwheat                                                            59.1
n18  .      Winterwheat                                                            74.8
n17  .      Winterwheat                                                            67.5
n16  .      Winterwheat                                                            88.2
n15  .      Winterwheat                                                            90.4
n14  .      Winterwheat                                                            84.1
n13  .      Winterwheat                                                            74.3
n12  .      Winterwheat                                                            66.7
n11  .      Winterwheat                                                            70.3
n10  .      Winterwheat                                                            79.5
n9   .     Winterwheat                                                             79.6
n8   .     Winterwheat                                                             60.6
n7   .     Winterwheat                                                             72.6
n6   .     Winterwheat                                                             74.4
n5   .     Winterwheat                                                             78.4
n4   .     Winterwheat                                                             63.3
n3   .     Winterwheat                                                             70.7
n2   .     Winterwheat                                                             77.8
n1   .     Winterwheat                                                             68.1
n20  .      Winterrye                                                                 54.6
n19  .      Winterrye                                                                 41.1
n18  .      Winterrye                                                                 52.9
n17  .      Winterrye                                                                 52
n16  .      Winterrye                                                                 60.8
n15  .      Winterrye                                                                 63.4
n14  .      Winterrye                                                                 66.5
n13  .      Winterrye                                                                 54.9
n12  .      Winterrye                                                                 42.8
n11  .      Winterrye                                                                 44.2
n10  .      Winterrye                                                                 54.3
n9   .     Winterrye                                                                 749.5
n8   .     Winterrye                                                                 538.2
n7   .     Winterrye                                                                 745.4
n6   .     Winterrye                                                                 747.5
n5   .     Winterrye                                                                 763.2
n4   .     Winterrye                                                                 648.5
n3   .     Winterrye                                                                 753.6
n2   .     Winterrye                                                                 866.4
n1   .     Winterrye                                                                 652.6

n20  .      WinterRape                                                                41.9
n19  .      WinterRape                                                                38.1
n18  .      WinterRape                                                                44.9
n17  .      WinterRape                                                                38.9
n16  .      WinterRape                                                                42.3
n15  .      WinterRape                                                                44.9
n14  .      WinterRape                                                                41.3
n13  .      WinterRape                                                                41.3
n12  .      WinterRape                                                                41.6
n11  .      WinterRape                                                                41.8
n10  .      WinterRape                                                                44.4
n9   .     WinterRape                                                                39.7
n8   .     WinterRape                                                                36.5
n7   .     WinterRape                                                                39
n6   .     WinterRape                                                                38.1
n5   .     WinterRape                                                                38.2
n4   .     WinterRape                                                                32.8
n3   .     WinterRape                                                                33.6
n2   .     WinterRape                                                                38.5
n1   .     WinterRape                                                                29.4
n20  .      SummerTriticale                                                        36.4
n19  .      SummerTriticale                                                        26
n18  .      SummerTriticale                                                        43.1
n17  .      SummerTriticale                                                        40.4
n16  .      SummerTriticale                                                        44.3
n15  .      SummerTriticale                                                        47.1
n14  .      SummerTriticale                                                        48.4
n13  .      SummerTriticale                                                        41.9
n12  .      SummerTriticale                                                        33.9
n11  .      SummerTriticale                                                        42.1
n10  .      SummerTriticale                                                        46.9
n9   .     SummerTriticale                                                         31
n8   .     SummerTriticale                                                         35.6
n7   .     SummerTriticale                                                         39.5
n6   .     SummerTriticale                                                         42.1
n5   .     SummerTriticale                                                         54
n4   .     SummerTriticale                                                         42.2
n3   .     SummerTriticale                                                         41.6
n2   .     SummerTriticale                                                         48
n1   .     SummerTriticale                                                         35.6
n20  .      SummerCere                                                             76.3
n19  .      SummerCere                                                             53.7
n18  .      SummerCere                                                             76.9
n17  .      SummerCere                                                             57.4
n16  .      SummerCere                                                             83.5
n15  .      SummerCere                                                             79.2
n14  .      SummerCere                                                             76.9
n13  .      SummerCere                                                             67.8
n12  .      SummerCere                                                             55.6
n11  .      SummerCere                                                             71.9
n10  .      SummerCere                                                             68.3
n9   .     SummerCere                                                              69.5
n8   .     SummerCere                                                              55.5
n7   .     SummerCere                                                              61.5
n6   .     SummerCere                                                              64.9
n5   .     SummerCere                                                              69.1
n4   .     SummerCere                                                              53.9
n3   .     SummerCere                                                              60.6
n2   .     SummerCere                                                              74.5
n1   .     SummerCere                                                              61.6
/
;

