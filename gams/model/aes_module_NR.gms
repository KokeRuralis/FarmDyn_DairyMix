$ontext

   FARMDYN project

   GAMS file : aes_module_NR.GMS

   @purpose  : Variables and equations related to Norwegian specific subsidy schemes

   @author   : L. Kokemohr
   @date     : 02.02.21
   @since    :
   @refDoc   :
   @seeAlso  :
   @calledBy : templ.gms

$offtext
********************************************************************************

*Set used to allocate between herds
set steps /step1*step6/;


* include Data
$include "%datdir%/%aesfile%.gms"


Variable
   v_aesPrem(t,n)              "Sum of subsidies in euro"
   v_subs(steps,t,n)           "Subsidies per step in euro"
   ;

Binary variable
   v_triggerUp(steps,t,n)      "trigger to determine last step"
   ;


*setting upper limits for v_subs per step
v_subs.up(steps,t,n) = (P_stepCows(steps) - P_stepCows(steps-1)$(not sameas(steps,"step1"))) * P_subsPerCowperStep(steps);
$$ifi not %dairyherd%==true v_subs.up(steps,t,n)=0;

Equations

   sumSub_(t,n)                "Summarizes total payments"
   subsRes_(steps,t,n)         "Restriction on subsidies per step"
   trigger1_(steps,t,n)        "trigger to determine last step"
;

* --- Summarizing all subsidies (value enters objective fundcion), subsidies per step deducted by subsidies for the last step

    sumSub_(tCur(t),nCur) $ t_n(t,nCur)  ..

           v_aesPrem(t,nCur)   =e=   sum (steps, v_subs(steps,t,nCur) - (1 - v_triggerup(steps,tCur,nCur))  * v_subs.up(steps,tCur,nCur)  );

$$iftheni.dh %dairyherd%==true

* --- Calculating subsidies per step
    subsRes_(steps,tCur(t),nCur) $ t_n(t,nCur)  ..

     v_subs(steps,tCur,nCur)


     =l= P_subsPerCowperStep(steps) *
* subsidies per step times animals in that step
    ( sum(curBreeds $herds_breeds("cows",curBreeds) ,v_sumherd("cows",curBreeds,tCur,%nCur%))- P_stepCows(steps-1)$(not sameas(steps,"step1")))
* relax constraint for last step that is deducted at the end
     +(1 - v_triggerup(steps,tCur,nCur))  * 100000
    ;


* --- upper level of steps, determine the threshold
    trigger1_(steps,tCur(t),nCur) $ t_n(t,nCur)..

    sum(curBreeds $herds_breeds("cows",curBreeds) ,v_sumherd("cows",curBreeds,tCur,nCur))
    - (1+p_stepCows(steps-1)$(not sameas(steps,"step1"))) * v_triggerup(steps,tCur,nCur) =g= 0;
    ;

$$endif.dh

model m_aes
      /
      sumSub_
$$iftheni.dh %dairyherd%==true
      subsRes_
      trigger1_
$$endif.dh
      /;
