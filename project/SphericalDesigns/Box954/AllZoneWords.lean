import SphericalDesigns.Box954.Stripes
import SphericalDesigns.Box954.ZonePrefixSound
import SphericalDesigns.Box954.Q00
import SphericalDesigns.Box954.Q01
import SphericalDesigns.Box954.Q02
import SphericalDesigns.Box954.Q03
import SphericalDesigns.Box954.Q04
import SphericalDesigns.Box954.Q05
import SphericalDesigns.Box954.Q06
import SphericalDesigns.Box954.Q07
import SphericalDesigns.Box954.Q08
import SphericalDesigns.Box954.Q09
import SphericalDesigns.Box954.Q10
import SphericalDesigns.Box954.Q11
import SphericalDesigns.Box954.Q12
import SphericalDesigns.Box954.Q13
import SphericalDesigns.Box954.Q14
import SphericalDesigns.Box954.Q15
import SphericalDesigns.Box954.Q16
import SphericalDesigns.Box954.Q17
import SphericalDesigns.Box954.Q18
import SphericalDesigns.Box954.Q19
import SphericalDesigns.Box954.Q20
import SphericalDesigns.Box954.Q21
import SphericalDesigns.Box954.Q22
import SphericalDesigns.Box954.Q23
import SphericalDesigns.Box954.Q24
import SphericalDesigns.Box954.Q25
import SphericalDesigns.Box954.Q26
import SphericalDesigns.Box954.Q27
import SphericalDesigns.Box954.Q28
import SphericalDesigns.Box954.Q29
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 2000000
private theorem pre0_0_0:Stripe (fun i=>goodCell 0 0 i=true) 0 25:=zp0_0_0
private theorem pre0_0_25:Stripe (fun i=>goodCell 0 0 i=true) 25 25:=zp0_0_25
private theorem pre0_0_50:Stripe (fun i=>goodCell 0 0 i=true) 50 25:=zp0_0_50
private theorem pre0_0_75:Stripe (fun i=>goodCell 0 0 i=true) 75 25:=zp0_0_75
private theorem pre0_0_100:Stripe (fun i=>goodCell 0 0 i=true) 100 25:=zp0_0_100
private theorem pre0_0_125:Stripe (fun i=>goodCell 0 0 i=true) 125 25:=zp0_0_125
private theorem pre0_0_150:Stripe (fun i=>goodCell 0 0 i=true) 150 25:=zp0_0_150
private theorem pre0_0_175:Stripe (fun i=>goodCell 0 0 i=true) 175 25:=zp0_0_175
private theorem pre0_0_200:Stripe (fun i=>goodCell 0 0 i=true) 200 25:=zp0_0_200
private theorem pre0_0_225:Stripe (fun i=>goodCell 0 0 i=true) 225 25:=zp0_0_225
private theorem whole0_0:Stripe (fun i=>goodCell 0 0 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_0_0 pre0_0_25) (Stripe.join pre0_0_50 (Stripe.join pre0_0_75 pre0_0_100))) (Stripe.join (Stripe.join pre0_0_125 pre0_0_150) (Stripe.join pre0_0_175 (Stripe.join pre0_0_200 pre0_0_225))))
private theorem w0_0(p:Fin 4):zoneWord 0 p.val 0=zoneAmt 0 p.val 0:=zoneFromSteps _ _ _ zpStart0_0 (by simpa [Stripe] using whole0_0) (zpEnd0_0 p)
private theorem pre0_1_0:Stripe (fun i=>goodCell 0 1 i=true) 0 25:=zp0_1_0
private theorem pre0_1_25:Stripe (fun i=>goodCell 0 1 i=true) 25 25:=zp0_1_25
private theorem pre0_1_50:Stripe (fun i=>goodCell 0 1 i=true) 50 25:=zp0_1_50
private theorem pre0_1_75:Stripe (fun i=>goodCell 0 1 i=true) 75 25:=zp0_1_75
private theorem pre0_1_100:Stripe (fun i=>goodCell 0 1 i=true) 100 25:=zp0_1_100
private theorem pre0_1_125:Stripe (fun i=>goodCell 0 1 i=true) 125 25:=zp0_1_125
private theorem pre0_1_150:Stripe (fun i=>goodCell 0 1 i=true) 150 25:=zp0_1_150
private theorem pre0_1_175:Stripe (fun i=>goodCell 0 1 i=true) 175 25:=zp0_1_175
private theorem pre0_1_200:Stripe (fun i=>goodCell 0 1 i=true) 200 25:=zp0_1_200
private theorem pre0_1_225:Stripe (fun i=>goodCell 0 1 i=true) 225 25:=zp0_1_225
private theorem whole0_1:Stripe (fun i=>goodCell 0 1 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_1_0 pre0_1_25) (Stripe.join pre0_1_50 (Stripe.join pre0_1_75 pre0_1_100))) (Stripe.join (Stripe.join pre0_1_125 pre0_1_150) (Stripe.join pre0_1_175 (Stripe.join pre0_1_200 pre0_1_225))))
private theorem w0_1(p:Fin 4):zoneWord 0 p.val 1=zoneAmt 0 p.val 1:=zoneFromSteps _ _ _ zpStart0_1 (by simpa [Stripe] using whole0_1) (zpEnd0_1 p)
private theorem pre0_2_0:Stripe (fun i=>goodCell 0 2 i=true) 0 25:=zp0_2_0
private theorem pre0_2_25:Stripe (fun i=>goodCell 0 2 i=true) 25 25:=zp0_2_25
private theorem pre0_2_50:Stripe (fun i=>goodCell 0 2 i=true) 50 25:=zp0_2_50
private theorem pre0_2_75:Stripe (fun i=>goodCell 0 2 i=true) 75 25:=zp0_2_75
private theorem pre0_2_100:Stripe (fun i=>goodCell 0 2 i=true) 100 25:=zp0_2_100
private theorem pre0_2_125:Stripe (fun i=>goodCell 0 2 i=true) 125 25:=zp0_2_125
private theorem pre0_2_150:Stripe (fun i=>goodCell 0 2 i=true) 150 25:=zp0_2_150
private theorem pre0_2_175:Stripe (fun i=>goodCell 0 2 i=true) 175 25:=zp0_2_175
private theorem pre0_2_200:Stripe (fun i=>goodCell 0 2 i=true) 200 25:=zp0_2_200
private theorem pre0_2_225:Stripe (fun i=>goodCell 0 2 i=true) 225 25:=zp0_2_225
private theorem whole0_2:Stripe (fun i=>goodCell 0 2 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_2_0 pre0_2_25) (Stripe.join pre0_2_50 (Stripe.join pre0_2_75 pre0_2_100))) (Stripe.join (Stripe.join pre0_2_125 pre0_2_150) (Stripe.join pre0_2_175 (Stripe.join pre0_2_200 pre0_2_225))))
private theorem w0_2(p:Fin 4):zoneWord 0 p.val 2=zoneAmt 0 p.val 2:=zoneFromSteps _ _ _ zpStart0_2 (by simpa [Stripe] using whole0_2) (zpEnd0_2 p)
private theorem pre0_3_0:Stripe (fun i=>goodCell 0 3 i=true) 0 25:=zp0_3_0
private theorem pre0_3_25:Stripe (fun i=>goodCell 0 3 i=true) 25 25:=zp0_3_25
private theorem pre0_3_50:Stripe (fun i=>goodCell 0 3 i=true) 50 25:=zp0_3_50
private theorem pre0_3_75:Stripe (fun i=>goodCell 0 3 i=true) 75 25:=zp0_3_75
private theorem pre0_3_100:Stripe (fun i=>goodCell 0 3 i=true) 100 25:=zp0_3_100
private theorem pre0_3_125:Stripe (fun i=>goodCell 0 3 i=true) 125 25:=zp0_3_125
private theorem pre0_3_150:Stripe (fun i=>goodCell 0 3 i=true) 150 25:=zp0_3_150
private theorem pre0_3_175:Stripe (fun i=>goodCell 0 3 i=true) 175 25:=zp0_3_175
private theorem pre0_3_200:Stripe (fun i=>goodCell 0 3 i=true) 200 25:=zp0_3_200
private theorem pre0_3_225:Stripe (fun i=>goodCell 0 3 i=true) 225 25:=zp0_3_225
private theorem whole0_3:Stripe (fun i=>goodCell 0 3 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_3_0 pre0_3_25) (Stripe.join pre0_3_50 (Stripe.join pre0_3_75 pre0_3_100))) (Stripe.join (Stripe.join pre0_3_125 pre0_3_150) (Stripe.join pre0_3_175 (Stripe.join pre0_3_200 pre0_3_225))))
private theorem w0_3(p:Fin 4):zoneWord 0 p.val 3=zoneAmt 0 p.val 3:=zoneFromSteps _ _ _ zpStart0_3 (by simpa [Stripe] using whole0_3) (zpEnd0_3 p)
private theorem pre0_4_0:Stripe (fun i=>goodCell 0 4 i=true) 0 25:=zp0_4_0
private theorem pre0_4_25:Stripe (fun i=>goodCell 0 4 i=true) 25 25:=zp0_4_25
private theorem pre0_4_50:Stripe (fun i=>goodCell 0 4 i=true) 50 25:=zp0_4_50
private theorem pre0_4_75:Stripe (fun i=>goodCell 0 4 i=true) 75 25:=zp0_4_75
private theorem pre0_4_100:Stripe (fun i=>goodCell 0 4 i=true) 100 25:=zp0_4_100
private theorem pre0_4_125:Stripe (fun i=>goodCell 0 4 i=true) 125 25:=zp0_4_125
private theorem pre0_4_150:Stripe (fun i=>goodCell 0 4 i=true) 150 25:=zp0_4_150
private theorem pre0_4_175:Stripe (fun i=>goodCell 0 4 i=true) 175 25:=zp0_4_175
private theorem pre0_4_200:Stripe (fun i=>goodCell 0 4 i=true) 200 25:=zp0_4_200
private theorem pre0_4_225:Stripe (fun i=>goodCell 0 4 i=true) 225 25:=zp0_4_225
private theorem whole0_4:Stripe (fun i=>goodCell 0 4 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_4_0 pre0_4_25) (Stripe.join pre0_4_50 (Stripe.join pre0_4_75 pre0_4_100))) (Stripe.join (Stripe.join pre0_4_125 pre0_4_150) (Stripe.join pre0_4_175 (Stripe.join pre0_4_200 pre0_4_225))))
private theorem w0_4(p:Fin 4):zoneWord 0 p.val 4=zoneAmt 0 p.val 4:=zoneFromSteps _ _ _ zpStart0_4 (by simpa [Stripe] using whole0_4) (zpEnd0_4 p)
private theorem pre0_5_0:Stripe (fun i=>goodCell 0 5 i=true) 0 25:=zp0_5_0
private theorem pre0_5_25:Stripe (fun i=>goodCell 0 5 i=true) 25 25:=zp0_5_25
private theorem pre0_5_50:Stripe (fun i=>goodCell 0 5 i=true) 50 25:=zp0_5_50
private theorem pre0_5_75:Stripe (fun i=>goodCell 0 5 i=true) 75 25:=zp0_5_75
private theorem pre0_5_100:Stripe (fun i=>goodCell 0 5 i=true) 100 25:=zp0_5_100
private theorem pre0_5_125:Stripe (fun i=>goodCell 0 5 i=true) 125 25:=zp0_5_125
private theorem pre0_5_150:Stripe (fun i=>goodCell 0 5 i=true) 150 25:=zp0_5_150
private theorem pre0_5_175:Stripe (fun i=>goodCell 0 5 i=true) 175 25:=zp0_5_175
private theorem pre0_5_200:Stripe (fun i=>goodCell 0 5 i=true) 200 25:=zp0_5_200
private theorem pre0_5_225:Stripe (fun i=>goodCell 0 5 i=true) 225 25:=zp0_5_225
private theorem whole0_5:Stripe (fun i=>goodCell 0 5 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_5_0 pre0_5_25) (Stripe.join pre0_5_50 (Stripe.join pre0_5_75 pre0_5_100))) (Stripe.join (Stripe.join pre0_5_125 pre0_5_150) (Stripe.join pre0_5_175 (Stripe.join pre0_5_200 pre0_5_225))))
private theorem w0_5(p:Fin 4):zoneWord 0 p.val 5=zoneAmt 0 p.val 5:=zoneFromSteps _ _ _ zpStart0_5 (by simpa [Stripe] using whole0_5) (zpEnd0_5 p)
private theorem pre0_6_0:Stripe (fun i=>goodCell 0 6 i=true) 0 25:=zp0_6_0
private theorem pre0_6_25:Stripe (fun i=>goodCell 0 6 i=true) 25 25:=zp0_6_25
private theorem pre0_6_50:Stripe (fun i=>goodCell 0 6 i=true) 50 25:=zp0_6_50
private theorem pre0_6_75:Stripe (fun i=>goodCell 0 6 i=true) 75 25:=zp0_6_75
private theorem pre0_6_100:Stripe (fun i=>goodCell 0 6 i=true) 100 25:=zp0_6_100
private theorem pre0_6_125:Stripe (fun i=>goodCell 0 6 i=true) 125 25:=zp0_6_125
private theorem pre0_6_150:Stripe (fun i=>goodCell 0 6 i=true) 150 25:=zp0_6_150
private theorem pre0_6_175:Stripe (fun i=>goodCell 0 6 i=true) 175 25:=zp0_6_175
private theorem pre0_6_200:Stripe (fun i=>goodCell 0 6 i=true) 200 25:=zp0_6_200
private theorem pre0_6_225:Stripe (fun i=>goodCell 0 6 i=true) 225 25:=zp0_6_225
private theorem whole0_6:Stripe (fun i=>goodCell 0 6 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_6_0 pre0_6_25) (Stripe.join pre0_6_50 (Stripe.join pre0_6_75 pre0_6_100))) (Stripe.join (Stripe.join pre0_6_125 pre0_6_150) (Stripe.join pre0_6_175 (Stripe.join pre0_6_200 pre0_6_225))))
private theorem w0_6(p:Fin 4):zoneWord 0 p.val 6=zoneAmt 0 p.val 6:=zoneFromSteps _ _ _ zpStart0_6 (by simpa [Stripe] using whole0_6) (zpEnd0_6 p)
private theorem pre0_7_0:Stripe (fun i=>goodCell 0 7 i=true) 0 25:=zp0_7_0
private theorem pre0_7_25:Stripe (fun i=>goodCell 0 7 i=true) 25 25:=zp0_7_25
private theorem pre0_7_50:Stripe (fun i=>goodCell 0 7 i=true) 50 25:=zp0_7_50
private theorem pre0_7_75:Stripe (fun i=>goodCell 0 7 i=true) 75 25:=zp0_7_75
private theorem pre0_7_100:Stripe (fun i=>goodCell 0 7 i=true) 100 25:=zp0_7_100
private theorem pre0_7_125:Stripe (fun i=>goodCell 0 7 i=true) 125 25:=zp0_7_125
private theorem pre0_7_150:Stripe (fun i=>goodCell 0 7 i=true) 150 25:=zp0_7_150
private theorem pre0_7_175:Stripe (fun i=>goodCell 0 7 i=true) 175 25:=zp0_7_175
private theorem pre0_7_200:Stripe (fun i=>goodCell 0 7 i=true) 200 25:=zp0_7_200
private theorem pre0_7_225:Stripe (fun i=>goodCell 0 7 i=true) 225 25:=zp0_7_225
private theorem whole0_7:Stripe (fun i=>goodCell 0 7 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_7_0 pre0_7_25) (Stripe.join pre0_7_50 (Stripe.join pre0_7_75 pre0_7_100))) (Stripe.join (Stripe.join pre0_7_125 pre0_7_150) (Stripe.join pre0_7_175 (Stripe.join pre0_7_200 pre0_7_225))))
private theorem w0_7(p:Fin 4):zoneWord 0 p.val 7=zoneAmt 0 p.val 7:=zoneFromSteps _ _ _ zpStart0_7 (by simpa [Stripe] using whole0_7) (zpEnd0_7 p)
private theorem pre0_8_0:Stripe (fun i=>goodCell 0 8 i=true) 0 25:=zp0_8_0
private theorem pre0_8_25:Stripe (fun i=>goodCell 0 8 i=true) 25 25:=zp0_8_25
private theorem pre0_8_50:Stripe (fun i=>goodCell 0 8 i=true) 50 25:=zp0_8_50
private theorem pre0_8_75:Stripe (fun i=>goodCell 0 8 i=true) 75 25:=zp0_8_75
private theorem pre0_8_100:Stripe (fun i=>goodCell 0 8 i=true) 100 25:=zp0_8_100
private theorem pre0_8_125:Stripe (fun i=>goodCell 0 8 i=true) 125 25:=zp0_8_125
private theorem pre0_8_150:Stripe (fun i=>goodCell 0 8 i=true) 150 25:=zp0_8_150
private theorem pre0_8_175:Stripe (fun i=>goodCell 0 8 i=true) 175 25:=zp0_8_175
private theorem pre0_8_200:Stripe (fun i=>goodCell 0 8 i=true) 200 25:=zp0_8_200
private theorem pre0_8_225:Stripe (fun i=>goodCell 0 8 i=true) 225 25:=zp0_8_225
private theorem whole0_8:Stripe (fun i=>goodCell 0 8 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_8_0 pre0_8_25) (Stripe.join pre0_8_50 (Stripe.join pre0_8_75 pre0_8_100))) (Stripe.join (Stripe.join pre0_8_125 pre0_8_150) (Stripe.join pre0_8_175 (Stripe.join pre0_8_200 pre0_8_225))))
private theorem w0_8(p:Fin 4):zoneWord 0 p.val 8=zoneAmt 0 p.val 8:=zoneFromSteps _ _ _ zpStart0_8 (by simpa [Stripe] using whole0_8) (zpEnd0_8 p)
private theorem pre0_9_0:Stripe (fun i=>goodCell 0 9 i=true) 0 25:=zp0_9_0
private theorem pre0_9_25:Stripe (fun i=>goodCell 0 9 i=true) 25 25:=zp0_9_25
private theorem pre0_9_50:Stripe (fun i=>goodCell 0 9 i=true) 50 25:=zp0_9_50
private theorem pre0_9_75:Stripe (fun i=>goodCell 0 9 i=true) 75 25:=zp0_9_75
private theorem pre0_9_100:Stripe (fun i=>goodCell 0 9 i=true) 100 25:=zp0_9_100
private theorem pre0_9_125:Stripe (fun i=>goodCell 0 9 i=true) 125 25:=zp0_9_125
private theorem pre0_9_150:Stripe (fun i=>goodCell 0 9 i=true) 150 25:=zp0_9_150
private theorem pre0_9_175:Stripe (fun i=>goodCell 0 9 i=true) 175 25:=zp0_9_175
private theorem pre0_9_200:Stripe (fun i=>goodCell 0 9 i=true) 200 25:=zp0_9_200
private theorem pre0_9_225:Stripe (fun i=>goodCell 0 9 i=true) 225 25:=zp0_9_225
private theorem whole0_9:Stripe (fun i=>goodCell 0 9 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_9_0 pre0_9_25) (Stripe.join pre0_9_50 (Stripe.join pre0_9_75 pre0_9_100))) (Stripe.join (Stripe.join pre0_9_125 pre0_9_150) (Stripe.join pre0_9_175 (Stripe.join pre0_9_200 pre0_9_225))))
private theorem w0_9(p:Fin 4):zoneWord 0 p.val 9=zoneAmt 0 p.val 9:=zoneFromSteps _ _ _ zpStart0_9 (by simpa [Stripe] using whole0_9) (zpEnd0_9 p)
private theorem pre0_10_0:Stripe (fun i=>goodCell 0 10 i=true) 0 25:=zp0_10_0
private theorem pre0_10_25:Stripe (fun i=>goodCell 0 10 i=true) 25 25:=zp0_10_25
private theorem pre0_10_50:Stripe (fun i=>goodCell 0 10 i=true) 50 25:=zp0_10_50
private theorem pre0_10_75:Stripe (fun i=>goodCell 0 10 i=true) 75 25:=zp0_10_75
private theorem pre0_10_100:Stripe (fun i=>goodCell 0 10 i=true) 100 25:=zp0_10_100
private theorem pre0_10_125:Stripe (fun i=>goodCell 0 10 i=true) 125 25:=zp0_10_125
private theorem pre0_10_150:Stripe (fun i=>goodCell 0 10 i=true) 150 25:=zp0_10_150
private theorem pre0_10_175:Stripe (fun i=>goodCell 0 10 i=true) 175 25:=zp0_10_175
private theorem pre0_10_200:Stripe (fun i=>goodCell 0 10 i=true) 200 25:=zp0_10_200
private theorem pre0_10_225:Stripe (fun i=>goodCell 0 10 i=true) 225 25:=zp0_10_225
private theorem whole0_10:Stripe (fun i=>goodCell 0 10 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_10_0 pre0_10_25) (Stripe.join pre0_10_50 (Stripe.join pre0_10_75 pre0_10_100))) (Stripe.join (Stripe.join pre0_10_125 pre0_10_150) (Stripe.join pre0_10_175 (Stripe.join pre0_10_200 pre0_10_225))))
private theorem w0_10(p:Fin 4):zoneWord 0 p.val 10=zoneAmt 0 p.val 10:=zoneFromSteps _ _ _ zpStart0_10 (by simpa [Stripe] using whole0_10) (zpEnd0_10 p)
private theorem pre0_11_0:Stripe (fun i=>goodCell 0 11 i=true) 0 25:=zp0_11_0
private theorem pre0_11_25:Stripe (fun i=>goodCell 0 11 i=true) 25 25:=zp0_11_25
private theorem pre0_11_50:Stripe (fun i=>goodCell 0 11 i=true) 50 25:=zp0_11_50
private theorem pre0_11_75:Stripe (fun i=>goodCell 0 11 i=true) 75 25:=zp0_11_75
private theorem pre0_11_100:Stripe (fun i=>goodCell 0 11 i=true) 100 25:=zp0_11_100
private theorem pre0_11_125:Stripe (fun i=>goodCell 0 11 i=true) 125 25:=zp0_11_125
private theorem pre0_11_150:Stripe (fun i=>goodCell 0 11 i=true) 150 25:=zp0_11_150
private theorem pre0_11_175:Stripe (fun i=>goodCell 0 11 i=true) 175 25:=zp0_11_175
private theorem pre0_11_200:Stripe (fun i=>goodCell 0 11 i=true) 200 25:=zp0_11_200
private theorem pre0_11_225:Stripe (fun i=>goodCell 0 11 i=true) 225 25:=zp0_11_225
private theorem whole0_11:Stripe (fun i=>goodCell 0 11 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_11_0 pre0_11_25) (Stripe.join pre0_11_50 (Stripe.join pre0_11_75 pre0_11_100))) (Stripe.join (Stripe.join pre0_11_125 pre0_11_150) (Stripe.join pre0_11_175 (Stripe.join pre0_11_200 pre0_11_225))))
private theorem w0_11(p:Fin 4):zoneWord 0 p.val 11=zoneAmt 0 p.val 11:=zoneFromSteps _ _ _ zpStart0_11 (by simpa [Stripe] using whole0_11) (zpEnd0_11 p)
private theorem pre0_12_0:Stripe (fun i=>goodCell 0 12 i=true) 0 25:=zp0_12_0
private theorem pre0_12_25:Stripe (fun i=>goodCell 0 12 i=true) 25 25:=zp0_12_25
private theorem pre0_12_50:Stripe (fun i=>goodCell 0 12 i=true) 50 25:=zp0_12_50
private theorem pre0_12_75:Stripe (fun i=>goodCell 0 12 i=true) 75 25:=zp0_12_75
private theorem pre0_12_100:Stripe (fun i=>goodCell 0 12 i=true) 100 25:=zp0_12_100
private theorem pre0_12_125:Stripe (fun i=>goodCell 0 12 i=true) 125 25:=zp0_12_125
private theorem pre0_12_150:Stripe (fun i=>goodCell 0 12 i=true) 150 25:=zp0_12_150
private theorem pre0_12_175:Stripe (fun i=>goodCell 0 12 i=true) 175 25:=zp0_12_175
private theorem pre0_12_200:Stripe (fun i=>goodCell 0 12 i=true) 200 25:=zp0_12_200
private theorem pre0_12_225:Stripe (fun i=>goodCell 0 12 i=true) 225 25:=zp0_12_225
private theorem whole0_12:Stripe (fun i=>goodCell 0 12 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_12_0 pre0_12_25) (Stripe.join pre0_12_50 (Stripe.join pre0_12_75 pre0_12_100))) (Stripe.join (Stripe.join pre0_12_125 pre0_12_150) (Stripe.join pre0_12_175 (Stripe.join pre0_12_200 pre0_12_225))))
private theorem w0_12(p:Fin 4):zoneWord 0 p.val 12=zoneAmt 0 p.val 12:=zoneFromSteps _ _ _ zpStart0_12 (by simpa [Stripe] using whole0_12) (zpEnd0_12 p)
private theorem pre0_13_0:Stripe (fun i=>goodCell 0 13 i=true) 0 25:=zp0_13_0
private theorem pre0_13_25:Stripe (fun i=>goodCell 0 13 i=true) 25 25:=zp0_13_25
private theorem pre0_13_50:Stripe (fun i=>goodCell 0 13 i=true) 50 25:=zp0_13_50
private theorem pre0_13_75:Stripe (fun i=>goodCell 0 13 i=true) 75 25:=zp0_13_75
private theorem pre0_13_100:Stripe (fun i=>goodCell 0 13 i=true) 100 25:=zp0_13_100
private theorem pre0_13_125:Stripe (fun i=>goodCell 0 13 i=true) 125 25:=zp0_13_125
private theorem pre0_13_150:Stripe (fun i=>goodCell 0 13 i=true) 150 25:=zp0_13_150
private theorem pre0_13_175:Stripe (fun i=>goodCell 0 13 i=true) 175 25:=zp0_13_175
private theorem pre0_13_200:Stripe (fun i=>goodCell 0 13 i=true) 200 25:=zp0_13_200
private theorem pre0_13_225:Stripe (fun i=>goodCell 0 13 i=true) 225 25:=zp0_13_225
private theorem whole0_13:Stripe (fun i=>goodCell 0 13 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_13_0 pre0_13_25) (Stripe.join pre0_13_50 (Stripe.join pre0_13_75 pre0_13_100))) (Stripe.join (Stripe.join pre0_13_125 pre0_13_150) (Stripe.join pre0_13_175 (Stripe.join pre0_13_200 pre0_13_225))))
private theorem w0_13(p:Fin 4):zoneWord 0 p.val 13=zoneAmt 0 p.val 13:=zoneFromSteps _ _ _ zpStart0_13 (by simpa [Stripe] using whole0_13) (zpEnd0_13 p)
private theorem pre0_14_0:Stripe (fun i=>goodCell 0 14 i=true) 0 25:=zp0_14_0
private theorem pre0_14_25:Stripe (fun i=>goodCell 0 14 i=true) 25 25:=zp0_14_25
private theorem pre0_14_50:Stripe (fun i=>goodCell 0 14 i=true) 50 25:=zp0_14_50
private theorem pre0_14_75:Stripe (fun i=>goodCell 0 14 i=true) 75 25:=zp0_14_75
private theorem pre0_14_100:Stripe (fun i=>goodCell 0 14 i=true) 100 25:=zp0_14_100
private theorem pre0_14_125:Stripe (fun i=>goodCell 0 14 i=true) 125 25:=zp0_14_125
private theorem pre0_14_150:Stripe (fun i=>goodCell 0 14 i=true) 150 25:=zp0_14_150
private theorem pre0_14_175:Stripe (fun i=>goodCell 0 14 i=true) 175 25:=zp0_14_175
private theorem pre0_14_200:Stripe (fun i=>goodCell 0 14 i=true) 200 25:=zp0_14_200
private theorem pre0_14_225:Stripe (fun i=>goodCell 0 14 i=true) 225 25:=zp0_14_225
private theorem whole0_14:Stripe (fun i=>goodCell 0 14 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre0_14_0 pre0_14_25) (Stripe.join pre0_14_50 (Stripe.join pre0_14_75 pre0_14_100))) (Stripe.join (Stripe.join pre0_14_125 pre0_14_150) (Stripe.join pre0_14_175 (Stripe.join pre0_14_200 pre0_14_225))))
private theorem w0_14(p:Fin 4):zoneWord 0 p.val 14=zoneAmt 0 p.val 14:=zoneFromSteps _ _ _ zpStart0_14 (by simpa [Stripe] using whole0_14) (zpEnd0_14 p)
private theorem pre1_0_0:Stripe (fun i=>goodCell 1 0 i=true) 0 25:=zp1_0_0
private theorem pre1_0_25:Stripe (fun i=>goodCell 1 0 i=true) 25 25:=zp1_0_25
private theorem pre1_0_50:Stripe (fun i=>goodCell 1 0 i=true) 50 25:=zp1_0_50
private theorem pre1_0_75:Stripe (fun i=>goodCell 1 0 i=true) 75 25:=zp1_0_75
private theorem pre1_0_100:Stripe (fun i=>goodCell 1 0 i=true) 100 25:=zp1_0_100
private theorem pre1_0_125:Stripe (fun i=>goodCell 1 0 i=true) 125 25:=zp1_0_125
private theorem pre1_0_150:Stripe (fun i=>goodCell 1 0 i=true) 150 25:=zp1_0_150
private theorem pre1_0_175:Stripe (fun i=>goodCell 1 0 i=true) 175 25:=zp1_0_175
private theorem pre1_0_200:Stripe (fun i=>goodCell 1 0 i=true) 200 25:=zp1_0_200
private theorem pre1_0_225:Stripe (fun i=>goodCell 1 0 i=true) 225 25:=zp1_0_225
private theorem whole1_0:Stripe (fun i=>goodCell 1 0 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_0_0 pre1_0_25) (Stripe.join pre1_0_50 (Stripe.join pre1_0_75 pre1_0_100))) (Stripe.join (Stripe.join pre1_0_125 pre1_0_150) (Stripe.join pre1_0_175 (Stripe.join pre1_0_200 pre1_0_225))))
private theorem w1_0(p:Fin 4):zoneWord 1 p.val 0=zoneAmt 1 p.val 0:=zoneFromSteps _ _ _ zpStart1_0 (by simpa [Stripe] using whole1_0) (zpEnd1_0 p)
private theorem pre1_1_0:Stripe (fun i=>goodCell 1 1 i=true) 0 25:=zp1_1_0
private theorem pre1_1_25:Stripe (fun i=>goodCell 1 1 i=true) 25 25:=zp1_1_25
private theorem pre1_1_50:Stripe (fun i=>goodCell 1 1 i=true) 50 25:=zp1_1_50
private theorem pre1_1_75:Stripe (fun i=>goodCell 1 1 i=true) 75 25:=zp1_1_75
private theorem pre1_1_100:Stripe (fun i=>goodCell 1 1 i=true) 100 25:=zp1_1_100
private theorem pre1_1_125:Stripe (fun i=>goodCell 1 1 i=true) 125 25:=zp1_1_125
private theorem pre1_1_150:Stripe (fun i=>goodCell 1 1 i=true) 150 25:=zp1_1_150
private theorem pre1_1_175:Stripe (fun i=>goodCell 1 1 i=true) 175 25:=zp1_1_175
private theorem pre1_1_200:Stripe (fun i=>goodCell 1 1 i=true) 200 25:=zp1_1_200
private theorem pre1_1_225:Stripe (fun i=>goodCell 1 1 i=true) 225 25:=zp1_1_225
private theorem whole1_1:Stripe (fun i=>goodCell 1 1 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_1_0 pre1_1_25) (Stripe.join pre1_1_50 (Stripe.join pre1_1_75 pre1_1_100))) (Stripe.join (Stripe.join pre1_1_125 pre1_1_150) (Stripe.join pre1_1_175 (Stripe.join pre1_1_200 pre1_1_225))))
private theorem w1_1(p:Fin 4):zoneWord 1 p.val 1=zoneAmt 1 p.val 1:=zoneFromSteps _ _ _ zpStart1_1 (by simpa [Stripe] using whole1_1) (zpEnd1_1 p)
private theorem pre1_2_0:Stripe (fun i=>goodCell 1 2 i=true) 0 25:=zp1_2_0
private theorem pre1_2_25:Stripe (fun i=>goodCell 1 2 i=true) 25 25:=zp1_2_25
private theorem pre1_2_50:Stripe (fun i=>goodCell 1 2 i=true) 50 25:=zp1_2_50
private theorem pre1_2_75:Stripe (fun i=>goodCell 1 2 i=true) 75 25:=zp1_2_75
private theorem pre1_2_100:Stripe (fun i=>goodCell 1 2 i=true) 100 25:=zp1_2_100
private theorem pre1_2_125:Stripe (fun i=>goodCell 1 2 i=true) 125 25:=zp1_2_125
private theorem pre1_2_150:Stripe (fun i=>goodCell 1 2 i=true) 150 25:=zp1_2_150
private theorem pre1_2_175:Stripe (fun i=>goodCell 1 2 i=true) 175 25:=zp1_2_175
private theorem pre1_2_200:Stripe (fun i=>goodCell 1 2 i=true) 200 25:=zp1_2_200
private theorem pre1_2_225:Stripe (fun i=>goodCell 1 2 i=true) 225 25:=zp1_2_225
private theorem whole1_2:Stripe (fun i=>goodCell 1 2 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_2_0 pre1_2_25) (Stripe.join pre1_2_50 (Stripe.join pre1_2_75 pre1_2_100))) (Stripe.join (Stripe.join pre1_2_125 pre1_2_150) (Stripe.join pre1_2_175 (Stripe.join pre1_2_200 pre1_2_225))))
private theorem w1_2(p:Fin 4):zoneWord 1 p.val 2=zoneAmt 1 p.val 2:=zoneFromSteps _ _ _ zpStart1_2 (by simpa [Stripe] using whole1_2) (zpEnd1_2 p)
private theorem pre1_3_0:Stripe (fun i=>goodCell 1 3 i=true) 0 25:=zp1_3_0
private theorem pre1_3_25:Stripe (fun i=>goodCell 1 3 i=true) 25 25:=zp1_3_25
private theorem pre1_3_50:Stripe (fun i=>goodCell 1 3 i=true) 50 25:=zp1_3_50
private theorem pre1_3_75:Stripe (fun i=>goodCell 1 3 i=true) 75 25:=zp1_3_75
private theorem pre1_3_100:Stripe (fun i=>goodCell 1 3 i=true) 100 25:=zp1_3_100
private theorem pre1_3_125:Stripe (fun i=>goodCell 1 3 i=true) 125 25:=zp1_3_125
private theorem pre1_3_150:Stripe (fun i=>goodCell 1 3 i=true) 150 25:=zp1_3_150
private theorem pre1_3_175:Stripe (fun i=>goodCell 1 3 i=true) 175 25:=zp1_3_175
private theorem pre1_3_200:Stripe (fun i=>goodCell 1 3 i=true) 200 25:=zp1_3_200
private theorem pre1_3_225:Stripe (fun i=>goodCell 1 3 i=true) 225 25:=zp1_3_225
private theorem whole1_3:Stripe (fun i=>goodCell 1 3 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_3_0 pre1_3_25) (Stripe.join pre1_3_50 (Stripe.join pre1_3_75 pre1_3_100))) (Stripe.join (Stripe.join pre1_3_125 pre1_3_150) (Stripe.join pre1_3_175 (Stripe.join pre1_3_200 pre1_3_225))))
private theorem w1_3(p:Fin 4):zoneWord 1 p.val 3=zoneAmt 1 p.val 3:=zoneFromSteps _ _ _ zpStart1_3 (by simpa [Stripe] using whole1_3) (zpEnd1_3 p)
private theorem pre1_4_0:Stripe (fun i=>goodCell 1 4 i=true) 0 25:=zp1_4_0
private theorem pre1_4_25:Stripe (fun i=>goodCell 1 4 i=true) 25 25:=zp1_4_25
private theorem pre1_4_50:Stripe (fun i=>goodCell 1 4 i=true) 50 25:=zp1_4_50
private theorem pre1_4_75:Stripe (fun i=>goodCell 1 4 i=true) 75 25:=zp1_4_75
private theorem pre1_4_100:Stripe (fun i=>goodCell 1 4 i=true) 100 25:=zp1_4_100
private theorem pre1_4_125:Stripe (fun i=>goodCell 1 4 i=true) 125 25:=zp1_4_125
private theorem pre1_4_150:Stripe (fun i=>goodCell 1 4 i=true) 150 25:=zp1_4_150
private theorem pre1_4_175:Stripe (fun i=>goodCell 1 4 i=true) 175 25:=zp1_4_175
private theorem pre1_4_200:Stripe (fun i=>goodCell 1 4 i=true) 200 25:=zp1_4_200
private theorem pre1_4_225:Stripe (fun i=>goodCell 1 4 i=true) 225 25:=zp1_4_225
private theorem whole1_4:Stripe (fun i=>goodCell 1 4 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_4_0 pre1_4_25) (Stripe.join pre1_4_50 (Stripe.join pre1_4_75 pre1_4_100))) (Stripe.join (Stripe.join pre1_4_125 pre1_4_150) (Stripe.join pre1_4_175 (Stripe.join pre1_4_200 pre1_4_225))))
private theorem w1_4(p:Fin 4):zoneWord 1 p.val 4=zoneAmt 1 p.val 4:=zoneFromSteps _ _ _ zpStart1_4 (by simpa [Stripe] using whole1_4) (zpEnd1_4 p)
private theorem pre1_5_0:Stripe (fun i=>goodCell 1 5 i=true) 0 25:=zp1_5_0
private theorem pre1_5_25:Stripe (fun i=>goodCell 1 5 i=true) 25 25:=zp1_5_25
private theorem pre1_5_50:Stripe (fun i=>goodCell 1 5 i=true) 50 25:=zp1_5_50
private theorem pre1_5_75:Stripe (fun i=>goodCell 1 5 i=true) 75 25:=zp1_5_75
private theorem pre1_5_100:Stripe (fun i=>goodCell 1 5 i=true) 100 25:=zp1_5_100
private theorem pre1_5_125:Stripe (fun i=>goodCell 1 5 i=true) 125 25:=zp1_5_125
private theorem pre1_5_150:Stripe (fun i=>goodCell 1 5 i=true) 150 25:=zp1_5_150
private theorem pre1_5_175:Stripe (fun i=>goodCell 1 5 i=true) 175 25:=zp1_5_175
private theorem pre1_5_200:Stripe (fun i=>goodCell 1 5 i=true) 200 25:=zp1_5_200
private theorem pre1_5_225:Stripe (fun i=>goodCell 1 5 i=true) 225 25:=zp1_5_225
private theorem whole1_5:Stripe (fun i=>goodCell 1 5 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_5_0 pre1_5_25) (Stripe.join pre1_5_50 (Stripe.join pre1_5_75 pre1_5_100))) (Stripe.join (Stripe.join pre1_5_125 pre1_5_150) (Stripe.join pre1_5_175 (Stripe.join pre1_5_200 pre1_5_225))))
private theorem w1_5(p:Fin 4):zoneWord 1 p.val 5=zoneAmt 1 p.val 5:=zoneFromSteps _ _ _ zpStart1_5 (by simpa [Stripe] using whole1_5) (zpEnd1_5 p)
private theorem pre1_6_0:Stripe (fun i=>goodCell 1 6 i=true) 0 25:=zp1_6_0
private theorem pre1_6_25:Stripe (fun i=>goodCell 1 6 i=true) 25 25:=zp1_6_25
private theorem pre1_6_50:Stripe (fun i=>goodCell 1 6 i=true) 50 25:=zp1_6_50
private theorem pre1_6_75:Stripe (fun i=>goodCell 1 6 i=true) 75 25:=zp1_6_75
private theorem pre1_6_100:Stripe (fun i=>goodCell 1 6 i=true) 100 25:=zp1_6_100
private theorem pre1_6_125:Stripe (fun i=>goodCell 1 6 i=true) 125 25:=zp1_6_125
private theorem pre1_6_150:Stripe (fun i=>goodCell 1 6 i=true) 150 25:=zp1_6_150
private theorem pre1_6_175:Stripe (fun i=>goodCell 1 6 i=true) 175 25:=zp1_6_175
private theorem pre1_6_200:Stripe (fun i=>goodCell 1 6 i=true) 200 25:=zp1_6_200
private theorem pre1_6_225:Stripe (fun i=>goodCell 1 6 i=true) 225 25:=zp1_6_225
private theorem whole1_6:Stripe (fun i=>goodCell 1 6 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_6_0 pre1_6_25) (Stripe.join pre1_6_50 (Stripe.join pre1_6_75 pre1_6_100))) (Stripe.join (Stripe.join pre1_6_125 pre1_6_150) (Stripe.join pre1_6_175 (Stripe.join pre1_6_200 pre1_6_225))))
private theorem w1_6(p:Fin 4):zoneWord 1 p.val 6=zoneAmt 1 p.val 6:=zoneFromSteps _ _ _ zpStart1_6 (by simpa [Stripe] using whole1_6) (zpEnd1_6 p)
private theorem pre1_7_0:Stripe (fun i=>goodCell 1 7 i=true) 0 25:=zp1_7_0
private theorem pre1_7_25:Stripe (fun i=>goodCell 1 7 i=true) 25 25:=zp1_7_25
private theorem pre1_7_50:Stripe (fun i=>goodCell 1 7 i=true) 50 25:=zp1_7_50
private theorem pre1_7_75:Stripe (fun i=>goodCell 1 7 i=true) 75 25:=zp1_7_75
private theorem pre1_7_100:Stripe (fun i=>goodCell 1 7 i=true) 100 25:=zp1_7_100
private theorem pre1_7_125:Stripe (fun i=>goodCell 1 7 i=true) 125 25:=zp1_7_125
private theorem pre1_7_150:Stripe (fun i=>goodCell 1 7 i=true) 150 25:=zp1_7_150
private theorem pre1_7_175:Stripe (fun i=>goodCell 1 7 i=true) 175 25:=zp1_7_175
private theorem pre1_7_200:Stripe (fun i=>goodCell 1 7 i=true) 200 25:=zp1_7_200
private theorem pre1_7_225:Stripe (fun i=>goodCell 1 7 i=true) 225 25:=zp1_7_225
private theorem whole1_7:Stripe (fun i=>goodCell 1 7 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_7_0 pre1_7_25) (Stripe.join pre1_7_50 (Stripe.join pre1_7_75 pre1_7_100))) (Stripe.join (Stripe.join pre1_7_125 pre1_7_150) (Stripe.join pre1_7_175 (Stripe.join pre1_7_200 pre1_7_225))))
private theorem w1_7(p:Fin 4):zoneWord 1 p.val 7=zoneAmt 1 p.val 7:=zoneFromSteps _ _ _ zpStart1_7 (by simpa [Stripe] using whole1_7) (zpEnd1_7 p)
private theorem pre1_8_0:Stripe (fun i=>goodCell 1 8 i=true) 0 25:=zp1_8_0
private theorem pre1_8_25:Stripe (fun i=>goodCell 1 8 i=true) 25 25:=zp1_8_25
private theorem pre1_8_50:Stripe (fun i=>goodCell 1 8 i=true) 50 25:=zp1_8_50
private theorem pre1_8_75:Stripe (fun i=>goodCell 1 8 i=true) 75 25:=zp1_8_75
private theorem pre1_8_100:Stripe (fun i=>goodCell 1 8 i=true) 100 25:=zp1_8_100
private theorem pre1_8_125:Stripe (fun i=>goodCell 1 8 i=true) 125 25:=zp1_8_125
private theorem pre1_8_150:Stripe (fun i=>goodCell 1 8 i=true) 150 25:=zp1_8_150
private theorem pre1_8_175:Stripe (fun i=>goodCell 1 8 i=true) 175 25:=zp1_8_175
private theorem pre1_8_200:Stripe (fun i=>goodCell 1 8 i=true) 200 25:=zp1_8_200
private theorem pre1_8_225:Stripe (fun i=>goodCell 1 8 i=true) 225 25:=zp1_8_225
private theorem whole1_8:Stripe (fun i=>goodCell 1 8 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_8_0 pre1_8_25) (Stripe.join pre1_8_50 (Stripe.join pre1_8_75 pre1_8_100))) (Stripe.join (Stripe.join pre1_8_125 pre1_8_150) (Stripe.join pre1_8_175 (Stripe.join pre1_8_200 pre1_8_225))))
private theorem w1_8(p:Fin 4):zoneWord 1 p.val 8=zoneAmt 1 p.val 8:=zoneFromSteps _ _ _ zpStart1_8 (by simpa [Stripe] using whole1_8) (zpEnd1_8 p)
private theorem pre1_9_0:Stripe (fun i=>goodCell 1 9 i=true) 0 25:=zp1_9_0
private theorem pre1_9_25:Stripe (fun i=>goodCell 1 9 i=true) 25 25:=zp1_9_25
private theorem pre1_9_50:Stripe (fun i=>goodCell 1 9 i=true) 50 25:=zp1_9_50
private theorem pre1_9_75:Stripe (fun i=>goodCell 1 9 i=true) 75 25:=zp1_9_75
private theorem pre1_9_100:Stripe (fun i=>goodCell 1 9 i=true) 100 25:=zp1_9_100
private theorem pre1_9_125:Stripe (fun i=>goodCell 1 9 i=true) 125 25:=zp1_9_125
private theorem pre1_9_150:Stripe (fun i=>goodCell 1 9 i=true) 150 25:=zp1_9_150
private theorem pre1_9_175:Stripe (fun i=>goodCell 1 9 i=true) 175 25:=zp1_9_175
private theorem pre1_9_200:Stripe (fun i=>goodCell 1 9 i=true) 200 25:=zp1_9_200
private theorem pre1_9_225:Stripe (fun i=>goodCell 1 9 i=true) 225 25:=zp1_9_225
private theorem whole1_9:Stripe (fun i=>goodCell 1 9 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_9_0 pre1_9_25) (Stripe.join pre1_9_50 (Stripe.join pre1_9_75 pre1_9_100))) (Stripe.join (Stripe.join pre1_9_125 pre1_9_150) (Stripe.join pre1_9_175 (Stripe.join pre1_9_200 pre1_9_225))))
private theorem w1_9(p:Fin 4):zoneWord 1 p.val 9=zoneAmt 1 p.val 9:=zoneFromSteps _ _ _ zpStart1_9 (by simpa [Stripe] using whole1_9) (zpEnd1_9 p)
private theorem pre1_10_0:Stripe (fun i=>goodCell 1 10 i=true) 0 25:=zp1_10_0
private theorem pre1_10_25:Stripe (fun i=>goodCell 1 10 i=true) 25 25:=zp1_10_25
private theorem pre1_10_50:Stripe (fun i=>goodCell 1 10 i=true) 50 25:=zp1_10_50
private theorem pre1_10_75:Stripe (fun i=>goodCell 1 10 i=true) 75 25:=zp1_10_75
private theorem pre1_10_100:Stripe (fun i=>goodCell 1 10 i=true) 100 25:=zp1_10_100
private theorem pre1_10_125:Stripe (fun i=>goodCell 1 10 i=true) 125 25:=zp1_10_125
private theorem pre1_10_150:Stripe (fun i=>goodCell 1 10 i=true) 150 25:=zp1_10_150
private theorem pre1_10_175:Stripe (fun i=>goodCell 1 10 i=true) 175 25:=zp1_10_175
private theorem pre1_10_200:Stripe (fun i=>goodCell 1 10 i=true) 200 25:=zp1_10_200
private theorem pre1_10_225:Stripe (fun i=>goodCell 1 10 i=true) 225 25:=zp1_10_225
private theorem whole1_10:Stripe (fun i=>goodCell 1 10 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_10_0 pre1_10_25) (Stripe.join pre1_10_50 (Stripe.join pre1_10_75 pre1_10_100))) (Stripe.join (Stripe.join pre1_10_125 pre1_10_150) (Stripe.join pre1_10_175 (Stripe.join pre1_10_200 pre1_10_225))))
private theorem w1_10(p:Fin 4):zoneWord 1 p.val 10=zoneAmt 1 p.val 10:=zoneFromSteps _ _ _ zpStart1_10 (by simpa [Stripe] using whole1_10) (zpEnd1_10 p)
private theorem pre1_11_0:Stripe (fun i=>goodCell 1 11 i=true) 0 25:=zp1_11_0
private theorem pre1_11_25:Stripe (fun i=>goodCell 1 11 i=true) 25 25:=zp1_11_25
private theorem pre1_11_50:Stripe (fun i=>goodCell 1 11 i=true) 50 25:=zp1_11_50
private theorem pre1_11_75:Stripe (fun i=>goodCell 1 11 i=true) 75 25:=zp1_11_75
private theorem pre1_11_100:Stripe (fun i=>goodCell 1 11 i=true) 100 25:=zp1_11_100
private theorem pre1_11_125:Stripe (fun i=>goodCell 1 11 i=true) 125 25:=zp1_11_125
private theorem pre1_11_150:Stripe (fun i=>goodCell 1 11 i=true) 150 25:=zp1_11_150
private theorem pre1_11_175:Stripe (fun i=>goodCell 1 11 i=true) 175 25:=zp1_11_175
private theorem pre1_11_200:Stripe (fun i=>goodCell 1 11 i=true) 200 25:=zp1_11_200
private theorem pre1_11_225:Stripe (fun i=>goodCell 1 11 i=true) 225 25:=zp1_11_225
private theorem whole1_11:Stripe (fun i=>goodCell 1 11 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_11_0 pre1_11_25) (Stripe.join pre1_11_50 (Stripe.join pre1_11_75 pre1_11_100))) (Stripe.join (Stripe.join pre1_11_125 pre1_11_150) (Stripe.join pre1_11_175 (Stripe.join pre1_11_200 pre1_11_225))))
private theorem w1_11(p:Fin 4):zoneWord 1 p.val 11=zoneAmt 1 p.val 11:=zoneFromSteps _ _ _ zpStart1_11 (by simpa [Stripe] using whole1_11) (zpEnd1_11 p)
private theorem pre1_12_0:Stripe (fun i=>goodCell 1 12 i=true) 0 25:=zp1_12_0
private theorem pre1_12_25:Stripe (fun i=>goodCell 1 12 i=true) 25 25:=zp1_12_25
private theorem pre1_12_50:Stripe (fun i=>goodCell 1 12 i=true) 50 25:=zp1_12_50
private theorem pre1_12_75:Stripe (fun i=>goodCell 1 12 i=true) 75 25:=zp1_12_75
private theorem pre1_12_100:Stripe (fun i=>goodCell 1 12 i=true) 100 25:=zp1_12_100
private theorem pre1_12_125:Stripe (fun i=>goodCell 1 12 i=true) 125 25:=zp1_12_125
private theorem pre1_12_150:Stripe (fun i=>goodCell 1 12 i=true) 150 25:=zp1_12_150
private theorem pre1_12_175:Stripe (fun i=>goodCell 1 12 i=true) 175 25:=zp1_12_175
private theorem pre1_12_200:Stripe (fun i=>goodCell 1 12 i=true) 200 25:=zp1_12_200
private theorem pre1_12_225:Stripe (fun i=>goodCell 1 12 i=true) 225 25:=zp1_12_225
private theorem whole1_12:Stripe (fun i=>goodCell 1 12 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_12_0 pre1_12_25) (Stripe.join pre1_12_50 (Stripe.join pre1_12_75 pre1_12_100))) (Stripe.join (Stripe.join pre1_12_125 pre1_12_150) (Stripe.join pre1_12_175 (Stripe.join pre1_12_200 pre1_12_225))))
private theorem w1_12(p:Fin 4):zoneWord 1 p.val 12=zoneAmt 1 p.val 12:=zoneFromSteps _ _ _ zpStart1_12 (by simpa [Stripe] using whole1_12) (zpEnd1_12 p)
private theorem pre1_13_0:Stripe (fun i=>goodCell 1 13 i=true) 0 25:=zp1_13_0
private theorem pre1_13_25:Stripe (fun i=>goodCell 1 13 i=true) 25 25:=zp1_13_25
private theorem pre1_13_50:Stripe (fun i=>goodCell 1 13 i=true) 50 25:=zp1_13_50
private theorem pre1_13_75:Stripe (fun i=>goodCell 1 13 i=true) 75 25:=zp1_13_75
private theorem pre1_13_100:Stripe (fun i=>goodCell 1 13 i=true) 100 25:=zp1_13_100
private theorem pre1_13_125:Stripe (fun i=>goodCell 1 13 i=true) 125 25:=zp1_13_125
private theorem pre1_13_150:Stripe (fun i=>goodCell 1 13 i=true) 150 25:=zp1_13_150
private theorem pre1_13_175:Stripe (fun i=>goodCell 1 13 i=true) 175 25:=zp1_13_175
private theorem pre1_13_200:Stripe (fun i=>goodCell 1 13 i=true) 200 25:=zp1_13_200
private theorem pre1_13_225:Stripe (fun i=>goodCell 1 13 i=true) 225 25:=zp1_13_225
private theorem whole1_13:Stripe (fun i=>goodCell 1 13 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_13_0 pre1_13_25) (Stripe.join pre1_13_50 (Stripe.join pre1_13_75 pre1_13_100))) (Stripe.join (Stripe.join pre1_13_125 pre1_13_150) (Stripe.join pre1_13_175 (Stripe.join pre1_13_200 pre1_13_225))))
private theorem w1_13(p:Fin 4):zoneWord 1 p.val 13=zoneAmt 1 p.val 13:=zoneFromSteps _ _ _ zpStart1_13 (by simpa [Stripe] using whole1_13) (zpEnd1_13 p)
private theorem pre1_14_0:Stripe (fun i=>goodCell 1 14 i=true) 0 25:=zp1_14_0
private theorem pre1_14_25:Stripe (fun i=>goodCell 1 14 i=true) 25 25:=zp1_14_25
private theorem pre1_14_50:Stripe (fun i=>goodCell 1 14 i=true) 50 25:=zp1_14_50
private theorem pre1_14_75:Stripe (fun i=>goodCell 1 14 i=true) 75 25:=zp1_14_75
private theorem pre1_14_100:Stripe (fun i=>goodCell 1 14 i=true) 100 25:=zp1_14_100
private theorem pre1_14_125:Stripe (fun i=>goodCell 1 14 i=true) 125 25:=zp1_14_125
private theorem pre1_14_150:Stripe (fun i=>goodCell 1 14 i=true) 150 25:=zp1_14_150
private theorem pre1_14_175:Stripe (fun i=>goodCell 1 14 i=true) 175 25:=zp1_14_175
private theorem pre1_14_200:Stripe (fun i=>goodCell 1 14 i=true) 200 25:=zp1_14_200
private theorem pre1_14_225:Stripe (fun i=>goodCell 1 14 i=true) 225 25:=zp1_14_225
private theorem whole1_14:Stripe (fun i=>goodCell 1 14 i=true) 0 250:=(Stripe.join (Stripe.join (Stripe.join pre1_14_0 pre1_14_25) (Stripe.join pre1_14_50 (Stripe.join pre1_14_75 pre1_14_100))) (Stripe.join (Stripe.join pre1_14_125 pre1_14_150) (Stripe.join pre1_14_175 (Stripe.join pre1_14_200 pre1_14_225))))
private theorem w1_14(p:Fin 4):zoneWord 1 p.val 14=zoneAmt 1 p.val 14:=zoneFromSteps _ _ _ zpStart1_14 (by simpa [Stripe] using whole1_14) (zpEnd1_14 p)
theorem all_zone_words(c:Fin 2)(p:Fin 4)(n:Fin 15):zoneWord c.val p.val n.val=zoneAmt c.val p.val n.val:=by
 fin_cases c <;>fin_cases n
 · exact w0_0 p
 · exact w0_1 p
 · exact w0_2 p
 · exact w0_3 p
 · exact w0_4 p
 · exact w0_5 p
 · exact w0_6 p
 · exact w0_7 p
 · exact w0_8 p
 · exact w0_9 p
 · exact w0_10 p
 · exact w0_11 p
 · exact w0_12 p
 · exact w0_13 p
 · exact w0_14 p
 · exact w1_0 p
 · exact w1_1 p
 · exact w1_2 p
 · exact w1_3 p
 · exact w1_4 p
 · exact w1_5 p
 · exact w1_6 p
 · exact w1_7 p
 · exact w1_8 p
 · exact w1_9 p
 · exact w1_10 p
 · exact w1_11 p
 · exact w1_12 p
 · exact w1_13 p
 · exact w1_14 p
#print axioms all_zone_words
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
