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


n20  .      SummerPeas                                                                43.6
n19  .      SummerPeas                                                                46.3
n18  .      SummerPeas                                                                41.6
n17  .      SummerPeas                                                                43
n16  .      SummerPeas                                                                46.5
n15  .      SummerPeas                                                                41
n14  .      SummerPeas                                                                34.2
n13  .      SummerPeas                                                                34.2
n12  .      SummerPeas                                                                37.9
n11  .      SummerPeas                                                                34.6
n10  .      SummerPeas                                                                43.7
n9   .     SummerPeas                                                                41
n8   .     SummerPeas                                                                31.8
n7   .     SummerPeas                                                                42.3
n6   .     SummerPeas                                                                35.4
n5   .     SummerPeas                                                                53.5
n4   .     SummerPeas                                                                49.3
n3   .     SummerPeas                                                                38.2
n2   .     SummerPeas                                                                48.7
n1   .     SummerPeas                                                                45.5
n20  .      Winterwheat                                                               86.9
n19  .      Winterwheat                                                               84
n18  .      Winterwheat                                                               76.3
n17  .      Winterwheat                                                               78.6
n16  .      Winterwheat                                                               89.5
n15  .      Winterwheat                                                               91.9
n14  .      Winterwheat                                                               89.4
n13  .      Winterwheat                                                               89.4
n12  .      Winterwheat                                                               82
n11  .      Winterwheat                                                               81.3
n10  .      Winterwheat                                                               89.6
n9   .     Winterwheat                                                               91
n8   .     Winterwheat                                                               78.6
n7   .     Winterwheat                                                               80.5
n6   .     Winterwheat                                                               87
n5   .     Winterwheat                                                               92.7
n4   .     Winterwheat                                                               82.2
n3   .     Winterwheat                                                               88.2
n2   .     Winterwheat                                                               97.8
n1   .     Winterwheat                                                               80
n20  .      Winterrye                                                                 58.2
n19  .      Winterrye                                                                 63.7
n18  .      Winterrye                                                                 55.4
n17  .      Winterrye                                                                 56.7
n16  .      Winterrye                                                                 65.9
n15  .      Winterrye                                                                 69.6
n14  .      Winterrye                                                                 83.5
n13  .      Winterrye                                                                 83.5
n12  .      Winterrye                                                                 53.4
n11  .      Winterrye                                                                 61.7
n10  .      Winterrye                                                                 66.5
n9   .     Winterrye                                                                 70.2
n8   .     Winterrye                                                                 53.2
n7   .     Winterrye                                                                 70.1
n6   .     Winterrye                                                                 74.2
n5   .     Winterrye                                                                 73.8
n4   .     Winterrye                                                                 69.3
n3   .     Winterrye                                                                 76
n2   .     Winterrye                                                                 82
n1   .     Winterrye                                                                 64.6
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
n20  .      SummerTriticale                                                           46.2
n19  .      SummerTriticale                                                           49.7
n18  .      SummerTriticale                                                           47.6
n17  .      SummerTriticale                                                           53.4
n16  .      SummerTriticale                                                           62.5
n15  .      SummerTriticale                                                           54.6
n14  .      SummerTriticale                                                           58.1
n13  .      SummerTriticale                                                           58.1
n12  .      SummerTriticale                                                           49.8
n11  .      SummerTriticale                                                           39.5
n10  .      SummerTriticale                                                           54.3
n9   .     SummerTriticale                                                           50.6
n8   .     SummerTriticale                                                           43.4
n7   .     SummerTriticale                                                           48
n6   .     SummerTriticale                                                           52.9
n5   .     SummerTriticale                                                           56
n4   .     SummerTriticale                                                           56.7
n3   .     SummerTriticale                                                           49.4
n2   .     SummerTriticale                                                           54.7
n1   .     SummerTriticale                                                           50.7
n20  .      SummerCere                                                               81.9
n19  .      SummerCere                                                               76.1
n18  .      SummerCere                                                               74.3
n17  .      SummerCere                                                               69.9
n16  .      SummerCere                                                               85.1
n15  .      SummerCere                                                               82.3
n14  .      SummerCere                                                               75.6
n13  .      SummerCere                                                               75.6
n12  .      SummerCere                                                               68.3
n11  .      SummerCere                                                               68.2
n10  .      SummerCere                                                               78.7
n9   .     SummerCere                                                                72.1
n8   .     SummerCere                                                                61.5
n7   .     SummerCere                                                                68.1
n6   .     SummerCere                                                                70.2
n5   .     SummerCere                                                                74.0
n4   .     SummerCere                                                                67.6
n3   .     SummerCere                                                                69.1
n2   .     SummerCere                                                                76.9
n1   .     SummerCere                                                                62.7
/
;

