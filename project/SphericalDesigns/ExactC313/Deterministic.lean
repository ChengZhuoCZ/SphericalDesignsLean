import SphericalDesigns.ExactC313.Row00
import SphericalDesigns.ExactC313.Row01
import SphericalDesigns.ExactC313.Row02
import SphericalDesigns.ExactC313.Row03
import SphericalDesigns.ExactC313.Row04
import SphericalDesigns.ExactC313.Row05
import SphericalDesigns.ExactC313.Row06
import SphericalDesigns.ExactC313.Row07
import SphericalDesigns.ExactC313.Row08
import SphericalDesigns.ExactC313.Row09
import SphericalDesigns.ExactC313.Row10
import SphericalDesigns.ExactC313.Row11
import SphericalDesigns.ExactC313.Row12
import SphericalDesigns.ExactC313.Row13
import SphericalDesigns.ExactC313.Row14
import SphericalDesigns.ExactC313.Row15
import SphericalDesigns.ExactC313.Row16
import SphericalDesigns.ExactC313.Row17
import SphericalDesigns.ExactC313.Row18
import SphericalDesigns.ExactC313.Row19
import SphericalDesigns.ExactC313.Row20
import Mathlib.Tactic
namespace SphericalDesigns.ExactC313
set_option maxRecDepth 50000
set_option maxHeartbeats 12000000
def rowKnew0 : List Int := rowK0
def rowKnew1 : List Int := rowK1
def rowKnew2 : List Int := [58647898995, 6578552, 371662199481, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def rowKnew3 : List Int := rowK3
def rowKnew4 : List Int := rowK4
def rowKnew5 : List Int := [17850831, -1042952326, -20018078, 526933619, 11911523, 395113381155, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def rowKnew6 : List Int := rowK6
def rowKnew7 : List Int := rowK7
def rowKnew8 : List Int := rowK8
def rowKnew9 : List Int := rowK9
def rowKnew10 : List Int := rowK10
def rowKnew11 : List Int := rowK11
def rowKnew12 : List Int := rowK12
def rowKnew13 : List Int := rowK13
def rowKnew14 : List Int := rowK14
def rowKnew15 : List Int := rowK15
def rowKnew16 : List Int := [-35503310851, -20872541, 29447575540, 25204261, -28288771355, -27716717, 28227036477, 29282466, -28762805121, -30127024, 29540348350, 30226623, -30601305524, -27474630, 29843963714, 4015276, 380696890089, 0, 0, 0, 0]
def rowKnew17 : List Int := rowK17
def rowKnew18 : List Int := rowK18
def rowKnew19 : List Int := rowK19
def rowKnew20 : List Int := [-33273910067, -20423148, 27556344951, 24810199, -26399010898, -27440150, 26414515181, 29163581, -26929532621, -30219422, 27607788388, 30682774, -28586827702, -30505859, 29735122748, 29511255, -31328445178, -24740805, 30806041494, -3268674, 380282437228]
def kNew : Nat → List Int
| 0 => rowKnew0
| 1 => rowKnew1
| 2 => rowKnew2
| 3 => rowKnew3
| 4 => rowKnew4
| 5 => rowKnew5
| 6 => rowKnew6
| 7 => rowKnew7
| 8 => rowKnew8
| 9 => rowKnew9
| 10 => rowKnew10
| 11 => rowKnew11
| 12 => rowKnew12
| 13 => rowKnew13
| 14 => rowKnew14
| 15 => rowKnew15
| 16 => rowKnew16
| 17 => rowKnew17
| 18 => rowKnew18
| 19 => rowKnew19
| 20 => rowKnew20
| _ => []
lemma signedDot_comm (a b w : List Int) : signedDot a b w = signedDot b a w := by
  induction a generalizing b w with
  | nil => cases b <;> rfl
  | cons a as ih =>
    cases b with
    | nil => rfl
    | cons b bs =>
      cases w <;> simp [signedDot,ih,mul_assoc,mul_comm,mul_left_comm]
lemma plainDot_comm (a b : List Int) : plainDot a b = plainDot b a := by
  induction a generalizing b with
  | nil => cases b <;> rfl
  | cons a as ih => cases b <;> simp [plainDot,ih,mul_comm]
def detEntry (i j : Nat) : Int :=
  signedDot (col i) (col j) signs - plainDot (kNew i) (kNew j) - (if i=j then shift else 0)
lemma detEntry_symm (i j : Nat) : detEntry i j=detEntry j i := by
  unfold detEntry;rw [signedDot_comm,plainDot_comm];by_cases h : i=j <;> simp [h,Ne.symm]
lemma detEntry_from (i j : Nat) :
    detEntry i j = entry i j + (plainDot (krow i) (krow j) - plainDot (kNew i) (kNew j)) := by
  unfold detEntry entry; ring

theorem det_0_0 : detEntry 0 0=242351744615 := by rw [detEntry_from,val_0_0];decide
theorem det_0_1 : detEntry 0 1=(-67610727908) := by rw [detEntry_from,val_0_1];decide
theorem det_0_2 : detEntry 0 2=(-165927125840) := by rw [detEntry_from,val_0_2];decide
theorem det_0_3 : detEntry 0 3=(-18823887316) := by rw [detEntry_from,val_0_3];decide
theorem det_0_4 : detEntry 0 4=58618279286 := by rw [detEntry_from,val_0_4];decide
theorem det_0_5 : detEntry 0 5=(-92426285524) := by rw [detEntry_from,val_0_5];decide
theorem det_0_6 : detEntry 0 6=91800046206 := by rw [detEntry_from,val_0_6];decide
theorem det_0_7 : detEntry 0 7=(-175733099749) := by rw [detEntry_from,val_0_7];decide
theorem det_0_8 : detEntry 0 8=(-9286717088) := by rw [detEntry_from,val_0_8];decide
theorem det_0_9 : detEntry 0 9=126508642556 := by rw [detEntry_from,val_0_9];decide
theorem det_0_10 : detEntry 0 10=86405162021 := by rw [detEntry_from,val_0_10];decide
theorem det_0_11 : detEntry 0 11=(-51955153665) := by rw [detEntry_from,val_0_11];decide
theorem det_0_12 : detEntry 0 12=(-65131156178) := by rw [detEntry_from,val_0_12];decide
theorem det_0_13 : detEntry 0 13=(-120369023060) := by rw [detEntry_from,val_0_13];decide
theorem det_0_14 : detEntry 0 14=(-118974165384) := by rw [detEntry_from,val_0_14];decide
theorem det_0_15 : detEntry 0 15=(-79671743509) := by rw [detEntry_from,val_0_15];decide
theorem det_0_16 : detEntry 0 16=123766948083 := by rw [detEntry_from,val_0_16];decide
theorem det_0_17 : detEntry 0 17=(-104871547798) := by rw [detEntry_from,val_0_17];decide
theorem det_0_18 : detEntry 0 18=155417237749 := by rw [detEntry_from,val_0_18];decide
theorem det_0_19 : detEntry 0 19=37978097235 := by rw [detEntry_from,val_0_19];decide
theorem det_0_20 : detEntry 0 20=(-82711830719) := by rw [detEntry_from,val_0_20];decide
theorem det_1_1 : detEntry 1 1=270151133492 := by rw [detEntry_from,val_1_1];decide
theorem det_1_2 : detEntry 1 2=(-56545203948) := by rw [detEntry_from,val_1_2];decide
theorem det_1_3 : detEntry 1 3=(-190642535392) := by rw [detEntry_from,val_1_3];decide
theorem det_1_4 : detEntry 1 4=14580133428 := by rw [detEntry_from,val_1_4];decide
theorem det_1_5 : detEntry 1 5=20874998658 := by rw [detEntry_from,val_1_5];decide
theorem det_1_6 : detEntry 1 6=(-12728767128) := by rw [detEntry_from,val_1_6];decide
theorem det_1_7 : detEntry 1 7=(-178362615695) := by rw [detEntry_from,val_1_7];decide
theorem det_1_8 : detEntry 1 8=(-150066978366) := by rw [detEntry_from,val_1_8];decide
theorem det_1_9 : detEntry 1 9=24645713108 := by rw [detEntry_from,val_1_9];decide
theorem det_1_10 : detEntry 1 10=(-163618571778) := by rw [detEntry_from,val_1_10];decide
theorem det_1_11 : detEntry 1 11=(-42328907671) := by rw [detEntry_from,val_1_11];decide
theorem det_1_12 : detEntry 1 12=(-160230066653) := by rw [detEntry_from,val_1_12];decide
theorem det_1_13 : detEntry 1 13=88847597050 := by rw [detEntry_from,val_1_13];decide
theorem det_1_14 : detEntry 1 14=(-146065286031) := by rw [detEntry_from,val_1_14];decide
theorem det_1_15 : detEntry 1 15=125360647181 := by rw [detEntry_from,val_1_15];decide
theorem det_1_16 : detEntry 1 16=(-124869033158) := by rw [detEntry_from,val_1_16];decide
theorem det_1_17 : detEntry 1 17=(-64667313428) := by rw [detEntry_from,val_1_17];decide
theorem det_1_18 : detEntry 1 18=(-79954310853) := by rw [detEntry_from,val_1_18];decide
theorem det_1_19 : detEntry 1 19=10889472074 := by rw [detEntry_from,val_1_19];decide
theorem det_1_20 : detEntry 1 20=(-45947156635) := by rw [detEntry_from,val_1_20];decide
theorem det_2_2 : detEntry 2 2=(-334955751245) := by rw [detEntry_from,val_2_2];decide
theorem det_2_3 : detEntry 2 3=(-101044088315) := by rw [detEntry_from,val_2_3];decide
theorem det_2_4 : detEntry 2 4=(-102749180507) := by rw [detEntry_from,val_2_4];decide
theorem det_2_5 : detEntry 2 5=107771087849 := by rw [detEntry_from,val_2_5];decide
theorem det_2_6 : detEntry 2 6=(-177861850215) := by rw [detEntry_from,val_2_6];decide
theorem det_2_7 : detEntry 2 7=(-76793310834) := by rw [detEntry_from,val_2_7];decide
theorem det_2_8 : detEntry 2 8=(-90058840422) := by rw [detEntry_from,val_2_8];decide
theorem det_2_9 : detEntry 2 9=159065471151 := by rw [detEntry_from,val_2_9];decide
theorem det_2_10 : detEntry 2 10=(-81668601968) := by rw [detEntry_from,val_2_10];decide
theorem det_2_11 : detEntry 2 11=155772645600 := by rw [detEntry_from,val_2_11];decide
theorem det_2_12 : detEntry 2 12=86105866781 := by rw [detEntry_from,val_2_12];decide
theorem det_2_13 : detEntry 2 13=107151715090 := by rw [detEntry_from,val_2_13];decide
theorem det_2_14 : detEntry 2 14=(-68057506251) := by rw [detEntry_from,val_2_14];decide
theorem det_2_15 : detEntry 2 15=(-47421854060) := by rw [detEntry_from,val_2_15];decide
theorem det_2_16 : detEntry 2 16=(-61159924803) := by rw [detEntry_from,val_2_16];decide
theorem det_2_17 : detEntry 2 17=104058743537 := by rw [detEntry_from,val_2_17];decide
theorem det_2_18 : detEntry 2 18=129241241714 := by rw [detEntry_from,val_2_18];decide
theorem det_2_19 : detEntry 2 19=140560396149 := by rw [detEntry_from,val_2_19];decide
theorem det_2_20 : detEntry 2 20=8341180251 := by rw [detEntry_from,val_2_20];decide
theorem det_3_3 : detEntry 3 3=(-307504755926) := by rw [detEntry_from,val_3_3];decide
theorem det_3_4 : detEntry 3 4=(-194583842002) := by rw [detEntry_from,val_3_4];decide
theorem det_3_5 : detEntry 3 5=(-114699396510) := by rw [detEntry_from,val_3_5];decide
theorem det_3_6 : detEntry 3 6=(-76690756193) := by rw [detEntry_from,val_3_6];decide
theorem det_3_7 : detEntry 3 7=166868017618 := by rw [detEntry_from,val_3_7];decide
theorem det_3_8 : detEntry 3 8=125684748209 := by rw [detEntry_from,val_3_8];decide
theorem det_3_9 : detEntry 3 9=156763388954 := by rw [detEntry_from,val_3_9];decide
theorem det_3_10 : detEntry 3 10=(-34577266283) := by rw [detEntry_from,val_3_10];decide
theorem det_3_11 : detEntry 3 11=(-4158225398) := by rw [detEntry_from,val_3_11];decide
theorem det_3_12 : detEntry 3 12=125730559401 := by rw [detEntry_from,val_3_12];decide
theorem det_3_13 : detEntry 3 13=167253872713 := by rw [detEntry_from,val_3_13];decide
theorem det_3_14 : detEntry 3 14=(-82368235985) := by rw [detEntry_from,val_3_14];decide
theorem det_3_15 : detEntry 3 15=(-71321892476) := by rw [detEntry_from,val_3_15];decide
theorem det_3_16 : detEntry 3 16=16181260081 := by rw [detEntry_from,val_3_16];decide
theorem det_3_17 : detEntry 3 17=(-125497712347) := by rw [detEntry_from,val_3_17];decide
theorem det_3_18 : detEntry 3 18=(-129829495587) := by rw [detEntry_from,val_3_18];decide
theorem det_3_19 : detEntry 3 19=(-22086916991) := by rw [detEntry_from,val_3_19];decide
theorem det_3_20 : detEntry 3 20=(-13398517508) := by rw [detEntry_from,val_3_20];decide
theorem det_4_4 : detEntry 4 4=85374628528 := by rw [detEntry_from,val_4_4];decide
theorem det_4_5 : detEntry 4 5=(-171599414318) := by rw [detEntry_from,val_4_5];decide
theorem det_4_6 : detEntry 4 6=(-107117353726) := by rw [detEntry_from,val_4_6];decide
theorem det_4_7 : detEntry 4 7=175841795610 := by rw [detEntry_from,val_4_7];decide
theorem det_4_8 : detEntry 4 8=(-50216225326) := by rw [detEntry_from,val_4_8];decide
theorem det_4_9 : detEntry 4 9=178444253937 := by rw [detEntry_from,val_4_9];decide
theorem det_4_10 : detEntry 4 10=(-86176758588) := by rw [detEntry_from,val_4_10];decide
theorem det_4_11 : detEntry 4 11=176696435322 := by rw [detEntry_from,val_4_11];decide
theorem det_4_12 : detEntry 4 12=159281260860 := by rw [detEntry_from,val_4_12];decide
theorem det_4_13 : detEntry 4 13=(-124130678081) := by rw [detEntry_from,val_4_13];decide
theorem det_4_14 : detEntry 4 14=(-28950497657) := by rw [detEntry_from,val_4_14];decide
theorem det_4_15 : detEntry 4 15=(-73865821171) := by rw [detEntry_from,val_4_15];decide
theorem det_4_16 : detEntry 4 16=173741617787 := by rw [detEntry_from,val_4_16];decide
theorem det_4_17 : detEntry 4 17=139073624455 := by rw [detEntry_from,val_4_17];decide
theorem det_4_18 : detEntry 4 18=(-81493004766) := by rw [detEntry_from,val_4_18];decide
theorem det_4_19 : detEntry 4 19=(-63435308972) := by rw [detEntry_from,val_4_19];decide
theorem det_4_20 : detEntry 4 20=(-61255467417) := by rw [detEntry_from,val_4_20];decide
theorem det_5_5 : detEntry 5 5=(-153362803620) := by rw [detEntry_from,val_5_5];decide
theorem det_5_6 : detEntry 5 6=(-91595442780) := by rw [detEntry_from,val_5_6];decide
theorem det_5_7 : detEntry 5 7=(-61280094127) := by rw [detEntry_from,val_5_7];decide
theorem det_5_8 : detEntry 5 8=(-6485896916) := by rw [detEntry_from,val_5_8];decide
theorem det_5_9 : detEntry 5 9=132657844375 := by rw [detEntry_from,val_5_9];decide
theorem det_5_10 : detEntry 5 10=(-144988387901) := by rw [detEntry_from,val_5_10];decide
theorem det_5_11 : detEntry 5 11=(-84335120020) := by rw [detEntry_from,val_5_11];decide
theorem det_5_12 : detEntry 5 12=854602812 := by rw [detEntry_from,val_5_12];decide
theorem det_5_13 : detEntry 5 13=137731899737 := by rw [detEntry_from,val_5_13];decide
theorem det_5_14 : detEntry 5 14=84652709037 := by rw [detEntry_from,val_5_14];decide
theorem det_5_15 : detEntry 5 15=(-41814312367) := by rw [detEntry_from,val_5_15];decide
theorem det_5_16 : detEntry 5 16=157927464973 := by rw [detEntry_from,val_5_16];decide
theorem det_5_17 : detEntry 5 17=29061723666 := by rw [detEntry_from,val_5_17];decide
theorem det_5_18 : detEntry 5 18=(-195834490527) := by rw [detEntry_from,val_5_18];decide
theorem det_5_19 : detEntry 5 19=160032925707 := by rw [detEntry_from,val_5_19];decide
theorem det_5_20 : detEntry 5 20=(-144819267038) := by rw [detEntry_from,val_5_20];decide
theorem det_6_6 : detEntry 6 6=(-247623347398) := by rw [detEntry_from,val_6_6];decide
theorem det_6_7 : detEntry 6 7=(-65955036271) := by rw [detEntry_from,val_6_7];decide
theorem det_6_8 : detEntry 6 8=(-94805921873) := by rw [detEntry_from,val_6_8];decide
theorem det_6_9 : detEntry 6 9=(-2760941584) := by rw [detEntry_from,val_6_9];decide
theorem det_6_10 : detEntry 6 10=114752779005 := by rw [detEntry_from,val_6_10];decide
theorem det_6_11 : detEntry 6 11=(-8990190790) := by rw [detEntry_from,val_6_11];decide
theorem det_6_12 : detEntry 6 12=112176027104 := by rw [detEntry_from,val_6_12];decide
theorem det_6_13 : detEntry 6 13=98103391306 := by rw [detEntry_from,val_6_13];decide
theorem det_6_14 : detEntry 6 14=29135662919 := by rw [detEntry_from,val_6_14];decide
theorem det_6_15 : detEntry 6 15=(-182749962630) := by rw [detEntry_from,val_6_15];decide
theorem det_6_16 : detEntry 6 16=(-84559203712) := by rw [detEntry_from,val_6_16];decide
theorem det_6_17 : detEntry 6 17=(-124533218001) := by rw [detEntry_from,val_6_17];decide
theorem det_6_18 : detEntry 6 18=(-165620308110) := by rw [detEntry_from,val_6_18];decide
theorem det_6_19 : detEntry 6 19=24973433472 := by rw [detEntry_from,val_6_19];decide
theorem det_6_20 : detEntry 6 20=116714494122 := by rw [detEntry_from,val_6_20];decide
theorem det_7_7 : detEntry 7 7=51870378397 := by rw [detEntry_from,val_7_7];decide
theorem det_7_8 : detEntry 7 8=(-24186959042) := by rw [detEntry_from,val_7_8];decide
theorem det_7_9 : detEntry 7 9=(-121674453281) := by rw [detEntry_from,val_7_9];decide
theorem det_7_10 : detEntry 7 10=(-112084515989) := by rw [detEntry_from,val_7_10];decide
theorem det_7_11 : detEntry 7 11=18774695181 := by rw [detEntry_from,val_7_11];decide
theorem det_7_12 : detEntry 7 12=167032250739 := by rw [detEntry_from,val_7_12];decide
theorem det_7_13 : detEntry 7 13=(-54273118999) := by rw [detEntry_from,val_7_13];decide
theorem det_7_14 : detEntry 7 14=63048843277 := by rw [detEntry_from,val_7_14];decide
theorem det_7_15 : detEntry 7 15=(-156572311914) := by rw [detEntry_from,val_7_15];decide
theorem det_7_16 : detEntry 7 16=(-50588580616) := by rw [detEntry_from,val_7_16];decide
theorem det_7_17 : detEntry 7 17=(-41432362683) := by rw [detEntry_from,val_7_17];decide
theorem det_7_18 : detEntry 7 18=111327130764 := by rw [detEntry_from,val_7_18];decide
theorem det_7_19 : detEntry 7 19=(-50864980812) := by rw [detEntry_from,val_7_19];decide
theorem det_7_20 : detEntry 7 20=115120549199 := by rw [detEntry_from,val_7_20];decide
theorem det_8_8 : detEntry 8 8=(-71413237747) := by rw [detEntry_from,val_8_8];decide
theorem det_8_9 : detEntry 8 9=(-22134976630) := by rw [detEntry_from,val_8_9];decide
theorem det_8_10 : detEntry 8 10=1082088388 := by rw [detEntry_from,val_8_10];decide
theorem det_8_11 : detEntry 8 11=(-66414310960) := by rw [detEntry_from,val_8_11];decide
theorem det_8_12 : detEntry 8 12=25377340680 := by rw [detEntry_from,val_8_12];decide
theorem det_8_13 : detEntry 8 13=122996384583 := by rw [detEntry_from,val_8_13];decide
theorem det_8_14 : detEntry 8 14=15262554700 := by rw [detEntry_from,val_8_14];decide
theorem det_8_15 : detEntry 8 15=2706485112 := by rw [detEntry_from,val_8_15];decide
theorem det_8_16 : detEntry 8 16=(-157007097008) := by rw [detEntry_from,val_8_16];decide
theorem det_8_17 : detEntry 8 17=135864989754 := by rw [detEntry_from,val_8_17];decide
theorem det_8_18 : detEntry 8 18=(-79593764137) := by rw [detEntry_from,val_8_18];decide
theorem det_8_19 : detEntry 8 19=(-51056047344) := by rw [detEntry_from,val_8_19];decide
theorem det_8_20 : detEntry 8 20=(-17469186468) := by rw [detEntry_from,val_8_20];decide
theorem det_9_9 : detEntry 9 9=(-141633504931) := by rw [detEntry_from,val_9_9];decide
theorem det_9_10 : detEntry 9 10=99275281903 := by rw [detEntry_from,val_9_10];decide
theorem det_9_11 : detEntry 9 11=26928112814 := by rw [detEntry_from,val_9_11];decide
theorem det_9_12 : detEntry 9 12=(-73451717888) := by rw [detEntry_from,val_9_12];decide
theorem det_9_13 : detEntry 9 13=190699062982 := by rw [detEntry_from,val_9_13];decide
theorem det_9_14 : detEntry 9 14=185855199145 := by rw [detEntry_from,val_9_14];decide
theorem det_9_15 : detEntry 9 15=(-176296192421) := by rw [detEntry_from,val_9_15];decide
theorem det_9_16 : detEntry 9 16=(-8434951064) := by rw [detEntry_from,val_9_16];decide
theorem det_9_17 : detEntry 9 17=168124435635 := by rw [detEntry_from,val_9_17];decide
theorem det_9_18 : detEntry 9 18=(-93299494793) := by rw [detEntry_from,val_9_18];decide
theorem det_9_19 : detEntry 9 19=(-193760416963) := by rw [detEntry_from,val_9_19];decide
theorem det_9_20 : detEntry 9 20=48873835057 := by rw [detEntry_from,val_9_20];decide
theorem det_10_10 : detEntry 10 10=(-205922990929) := by rw [detEntry_from,val_10_10];decide
theorem det_10_11 : detEntry 10 11=(-1447045285) := by rw [detEntry_from,val_10_11];decide
theorem det_10_12 : detEntry 10 12=93697724495 := by rw [detEntry_from,val_10_12];decide
theorem det_10_13 : detEntry 10 13=(-98682682856) := by rw [detEntry_from,val_10_13];decide
theorem det_10_14 : detEntry 10 14=74993452978 := by rw [detEntry_from,val_10_14];decide
theorem det_10_15 : detEntry 10 15=8428180603 := by rw [detEntry_from,val_10_15];decide
theorem det_10_16 : detEntry 10 16=181357386275 := by rw [detEntry_from,val_10_16];decide
theorem det_10_17 : detEntry 10 17=171523612772 := by rw [detEntry_from,val_10_17];decide
theorem det_10_18 : detEntry 10 18=(-129227889835) := by rw [detEntry_from,val_10_18];decide
theorem det_10_19 : detEntry 10 19=108778513900 := by rw [detEntry_from,val_10_19];decide
theorem det_10_20 : detEntry 10 20=(-187768571423) := by rw [detEntry_from,val_10_20];decide
theorem det_11_11 : detEntry 11 11=276642099266 := by rw [detEntry_from,val_11_11];decide
theorem det_11_12 : detEntry 11 12=(-29137865812) := by rw [detEntry_from,val_11_12];decide
theorem det_11_13 : detEntry 11 13=(-1766694433) := by rw [detEntry_from,val_11_13];decide
theorem det_11_14 : detEntry 11 14=(-146367515666) := by rw [detEntry_from,val_11_14];decide
theorem det_11_15 : detEntry 11 15=(-57961631086) := by rw [detEntry_from,val_11_15];decide
theorem det_11_16 : detEntry 11 16=(-2152860569) := by rw [detEntry_from,val_11_16];decide
theorem det_11_17 : detEntry 11 17=24793373660 := by rw [detEntry_from,val_11_17];decide
theorem det_11_18 : detEntry 11 18=(-189216691552) := by rw [detEntry_from,val_11_18];decide
theorem det_11_19 : detEntry 11 19=(-103663033056) := by rw [detEntry_from,val_11_19];decide
theorem det_11_20 : detEntry 11 20=99164767503 := by rw [detEntry_from,val_11_20];decide
theorem det_12_12 : detEntry 12 12=(-234570130201) := by rw [detEntry_from,val_12_12];decide
theorem det_12_13 : detEntry 12 13=49295481435 := by rw [detEntry_from,val_12_13];decide
theorem det_12_14 : detEntry 12 14=(-138787982464) := by rw [detEntry_from,val_12_14];decide
theorem det_12_15 : detEntry 12 15=90603377235 := by rw [detEntry_from,val_12_15];decide
theorem det_12_16 : detEntry 12 16=(-150635235871) := by rw [detEntry_from,val_12_16];decide
theorem det_12_17 : detEntry 12 17=(-23995619358) := by rw [detEntry_from,val_12_17];decide
theorem det_12_18 : detEntry 12 18=(-90498550782) := by rw [detEntry_from,val_12_18];decide
theorem det_12_19 : detEntry 12 19=47956522337 := by rw [detEntry_from,val_12_19];decide
theorem det_12_20 : detEntry 12 20=(-74221543062) := by rw [detEntry_from,val_12_20];decide
theorem det_13_13 : detEntry 13 13=92829477834 := by rw [detEntry_from,val_13_13];decide
theorem det_13_14 : detEntry 13 14=(-67999471022) := by rw [detEntry_from,val_13_14];decide
theorem det_13_15 : detEntry 13 15=(-166886499866) := by rw [detEntry_from,val_13_15];decide
theorem det_13_16 : detEntry 13 16=(-72743872062) := by rw [detEntry_from,val_13_16];decide
theorem det_13_17 : detEntry 13 17=(-153464534445) := by rw [detEntry_from,val_13_17];decide
theorem det_13_18 : detEntry 13 18=(-98162419796) := by rw [detEntry_from,val_13_18];decide
theorem det_13_19 : detEntry 13 19=(-117170887987) := by rw [detEntry_from,val_13_19];decide
theorem det_13_20 : detEntry 13 20=(-186769551573) := by rw [detEntry_from,val_13_20];decide
theorem det_14_14 : detEntry 14 14=(-348615925783) := by rw [detEntry_from,val_14_14];decide
theorem det_14_15 : detEntry 14 15=27737925933 := by rw [detEntry_from,val_14_15];decide
theorem det_14_16 : detEntry 14 16=(-74670734089) := by rw [detEntry_from,val_14_16];decide
theorem det_14_17 : detEntry 14 17=30547141249 := by rw [detEntry_from,val_14_17];decide
theorem det_14_18 : detEntry 14 18=125122649173 := by rw [detEntry_from,val_14_18];decide
theorem det_14_19 : detEntry 14 19=(-9726493025) := by rw [detEntry_from,val_14_19];decide
theorem det_14_20 : detEntry 14 20=66290809407 := by rw [detEntry_from,val_14_20];decide
theorem det_15_15 : detEntry 15 15=195719125450 := by rw [detEntry_from,val_15_15];decide
theorem det_15_16 : detEntry 15 16=134758739170 := by rw [detEntry_from,val_15_16];decide
theorem det_15_17 : detEntry 15 17=(-142544395467) := by rw [detEntry_from,val_15_17];decide
theorem det_15_18 : detEntry 15 18=54328075997 := by rw [detEntry_from,val_15_18];decide
theorem det_15_19 : detEntry 15 19=66324676894 := by rw [detEntry_from,val_15_19];decide
theorem det_15_20 : detEntry 15 20=87547249699 := by rw [detEntry_from,val_15_20];decide
theorem det_16_16 : detEntry 16 16=(-3627370860) := by rw [detEntry_from,val_16_16];decide
theorem det_16_17 : detEntry 16 17=133480884208 := by rw [detEntry_from,val_16_17];decide
theorem det_16_18 : detEntry 16 18=74932316838 := by rw [detEntry_from,val_16_18];decide
theorem det_16_19 : detEntry 16 19=187432201382 := by rw [detEntry_from,val_16_19];decide
theorem det_16_20 : detEntry 16 20=20035586634 := by rw [detEntry_from,val_16_20];decide
theorem det_17_17 : detEntry 17 17=(-303998360235) := by rw [detEntry_from,val_17_17];decide
theorem det_17_18 : detEntry 17 18=(-59361586106) := by rw [detEntry_from,val_17_18];decide
theorem det_17_19 : detEntry 17 19=(-62319303231) := by rw [detEntry_from,val_17_19];decide
theorem det_17_20 : detEntry 17 20=177448756264 := by rw [detEntry_from,val_17_20];decide
theorem det_18_18 : detEntry 18 18=(-135910989646) := by rw [detEntry_from,val_18_18];decide
theorem det_18_19 : detEntry 18 19=55379636698 := by rw [detEntry_from,val_18_19];decide
theorem det_18_20 : detEntry 18 20=12455419198 := by rw [detEntry_from,val_18_20];decide
theorem det_19_19 : detEntry 19 19=155519807867 := by rw [detEntry_from,val_19_19];decide
theorem det_19_20 : detEntry 19 20=(-65220880255) := by rw [detEntry_from,val_19_20];decide
theorem det_20_20 : detEntry 20 20=(-151383788127) := by rw [detEntry_from,val_20_20];decide
def rowAbs (i : Nat) : Nat := (detEntry i 0).natAbs+(detEntry i 1).natAbs+(detEntry i 2).natAbs+(detEntry i 3).natAbs+(detEntry i 4).natAbs+(detEntry i 5).natAbs+(detEntry i 6).natAbs+(detEntry i 7).natAbs+(detEntry i 8).natAbs+(detEntry i 9).natAbs+(detEntry i 10).natAbs+(detEntry i 11).natAbs+(detEntry i 12).natAbs+(detEntry i 13).natAbs+(detEntry i 14).natAbs+(detEntry i 15).natAbs+(detEntry i 16).natAbs+(detEntry i 17).natAbs+(detEntry i 18).natAbs+(detEntry i 19).natAbs+(detEntry i 20).natAbs
theorem rowExact0 : rowAbs 0=2076338621489 := by rw [rowAbs,det_0_0,det_0_1,det_0_2,det_0_3,det_0_4,det_0_5,det_0_6,det_0_7,det_0_8,det_0_9,det_0_10,det_0_11,det_0_12,det_0_13,det_0_14,det_0_15,det_0_16,det_0_17,det_0_18,det_0_19,det_0_20];decide
theorem rowExact1 : rowAbs 1=2038987169635 := by rw [rowAbs,(detEntry_symm 1 0).trans det_0_1,det_1_1,det_1_2,det_1_3,det_1_4,det_1_5,det_1_6,det_1_7,det_1_8,det_1_9,det_1_10,det_1_11,det_1_12,det_1_13,det_1_14,det_1_15,det_1_16,det_1_17,det_1_18,det_1_19,det_1_20];decide
theorem rowExact2 : rowAbs 2=2362311586530 := by rw [rowAbs,(detEntry_symm 2 0).trans det_0_2,(detEntry_symm 2 1).trans det_1_2,det_2_2,det_2_3,det_2_4,det_2_5,det_2_6,det_2_7,det_2_8,det_2_9,det_2_10,det_2_11,det_2_12,det_2_13,det_2_14,det_2_15,det_2_16,det_2_17,det_2_18,det_2_19,det_2_20];decide
theorem rowExact3 : rowAbs 3=2245709371205 := by rw [rowAbs,(detEntry_symm 3 0).trans det_0_3,(detEntry_symm 3 1).trans det_1_3,(detEntry_symm 3 2).trans det_2_3,det_3_3,det_3_4,det_3_5,det_3_6,det_3_7,det_3_8,det_3_9,det_3_10,det_3_11,det_3_12,det_3_13,det_3_14,det_3_15,det_3_16,det_3_17,det_3_18,det_3_19,det_3_20];decide
theorem rowExact4 : rowAbs 4=2307225581744 := by rw [rowAbs,(detEntry_symm 4 0).trans det_0_4,(detEntry_symm 4 1).trans det_1_4,(detEntry_symm 4 2).trans det_2_4,(detEntry_symm 4 3).trans det_3_4,det_4_4,det_4_5,det_4_6,det_4_7,det_4_8,det_4_9,det_4_10,det_4_11,det_4_12,det_4_13,det_4_14,det_4_15,det_4_16,det_4_17,det_4_18,det_4_19,det_4_20];decide
theorem rowExact5 : rowAbs 5=2134806168462 := by rw [rowAbs,(detEntry_symm 5 0).trans det_0_5,(detEntry_symm 5 1).trans det_1_5,(detEntry_symm 5 2).trans det_2_5,(detEntry_symm 5 3).trans det_3_5,(detEntry_symm 5 4).trans det_4_5,det_5_5,det_5_6,det_5_7,det_5_8,det_5_9,det_5_10,det_5_11,det_5_12,det_5_13,det_5_14,det_5_15,det_5_16,det_5_17,det_5_18,det_5_19,det_5_20];decide
theorem rowExact6 : rowAbs 6=2031248134545 := by rw [rowAbs,(detEntry_symm 6 0).trans det_0_6,(detEntry_symm 6 1).trans det_1_6,(detEntry_symm 6 2).trans det_2_6,(detEntry_symm 6 3).trans det_3_6,(detEntry_symm 6 4).trans det_4_6,(detEntry_symm 6 5).trans det_5_6,det_6_6,det_6_7,det_6_8,det_6_9,det_6_10,det_6_11,det_6_12,det_6_13,det_6_14,det_6_15,det_6_16,det_6_17,det_6_18,det_6_19,det_6_20];decide
theorem rowExact7 : rowAbs 7=2039685100797 := by rw [rowAbs,(detEntry_symm 7 0).trans det_0_7,(detEntry_symm 7 1).trans det_1_7,(detEntry_symm 7 2).trans det_2_7,(detEntry_symm 7 3).trans det_3_7,(detEntry_symm 7 4).trans det_4_7,(detEntry_symm 7 5).trans det_5_7,(detEntry_symm 7 6).trans det_6_7,det_7_7,det_7_8,det_7_9,det_7_10,det_7_11,det_7_12,det_7_13,det_7_14,det_7_15,det_7_16,det_7_17,det_7_18,det_7_19,det_7_20];decide
theorem rowExact8 : rowAbs 8=1319170750753 := by rw [rowAbs,(detEntry_symm 8 0).trans det_0_8,(detEntry_symm 8 1).trans det_1_8,(detEntry_symm 8 2).trans det_2_8,(detEntry_symm 8 3).trans det_3_8,(detEntry_symm 8 4).trans det_4_8,(detEntry_symm 8 5).trans det_5_8,(detEntry_symm 8 6).trans det_6_8,(detEntry_symm 8 7).trans det_7_8,det_8_8,det_8_9,det_8_10,det_8_11,det_8_12,det_8_13,det_8_14,det_8_15,det_8_16,det_8_17,det_8_18,det_8_19,det_8_20];decide
theorem rowExact9 : rowAbs 9=2331287891172 := by rw [rowAbs,(detEntry_symm 9 0).trans det_0_9,(detEntry_symm 9 1).trans det_1_9,(detEntry_symm 9 2).trans det_2_9,(detEntry_symm 9 3).trans det_3_9,(detEntry_symm 9 4).trans det_4_9,(detEntry_symm 9 5).trans det_5_9,(detEntry_symm 9 6).trans det_6_9,(detEntry_symm 9 7).trans det_7_9,(detEntry_symm 9 8).trans det_8_9,det_9_9,det_9_10,det_9_11,det_9_12,det_9_13,det_9_14,det_9_15,det_9_16,det_9_17,det_9_18,det_9_19,det_9_20];decide
theorem rowExact10 : rowAbs 10=2186457465175 := by rw [rowAbs,(detEntry_symm 10 0).trans det_0_10,(detEntry_symm 10 1).trans det_1_10,(detEntry_symm 10 2).trans det_2_10,(detEntry_symm 10 3).trans det_3_10,(detEntry_symm 10 4).trans det_4_10,(detEntry_symm 10 5).trans det_5_10,(detEntry_symm 10 6).trans det_6_10,(detEntry_symm 10 7).trans det_7_10,(detEntry_symm 10 8).trans det_8_10,(detEntry_symm 10 9).trans det_9_10,det_10_10,det_10_11,det_10_12,det_10_13,det_10_14,det_10_15,det_10_16,det_10_17,det_10_18,det_10_19,det_10_20];decide
theorem rowExact11 : rowAbs 11=1568667375309 := by rw [rowAbs,(detEntry_symm 11 0).trans det_0_11,(detEntry_symm 11 1).trans det_1_11,(detEntry_symm 11 2).trans det_2_11,(detEntry_symm 11 3).trans det_3_11,(detEntry_symm 11 4).trans det_4_11,(detEntry_symm 11 5).trans det_5_11,(detEntry_symm 11 6).trans det_6_11,(detEntry_symm 11 7).trans det_7_11,(detEntry_symm 11 8).trans det_8_11,(detEntry_symm 11 9).trans det_9_11,(detEntry_symm 11 10).trans det_10_11,det_11_11,det_11_12,det_11_13,det_11_14,det_11_15,det_11_16,det_11_17,det_11_18,det_11_19,det_11_20];decide
theorem rowExact12 : rowAbs 12=1998770882148 := by rw [rowAbs,(detEntry_symm 12 0).trans det_0_12,(detEntry_symm 12 1).trans det_1_12,(detEntry_symm 12 2).trans det_2_12,(detEntry_symm 12 3).trans det_3_12,(detEntry_symm 12 4).trans det_4_12,(detEntry_symm 12 5).trans det_5_12,(detEntry_symm 12 6).trans det_6_12,(detEntry_symm 12 7).trans det_7_12,(detEntry_symm 12 8).trans det_8_12,(detEntry_symm 12 9).trans det_9_12,(detEntry_symm 12 10).trans det_10_12,(detEntry_symm 12 11).trans det_11_12,det_12_12,det_12_13,det_12_14,det_12_15,det_12_16,det_12_17,det_12_18,det_12_19,det_12_20];decide
theorem rowExact13 : rowAbs 13=2317328316910 := by rw [rowAbs,(detEntry_symm 13 0).trans det_0_13,(detEntry_symm 13 1).trans det_1_13,(detEntry_symm 13 2).trans det_2_13,(detEntry_symm 13 3).trans det_3_13,(detEntry_symm 13 4).trans det_4_13,(detEntry_symm 13 5).trans det_5_13,(detEntry_symm 13 6).trans det_6_13,(detEntry_symm 13 7).trans det_7_13,(detEntry_symm 13 8).trans det_8_13,(detEntry_symm 13 9).trans det_9_13,(detEntry_symm 13 10).trans det_10_13,(detEntry_symm 13 11).trans det_11_13,(detEntry_symm 13 12).trans det_12_13,det_13_13,det_13_14,det_13_15,det_13_16,det_13_17,det_13_18,det_13_19,det_13_20];decide
theorem rowExact14 : rowAbs 14=1933230761175 := by rw [rowAbs,(detEntry_symm 14 0).trans det_0_14,(detEntry_symm 14 1).trans det_1_14,(detEntry_symm 14 2).trans det_2_14,(detEntry_symm 14 3).trans det_3_14,(detEntry_symm 14 4).trans det_4_14,(detEntry_symm 14 5).trans det_5_14,(detEntry_symm 14 6).trans det_6_14,(detEntry_symm 14 7).trans det_7_14,(detEntry_symm 14 8).trans det_8_14,(detEntry_symm 14 9).trans det_9_14,(detEntry_symm 14 10).trans det_10_14,(detEntry_symm 14 11).trans det_11_14,(detEntry_symm 14 12).trans det_12_14,(detEntry_symm 14 13).trans det_13_14,det_14_14,det_14_15,det_14_16,det_14_17,det_14_18,det_14_19,det_14_20];decide
theorem rowExact15 : rowAbs 15=1990621100241 := by rw [rowAbs,(detEntry_symm 15 0).trans det_0_15,(detEntry_symm 15 1).trans det_1_15,(detEntry_symm 15 2).trans det_2_15,(detEntry_symm 15 3).trans det_3_15,(detEntry_symm 15 4).trans det_4_15,(detEntry_symm 15 5).trans det_5_15,(detEntry_symm 15 6).trans det_6_15,(detEntry_symm 15 7).trans det_7_15,(detEntry_symm 15 8).trans det_8_15,(detEntry_symm 15 9).trans det_9_15,(detEntry_symm 15 10).trans det_10_15,(detEntry_symm 15 11).trans det_11_15,(detEntry_symm 15 12).trans det_12_15,(detEntry_symm 15 13).trans det_13_15,(detEntry_symm 15 14).trans det_14_15,det_15_15,det_15_16,det_15_17,det_15_18,det_15_19,det_15_20];decide
theorem rowExact16 : rowAbs 16=1994063269243 := by rw [rowAbs,(detEntry_symm 16 0).trans det_0_16,(detEntry_symm 16 1).trans det_1_16,(detEntry_symm 16 2).trans det_2_16,(detEntry_symm 16 3).trans det_3_16,(detEntry_symm 16 4).trans det_4_16,(detEntry_symm 16 5).trans det_5_16,(detEntry_symm 16 6).trans det_6_16,(detEntry_symm 16 7).trans det_7_16,(detEntry_symm 16 8).trans det_8_16,(detEntry_symm 16 9).trans det_9_16,(detEntry_symm 16 10).trans det_10_16,(detEntry_symm 16 11).trans det_11_16,(detEntry_symm 16 12).trans det_12_16,(detEntry_symm 16 13).trans det_13_16,(detEntry_symm 16 14).trans det_14_16,(detEntry_symm 16 15).trans det_15_16,det_16_16,det_16_17,det_16_18,det_16_19,det_16_20];decide
theorem rowExact17 : rowAbs 17=2320663238299 := by rw [rowAbs,(detEntry_symm 17 0).trans det_0_17,(detEntry_symm 17 1).trans det_1_17,(detEntry_symm 17 2).trans det_2_17,(detEntry_symm 17 3).trans det_3_17,(detEntry_symm 17 4).trans det_4_17,(detEntry_symm 17 5).trans det_5_17,(detEntry_symm 17 6).trans det_6_17,(detEntry_symm 17 7).trans det_7_17,(detEntry_symm 17 8).trans det_8_17,(detEntry_symm 17 9).trans det_9_17,(detEntry_symm 17 10).trans det_10_17,(detEntry_symm 17 11).trans det_11_17,(detEntry_symm 17 12).trans det_12_17,(detEntry_symm 17 13).trans det_13_17,(detEntry_symm 17 14).trans det_14_17,(detEntry_symm 17 15).trans det_15_17,(detEntry_symm 17 16).trans det_16_17,det_17_17,det_17_18,det_17_19,det_17_20];decide
theorem rowExact18 : rowAbs 18=2246206704621 := by rw [rowAbs,(detEntry_symm 18 0).trans det_0_18,(detEntry_symm 18 1).trans det_1_18,(detEntry_symm 18 2).trans det_2_18,(detEntry_symm 18 3).trans det_3_18,(detEntry_symm 18 4).trans det_4_18,(detEntry_symm 18 5).trans det_5_18,(detEntry_symm 18 6).trans det_6_18,(detEntry_symm 18 7).trans det_7_18,(detEntry_symm 18 8).trans det_8_18,(detEntry_symm 18 9).trans det_9_18,(detEntry_symm 18 10).trans det_10_18,(detEntry_symm 18 11).trans det_11_18,(detEntry_symm 18 12).trans det_12_18,(detEntry_symm 18 13).trans det_13_18,(detEntry_symm 18 14).trans det_14_18,(detEntry_symm 18 15).trans det_15_18,(detEntry_symm 18 16).trans det_16_18,(detEntry_symm 18 17).trans det_17_18,det_18_18,det_18_19,det_18_20];decide
theorem rowExact19 : rowAbs 19=1735129952351 := by rw [rowAbs,(detEntry_symm 19 0).trans det_0_19,(detEntry_symm 19 1).trans det_1_19,(detEntry_symm 19 2).trans det_2_19,(detEntry_symm 19 3).trans det_3_19,(detEntry_symm 19 4).trans det_4_19,(detEntry_symm 19 5).trans det_5_19,(detEntry_symm 19 6).trans det_6_19,(detEntry_symm 19 7).trans det_7_19,(detEntry_symm 19 8).trans det_8_19,(detEntry_symm 19 9).trans det_9_19,(detEntry_symm 19 10).trans det_10_19,(detEntry_symm 19 11).trans det_11_19,(detEntry_symm 19 12).trans det_12_19,(detEntry_symm 19 13).trans det_13_19,(detEntry_symm 19 14).trans det_14_19,(detEntry_symm 19 15).trans det_15_19,(detEntry_symm 19 16).trans det_16_19,(detEntry_symm 19 17).trans det_17_19,(detEntry_symm 19 18).trans det_18_19,det_19_19,det_19_20];decide
theorem rowExact20 : rowAbs 20=1782958407559 := by rw [rowAbs,(detEntry_symm 20 0).trans det_0_20,(detEntry_symm 20 1).trans det_1_20,(detEntry_symm 20 2).trans det_2_20,(detEntry_symm 20 3).trans det_3_20,(detEntry_symm 20 4).trans det_4_20,(detEntry_symm 20 5).trans det_5_20,(detEntry_symm 20 6).trans det_6_20,(detEntry_symm 20 7).trans det_7_20,(detEntry_symm 20 8).trans det_8_20,(detEntry_symm 20 9).trans det_9_20,(detEntry_symm 20 10).trans det_10_20,(detEntry_symm 20 11).trans det_11_20,(detEntry_symm 20 12).trans det_12_20,(detEntry_symm 20 13).trans det_13_20,(detEntry_symm 20 14).trans det_14_20,(detEntry_symm 20 15).trans det_15_20,(detEntry_symm 20 16).trans det_16_20,(detEntry_symm 20 17).trans det_17_20,(detEntry_symm 20 18).trans det_18_20,(detEntry_symm 20 19).trans det_19_20,det_20_20];decide
theorem certified_rows {i : Nat} (hi : i<21) : rowAbs i ≤ 2362311586530 := by
  interval_cases i <;> simp [rowExact0,rowExact1,rowExact2,rowExact3,rowExact4,rowExact5,rowExact6,rowExact7,rowExact8,rowExact9,rowExact10,rowExact11,rowExact12,rowExact13,rowExact14,rowExact15,rowExact16,rowExact17,rowExact18,rowExact19,rowExact20]
theorem numerical_margin : (3:ℚ)/500 < (7258390620966233564936-2362311586530-435557704003912)/(1099511627776:ℚ)^2 := by norm_num
end SphericalDesigns.ExactC313
