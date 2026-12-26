import SphericalDesigns.ExactC313Left.Row00
import SphericalDesigns.ExactC313Left.Row01
import SphericalDesigns.ExactC313Left.Row02
import SphericalDesigns.ExactC313Left.Row03
import SphericalDesigns.ExactC313Left.Row04
import SphericalDesigns.ExactC313Left.Row05
import SphericalDesigns.ExactC313Left.Row06
import SphericalDesigns.ExactC313Left.Row07
import SphericalDesigns.ExactC313Left.Row08
import SphericalDesigns.ExactC313Left.Row09
import SphericalDesigns.ExactC313Left.Row10
import SphericalDesigns.ExactC313Left.Row11
import SphericalDesigns.ExactC313Left.Row12
import SphericalDesigns.ExactC313Left.Row13
import SphericalDesigns.ExactC313Left.Row14
import SphericalDesigns.ExactC313Left.Row15
import SphericalDesigns.ExactC313Left.Row16
import SphericalDesigns.ExactC313Left.Row17
import SphericalDesigns.ExactC313Left.Row18
import SphericalDesigns.ExactC313Left.Row19
import SphericalDesigns.ExactC313Left.Row20
import Mathlib.Tactic
namespace SphericalDesigns.ExactC313Left
set_option maxRecDepth 50000
set_option maxHeartbeats 12000000
def rowKnew0 : List Int := rowK0
def rowKnew1 : List Int := rowK1
def rowKnew2 : List Int := rowK2
def rowKnew3 : List Int := rowK3
def rowKnew4 : List Int := rowK4
def rowKnew5 : List Int := rowK5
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
def rowKnew16 : List Int := rowK16
def rowKnew17 : List Int := rowK17
def rowKnew18 : List Int := rowK18
def rowKnew19 : List Int := rowK19
def rowKnew20 : List Int := rowK20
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

theorem det_0_0 : detEntry 0 0=(-71778040543) := by rw [detEntry_from,val_0_0];decide
theorem det_0_1 : detEntry 0 1=78459328147 := by rw [detEntry_from,val_0_1];decide
theorem det_0_2 : detEntry 0 2=(-2480946533) := by rw [detEntry_from,val_0_2];decide
theorem det_0_3 : detEntry 0 3=103240878610 := by rw [detEntry_from,val_0_3];decide
theorem det_0_4 : detEntry 0 4=146707240658 := by rw [detEntry_from,val_0_4];decide
theorem det_0_5 : detEntry 0 5=86018976646 := by rw [detEntry_from,val_0_5];decide
theorem det_0_6 : detEntry 0 6=70111078408 := by rw [detEntry_from,val_0_6];decide
theorem det_0_7 : detEntry 0 7=134630621711 := by rw [detEntry_from,val_0_7];decide
theorem det_0_8 : detEntry 0 8=92170541615 := by rw [detEntry_from,val_0_8];decide
theorem det_0_9 : detEntry 0 9=(-135254295478) := by rw [detEntry_from,val_0_9];decide
theorem det_0_10 : detEntry 0 10=40836370674 := by rw [detEntry_from,val_0_10];decide
theorem det_0_11 : detEntry 0 11=26616913509 := by rw [detEntry_from,val_0_11];decide
theorem det_0_12 : detEntry 0 12=(-10350401265) := by rw [detEntry_from,val_0_12];decide
theorem det_0_13 : detEntry 0 13=(-28737664120) := by rw [detEntry_from,val_0_13];decide
theorem det_0_14 : detEntry 0 14=(-124302297195) := by rw [detEntry_from,val_0_14];decide
theorem det_0_15 : detEntry 0 15=(-123939160611) := by rw [detEntry_from,val_0_15];decide
theorem det_0_16 : detEntry 0 16=(-97528979811) := by rw [detEntry_from,val_0_16];decide
theorem det_0_17 : detEntry 0 17=(-17906293212) := by rw [detEntry_from,val_0_17];decide
theorem det_0_18 : detEntry 0 18=34170674732 := by rw [detEntry_from,val_0_18];decide
theorem det_0_19 : detEntry 0 19=(-53218270528) := by rw [detEntry_from,val_0_19];decide
theorem det_0_20 : detEntry 0 20=(-130660671830) := by rw [detEntry_from,val_0_20];decide
theorem det_1_1 : detEntry 1 1=25459427771 := by rw [detEntry_from,val_1_1];decide
theorem det_1_2 : detEntry 1 2=162990300705 := by rw [detEntry_from,val_1_2];decide
theorem det_1_3 : detEntry 1 3=(-156175664987) := by rw [detEntry_from,val_1_3];decide
theorem det_1_4 : detEntry 1 4=(-40062825716) := by rw [detEntry_from,val_1_4];decide
theorem det_1_5 : detEntry 1 5=(-194330347041) := by rw [detEntry_from,val_1_5];decide
theorem det_1_6 : detEntry 1 6=59959975811 := by rw [detEntry_from,val_1_6];decide
theorem det_1_7 : detEntry 1 7=20600540994 := by rw [detEntry_from,val_1_7];decide
theorem det_1_8 : detEntry 1 8=(-109088820320) := by rw [detEntry_from,val_1_8];decide
theorem det_1_9 : detEntry 1 9=(-10598734872) := by rw [detEntry_from,val_1_9];decide
theorem det_1_10 : detEntry 1 10=(-109079037629) := by rw [detEntry_from,val_1_10];decide
theorem det_1_11 : detEntry 1 11=(-111842320607) := by rw [detEntry_from,val_1_11];decide
theorem det_1_12 : detEntry 1 12=149275502852 := by rw [detEntry_from,val_1_12];decide
theorem det_1_13 : detEntry 1 13=189591983131 := by rw [detEntry_from,val_1_13];decide
theorem det_1_14 : detEntry 1 14=29581288378 := by rw [detEntry_from,val_1_14];decide
theorem det_1_15 : detEntry 1 15=(-49305808588) := by rw [detEntry_from,val_1_15];decide
theorem det_1_16 : detEntry 1 16=(-34145473985) := by rw [detEntry_from,val_1_16];decide
theorem det_1_17 : detEntry 1 17=(-188522010004) := by rw [detEntry_from,val_1_17];decide
theorem det_1_18 : detEntry 1 18=(-896867163) := by rw [detEntry_from,val_1_18];decide
theorem det_1_19 : detEntry 1 19=(-144127832517) := by rw [detEntry_from,val_1_19];decide
theorem det_1_20 : detEntry 1 20=(-177709390903) := by rw [detEntry_from,val_1_20];decide
theorem det_2_2 : detEntry 2 2=(-345867259100) := by rw [detEntry_from,val_2_2];decide
theorem det_2_3 : detEntry 2 3=(-18582605645) := by rw [detEntry_from,val_2_3];decide
theorem det_2_4 : detEntry 2 4=183505449313 := by rw [detEntry_from,val_2_4];decide
theorem det_2_5 : detEntry 2 5=(-174894640182) := by rw [detEntry_from,val_2_5];decide
theorem det_2_6 : detEntry 2 6=(-95393238104) := by rw [detEntry_from,val_2_6];decide
theorem det_2_7 : detEntry 2 7=(-54528865226) := by rw [detEntry_from,val_2_7];decide
theorem det_2_8 : detEntry 2 8=(-79377035658) := by rw [detEntry_from,val_2_8];decide
theorem det_2_9 : detEntry 2 9=76611300361 := by rw [detEntry_from,val_2_9];decide
theorem det_2_10 : detEntry 2 10=(-181205040481) := by rw [detEntry_from,val_2_10];decide
theorem det_2_11 : detEntry 2 11=(-3450267801) := by rw [detEntry_from,val_2_11];decide
theorem det_2_12 : detEntry 2 12=(-1747702859) := by rw [detEntry_from,val_2_12];decide
theorem det_2_13 : detEntry 2 13=(-156343760528) := by rw [detEntry_from,val_2_13];decide
theorem det_2_14 : detEntry 2 14=(-13950608976) := by rw [detEntry_from,val_2_14];decide
theorem det_2_15 : detEntry 2 15=83838453156 := by rw [detEntry_from,val_2_15];decide
theorem det_2_16 : detEntry 2 16=5617793375 := by rw [detEntry_from,val_2_16];decide
theorem det_2_17 : detEntry 2 17=(-142248206059) := by rw [detEntry_from,val_2_17];decide
theorem det_2_18 : detEntry 2 18=(-142258052360) := by rw [detEntry_from,val_2_18];decide
theorem det_2_19 : detEntry 2 19=(-82769991671) := by rw [detEntry_from,val_2_19];decide
theorem det_2_20 : detEntry 2 20=30220980813 := by rw [detEntry_from,val_2_20];decide
theorem det_3_3 : detEntry 3 3=133995854244 := by rw [detEntry_from,val_3_3];decide
theorem det_3_4 : detEntry 3 4=87681543751 := by rw [detEntry_from,val_3_4];decide
theorem det_3_5 : detEntry 3 5=57784349479 := by rw [detEntry_from,val_3_5];decide
theorem det_3_6 : detEntry 3 6=(-75016690183) := by rw [detEntry_from,val_3_6];decide
theorem det_3_7 : detEntry 3 7=(-184235907316) := by rw [detEntry_from,val_3_7];decide
theorem det_3_8 : detEntry 3 8=178870178672 := by rw [detEntry_from,val_3_8];decide
theorem det_3_9 : detEntry 3 9=115938511951 := by rw [detEntry_from,val_3_9];decide
theorem det_3_10 : detEntry 3 10=(-147635061248) := by rw [detEntry_from,val_3_10];decide
theorem det_3_11 : detEntry 3 11=162654168598 := by rw [detEntry_from,val_3_11];decide
theorem det_3_12 : detEntry 3 12=(-25129205726) := by rw [detEntry_from,val_3_12];decide
theorem det_3_13 : detEntry 3 13=176753791592 := by rw [detEntry_from,val_3_13];decide
theorem det_3_14 : detEntry 3 14=(-123580883746) := by rw [detEntry_from,val_3_14];decide
theorem det_3_15 : detEntry 3 15=124965396446 := by rw [detEntry_from,val_3_15];decide
theorem det_3_16 : detEntry 3 16=77552690375 := by rw [detEntry_from,val_3_16];decide
theorem det_3_17 : detEntry 3 17=142729729502 := by rw [detEntry_from,val_3_17];decide
theorem det_3_18 : detEntry 3 18=155277653505 := by rw [detEntry_from,val_3_18];decide
theorem det_3_19 : detEntry 3 19=(-186047458187) := by rw [detEntry_from,val_3_19];decide
theorem det_3_20 : detEntry 3 20=(-77027982379) := by rw [detEntry_from,val_3_20];decide
theorem det_4_4 : detEntry 4 4=(-116753973960) := by rw [detEntry_from,val_4_4];decide
theorem det_4_5 : detEntry 4 5=(-65299160864) := by rw [detEntry_from,val_4_5];decide
theorem det_4_6 : detEntry 4 6=(-99265123008) := by rw [detEntry_from,val_4_6];decide
theorem det_4_7 : detEntry 4 7=156378644441 := by rw [detEntry_from,val_4_7];decide
theorem det_4_8 : detEntry 4 8=(-59832370878) := by rw [detEntry_from,val_4_8];decide
theorem det_4_9 : detEntry 4 9=(-53757569153) := by rw [detEntry_from,val_4_9];decide
theorem det_4_10 : detEntry 4 10=(-5574705160) := by rw [detEntry_from,val_4_10];decide
theorem det_4_11 : detEntry 4 11=(-119164001048) := by rw [detEntry_from,val_4_11];decide
theorem det_4_12 : detEntry 4 12=40283571230 := by rw [detEntry_from,val_4_12];decide
theorem det_4_13 : detEntry 4 13=130523386910 := by rw [detEntry_from,val_4_13];decide
theorem det_4_14 : detEntry 4 14=(-36105329878) := by rw [detEntry_from,val_4_14];decide
theorem det_4_15 : detEntry 4 15=100764728034 := by rw [detEntry_from,val_4_15];decide
theorem det_4_16 : detEntry 4 16=16447801500 := by rw [detEntry_from,val_4_16];decide
theorem det_4_17 : detEntry 4 17=(-154147641503) := by rw [detEntry_from,val_4_17];decide
theorem det_4_18 : detEntry 4 18=(-167215695143) := by rw [detEntry_from,val_4_18];decide
theorem det_4_19 : detEntry 4 19=(-162024464684) := by rw [detEntry_from,val_4_19];decide
theorem det_4_20 : detEntry 4 20=(-11440333206) := by rw [detEntry_from,val_4_20];decide
theorem det_5_5 : detEntry 5 5=(-169151115236) := by rw [detEntry_from,val_5_5];decide
theorem det_5_6 : detEntry 5 6=168252157708 := by rw [detEntry_from,val_5_6];decide
theorem det_5_7 : detEntry 5 7=(-80356426880) := by rw [detEntry_from,val_5_7];decide
theorem det_5_8 : detEntry 5 8=110150951937 := by rw [detEntry_from,val_5_8];decide
theorem det_5_9 : detEntry 5 9=28952584222 := by rw [detEntry_from,val_5_9];decide
theorem det_5_10 : detEntry 5 10=79072668003 := by rw [detEntry_from,val_5_10];decide
theorem det_5_11 : detEntry 5 11=(-39093273985) := by rw [detEntry_from,val_5_11];decide
theorem det_5_12 : detEntry 5 12=(-101923872111) := by rw [detEntry_from,val_5_12];decide
theorem det_5_13 : detEntry 5 13=26051743096 := by rw [detEntry_from,val_5_13];decide
theorem det_5_14 : detEntry 5 14=131729571944 := by rw [detEntry_from,val_5_14];decide
theorem det_5_15 : detEntry 5 15=(-103818312605) := by rw [detEntry_from,val_5_15];decide
theorem det_5_16 : detEntry 5 16=144761033631 := by rw [detEntry_from,val_5_16];decide
theorem det_5_17 : detEntry 5 17=(-58329915056) := by rw [detEntry_from,val_5_17];decide
theorem det_5_18 : detEntry 5 18=(-111091819889) := by rw [detEntry_from,val_5_18];decide
theorem det_5_19 : detEntry 5 19=147513614708 := by rw [detEntry_from,val_5_19];decide
theorem det_5_20 : detEntry 5 20=178618626722 := by rw [detEntry_from,val_5_20];decide
theorem det_6_6 : detEntry 6 6=375247008670 := by rw [detEntry_from,val_6_6];decide
theorem det_6_7 : detEntry 6 7=87941744372 := by rw [detEntry_from,val_6_7];decide
theorem det_6_8 : detEntry 6 8=51052057699 := by rw [detEntry_from,val_6_8];decide
theorem det_6_9 : detEntry 6 9=153435031092 := by rw [detEntry_from,val_6_9];decide
theorem det_6_10 : detEntry 6 10=(-150070055314) := by rw [detEntry_from,val_6_10];decide
theorem det_6_11 : detEntry 6 11=58441147755 := by rw [detEntry_from,val_6_11];decide
theorem det_6_12 : detEntry 6 12=(-85504264506) := by rw [detEntry_from,val_6_12];decide
theorem det_6_13 : detEntry 6 13=62607475002 := by rw [detEntry_from,val_6_13];decide
theorem det_6_14 : detEntry 6 14=(-75029170996) := by rw [detEntry_from,val_6_14];decide
theorem det_6_15 : detEntry 6 15=(-124595549663) := by rw [detEntry_from,val_6_15];decide
theorem det_6_16 : detEntry 6 16=(-88775195701) := by rw [detEntry_from,val_6_16];decide
theorem det_6_17 : detEntry 6 17=30151227621 := by rw [detEntry_from,val_6_17];decide
theorem det_6_18 : detEntry 6 18=(-74444709975) := by rw [detEntry_from,val_6_18];decide
theorem det_6_19 : detEntry 6 19=123824083971 := by rw [detEntry_from,val_6_19];decide
theorem det_6_20 : detEntry 6 20=(-48586068040) := by rw [detEntry_from,val_6_20];decide
theorem det_7_7 : detEntry 7 7=192995836737 := by rw [detEntry_from,val_7_7];decide
theorem det_7_8 : detEntry 7 8=132604529590 := by rw [detEntry_from,val_7_8];decide
theorem det_7_9 : detEntry 7 9=33936940632 := by rw [detEntry_from,val_7_9];decide
theorem det_7_10 : detEntry 7 10=59224290244 := by rw [detEntry_from,val_7_10];decide
theorem det_7_11 : detEntry 7 11=(-113553279584) := by rw [detEntry_from,val_7_11];decide
theorem det_7_12 : detEntry 7 12=88260998252 := by rw [detEntry_from,val_7_12];decide
theorem det_7_13 : detEntry 7 13=182719131818 := by rw [detEntry_from,val_7_13];decide
theorem det_7_14 : detEntry 7 14=(-135198690823) := by rw [detEntry_from,val_7_14];decide
theorem det_7_15 : detEntry 7 15=(-195103183637) := by rw [detEntry_from,val_7_15];decide
theorem det_7_16 : detEntry 7 16=5746669574 := by rw [detEntry_from,val_7_16];decide
theorem det_7_17 : detEntry 7 17=181295942515 := by rw [detEntry_from,val_7_17];decide
theorem det_7_18 : detEntry 7 18=(-3456876681) := by rw [detEntry_from,val_7_18];decide
theorem det_7_19 : detEntry 7 19=(-17306009761) := by rw [detEntry_from,val_7_19];decide
theorem det_7_20 : detEntry 7 20=67492899520 := by rw [detEntry_from,val_7_20];decide
theorem det_8_8 : detEntry 8 8=59356333095 := by rw [detEntry_from,val_8_8];decide
theorem det_8_9 : detEntry 8 9=(-153387787599) := by rw [detEntry_from,val_8_9];decide
theorem det_8_10 : detEntry 8 10=150431208910 := by rw [detEntry_from,val_8_10];decide
theorem det_8_11 : detEntry 8 11=92331907273 := by rw [detEntry_from,val_8_11];decide
theorem det_8_12 : detEntry 8 12=13267597963 := by rw [detEntry_from,val_8_12];decide
theorem det_8_13 : detEntry 8 13=(-123236448363) := by rw [detEntry_from,val_8_13];decide
theorem det_8_14 : detEntry 8 14=105701672338 := by rw [detEntry_from,val_8_14];decide
theorem det_8_15 : detEntry 8 15=138674931414 := by rw [detEntry_from,val_8_15];decide
theorem det_8_16 : detEntry 8 16=46805762908 := by rw [detEntry_from,val_8_16];decide
theorem det_8_17 : detEntry 8 17=(-92288978915) := by rw [detEntry_from,val_8_17];decide
theorem det_8_18 : detEntry 8 18=86330948052 := by rw [detEntry_from,val_8_18];decide
theorem det_8_19 : detEntry 8 19=(-142548936205) := by rw [detEntry_from,val_8_19];decide
theorem det_8_20 : detEntry 8 20=133924095024 := by rw [detEntry_from,val_8_20];decide
theorem det_9_9 : detEntry 9 9=324186656143 := by rw [detEntry_from,val_9_9];decide
theorem det_9_10 : detEntry 9 10=(-62897854339) := by rw [detEntry_from,val_9_10];decide
theorem det_9_11 : detEntry 9 11=(-70354218488) := by rw [detEntry_from,val_9_11];decide
theorem det_9_12 : detEntry 9 12=29421216530 := by rw [detEntry_from,val_9_12];decide
theorem det_9_13 : detEntry 9 13=51464344242 := by rw [detEntry_from,val_9_13];decide
theorem det_9_14 : detEntry 9 14=(-59969151951) := by rw [detEntry_from,val_9_14];decide
theorem det_9_15 : detEntry 9 15=24064358619 := by rw [detEntry_from,val_9_15];decide
theorem det_9_16 : detEntry 9 16=177901619571 := by rw [detEntry_from,val_9_16];decide
theorem det_9_17 : detEntry 9 17=189666855005 := by rw [detEntry_from,val_9_17];decide
theorem det_9_18 : detEntry 9 18=(-171629507581) := by rw [detEntry_from,val_9_18];decide
theorem det_9_19 : detEntry 9 19=(-107982042351) := by rw [detEntry_from,val_9_19];decide
theorem det_9_20 : detEntry 9 20=81347161737 := by rw [detEntry_from,val_9_20];decide
theorem det_10_10 : detEntry 10 10=(-301797759558) := by rw [detEntry_from,val_10_10];decide
theorem det_10_11 : detEntry 10 11=92046833305 := by rw [detEntry_from,val_10_11];decide
theorem det_10_12 : detEntry 10 12=(-157514507029) := by rw [detEntry_from,val_10_12];decide
theorem det_10_13 : detEntry 10 13=70752946419 := by rw [detEntry_from,val_10_13];decide
theorem det_10_14 : detEntry 10 14=(-45931338958) := by rw [detEntry_from,val_10_14];decide
theorem det_10_15 : detEntry 10 15=(-168001994648) := by rw [detEntry_from,val_10_15];decide
theorem det_10_16 : detEntry 10 16=(-115145437072) := by rw [detEntry_from,val_10_16];decide
theorem det_10_17 : detEntry 10 17=(-52334728788) := by rw [detEntry_from,val_10_17];decide
theorem det_10_18 : detEntry 10 18=98403421466 := by rw [detEntry_from,val_10_18];decide
theorem det_10_19 : detEntry 10 19=(-192909251) := by rw [detEntry_from,val_10_19];decide
theorem det_10_20 : detEntry 10 20=111235234163 := by rw [detEntry_from,val_10_20];decide
theorem det_11_11 : detEntry 11 11=251587215391 := by rw [detEntry_from,val_11_11];decide
theorem det_11_12 : detEntry 11 12=(-33780565346) := by rw [detEntry_from,val_11_12];decide
theorem det_11_13 : detEntry 11 13=177728374709 := by rw [detEntry_from,val_11_13];decide
theorem det_11_14 : detEntry 11 14=(-173369459979) := by rw [detEntry_from,val_11_14];decide
theorem det_11_15 : detEntry 11 15=154882822502 := by rw [detEntry_from,val_11_15];decide
theorem det_11_16 : detEntry 11 16=(-144773166620) := by rw [detEntry_from,val_11_16];decide
theorem det_11_17 : detEntry 11 17=197366363458 := by rw [detEntry_from,val_11_17];decide
theorem det_11_18 : detEntry 11 18=(-111438912044) := by rw [detEntry_from,val_11_18];decide
theorem det_11_19 : detEntry 11 19=(-17463831762) := by rw [detEntry_from,val_11_19];decide
theorem det_11_20 : detEntry 11 20=75346261252 := by rw [detEntry_from,val_11_20];decide
theorem det_12_12 : detEntry 12 12=(-128157720829) := by rw [detEntry_from,val_12_12];decide
theorem det_12_13 : detEntry 12 13=(-94341838668) := by rw [detEntry_from,val_12_13];decide
theorem det_12_14 : detEntry 12 14=119811960014 := by rw [detEntry_from,val_12_14];decide
theorem det_12_15 : detEntry 12 15=133003460145 := by rw [detEntry_from,val_12_15];decide
theorem det_12_16 : detEntry 12 16=(-20722976555) := by rw [detEntry_from,val_12_16];decide
theorem det_12_17 : detEntry 12 17=26644010794 := by rw [detEntry_from,val_12_17];decide
theorem det_12_18 : detEntry 12 18=(-28130287055) := by rw [detEntry_from,val_12_18];decide
theorem det_12_19 : detEntry 12 19=50775433118 := by rw [detEntry_from,val_12_19];decide
theorem det_12_20 : detEntry 12 20=103541405777 := by rw [detEntry_from,val_12_20];decide
theorem det_13_13 : detEntry 13 13=76008950326 := by rw [detEntry_from,val_13_13];decide
theorem det_13_14 : detEntry 13 14=(-188853713329) := by rw [detEntry_from,val_13_14];decide
theorem det_13_15 : detEntry 13 15=128703691433 := by rw [detEntry_from,val_13_15];decide
theorem det_13_16 : detEntry 13 16=(-134515216287) := by rw [detEntry_from,val_13_16];decide
theorem det_13_17 : detEntry 13 17=108095955354 := by rw [detEntry_from,val_13_17];decide
theorem det_13_18 : detEntry 13 18=(-164796368364) := by rw [detEntry_from,val_13_18];decide
theorem det_13_19 : detEntry 13 19=(-161771532300) := by rw [detEntry_from,val_13_19];decide
theorem det_13_20 : detEntry 13 20=(-22121430100) := by rw [detEntry_from,val_13_20];decide
theorem det_14_14 : detEntry 14 14=145939972514 := by rw [detEntry_from,val_14_14];decide
theorem det_14_15 : detEntry 14 15=(-156163280210) := by rw [detEntry_from,val_14_15];decide
theorem det_14_16 : detEntry 14 16=55681694831 := by rw [detEntry_from,val_14_16];decide
theorem det_14_17 : detEntry 14 17=(-159852900835) := by rw [detEntry_from,val_14_17];decide
theorem det_14_18 : detEntry 14 18=140429515533 := by rw [detEntry_from,val_14_18];decide
theorem det_14_19 : detEntry 14 19=106988046509 := by rw [detEntry_from,val_14_19];decide
theorem det_14_20 : detEntry 14 20=61261848873 := by rw [detEntry_from,val_14_20];decide
theorem det_15_15 : detEntry 15 15=(-140215776697) := by rw [detEntry_from,val_15_15];decide
theorem det_15_16 : detEntry 15 16=62856341359 := by rw [detEntry_from,val_15_16];decide
theorem det_15_17 : detEntry 15 17=86790705897 := by rw [detEntry_from,val_15_17];decide
theorem det_15_18 : detEntry 15 18=(-144011256404) := by rw [detEntry_from,val_15_18];decide
theorem det_15_19 : detEntry 15 19=107771405541 := by rw [detEntry_from,val_15_19];decide
theorem det_15_20 : detEntry 15 20=(-183079340207) := by rw [detEntry_from,val_15_20];decide
theorem det_16_16 : detEntry 16 16=125320568852 := by rw [detEntry_from,val_16_16];decide
theorem det_16_17 : detEntry 16 17=189289768849 := by rw [detEntry_from,val_16_17];decide
theorem det_16_18 : detEntry 16 18=32124066428 := by rw [detEntry_from,val_16_18];decide
theorem det_16_19 : detEntry 16 19=(-182043754277) := by rw [detEntry_from,val_16_19];decide
theorem det_16_20 : detEntry 16 20=(-168694942033) := by rw [detEntry_from,val_16_20];decide
theorem det_17_17 : detEntry 17 17=210931263519 := by rw [detEntry_from,val_17_17];decide
theorem det_17_18 : detEntry 17 18=105610377226 := by rw [detEntry_from,val_17_18];decide
theorem det_17_19 : detEntry 17 19=(-159406751367) := by rw [detEntry_from,val_17_19];decide
theorem det_17_20 : detEntry 17 20=(-146232351887) := by rw [detEntry_from,val_17_20];decide
theorem det_18_18 : detEntry 18 18=(-288693407700) := by rw [detEntry_from,val_18_18];decide
theorem det_18_19 : detEntry 18 19=40315228972 := by rw [detEntry_from,val_18_19];decide
theorem det_18_20 : detEntry 18 20=(-18099834645) := by rw [detEntry_from,val_18_20];decide
theorem det_19_19 : detEntry 19 19=(-120051000645) := by rw [detEntry_from,val_19_19];decide
theorem det_19_20 : detEntry 19 20=36294668290 := by rw [detEntry_from,val_19_20];decide
theorem det_20_20 : detEntry 20 20=(-215164627506) := by rw [detEntry_from,val_20_20];decide
def rowAbs (i : Nat) : Nat := (detEntry i 0).natAbs+(detEntry i 1).natAbs+(detEntry i 2).natAbs+(detEntry i 3).natAbs+(detEntry i 4).natAbs+(detEntry i 5).natAbs+(detEntry i 6).natAbs+(detEntry i 7).natAbs+(detEntry i 8).natAbs+(detEntry i 9).natAbs+(detEntry i 10).natAbs+(detEntry i 11).natAbs+(detEntry i 12).natAbs+(detEntry i 13).natAbs+(detEntry i 14).natAbs+(detEntry i 15).natAbs+(detEntry i 16).natAbs+(detEntry i 17).natAbs+(detEntry i 18).natAbs+(detEntry i 19).natAbs+(detEntry i 20).natAbs
theorem rowExact0 : rowAbs 0=1609119645836 := by rw [rowAbs,det_0_0,det_0_1,det_0_2,det_0_3,det_0_4,det_0_5,det_0_6,det_0_7,det_0_8,det_0_9,det_0_10,det_0_11,det_0_12,det_0_13,det_0_14,det_0_15,det_0_16,det_0_17,det_0_18,det_0_19,det_0_20];decide
theorem rowExact1 : rowAbs 1=2041803482121 := by rw [rowAbs,(detEntry_symm 1 0).trans det_0_1,det_1_1,det_1_2,det_1_3,det_1_4,det_1_5,det_1_6,det_1_7,det_1_8,det_1_9,det_1_10,det_1_11,det_1_12,det_1_13,det_1_14,det_1_15,det_1_16,det_1_17,det_1_18,det_1_19,det_1_20];decide
theorem rowExact2 : rowAbs 2=2037882498906 := by rw [rowAbs,(detEntry_symm 2 0).trans det_0_2,(detEntry_symm 2 1).trans det_1_2,det_2_2,det_2_3,det_2_4,det_2_5,det_2_6,det_2_7,det_2_8,det_2_9,det_2_10,det_2_11,det_2_12,det_2_13,det_2_14,det_2_15,det_2_16,det_2_17,det_2_18,det_2_19,det_2_20];decide
theorem rowExact3 : rowAbs 3=2510876206142 := by rw [rowAbs,(detEntry_symm 3 0).trans det_0_3,(detEntry_symm 3 1).trans det_1_3,(detEntry_symm 3 2).trans det_2_3,det_3_3,det_3_4,det_3_5,det_3_6,det_3_7,det_3_8,det_3_9,det_3_10,det_3_11,det_3_12,det_3_13,det_3_14,det_3_15,det_3_16,det_3_17,det_3_18,det_3_19,det_3_20];decide
theorem rowExact4 : rowAbs 4=1952935560038 := by rw [rowAbs,(detEntry_symm 4 0).trans det_0_4,(detEntry_symm 4 1).trans det_1_4,(detEntry_symm 4 2).trans det_2_4,(detEntry_symm 4 3).trans det_3_4,det_4_4,det_4_5,det_4_6,det_4_7,det_4_8,det_4_9,det_4_10,det_4_11,det_4_12,det_4_13,det_4_14,det_4_15,det_4_16,det_4_17,det_4_18,det_4_19,det_4_20];decide
theorem rowExact5 : rowAbs 5=2257195161945 := by rw [rowAbs,(detEntry_symm 5 0).trans det_0_5,(detEntry_symm 5 1).trans det_1_5,(detEntry_symm 5 2).trans det_2_5,(detEntry_symm 5 3).trans det_3_5,(detEntry_symm 5 4).trans det_4_5,det_5_5,det_5_6,det_5_7,det_5_8,det_5_9,det_5_10,det_5_11,det_5_12,det_5_13,det_5_14,det_5_15,det_5_16,det_5_17,det_5_18,det_5_19,det_5_20];decide
theorem rowExact6 : rowAbs 6=2157703053599 := by rw [rowAbs,(detEntry_symm 6 0).trans det_0_6,(detEntry_symm 6 1).trans det_1_6,(detEntry_symm 6 2).trans det_2_6,(detEntry_symm 6 3).trans det_3_6,(detEntry_symm 6 4).trans det_4_6,(detEntry_symm 6 5).trans det_5_6,det_6_6,det_6_7,det_6_8,det_6_9,det_6_10,det_6_11,det_6_12,det_6_13,det_6_14,det_6_15,det_6_16,det_6_17,det_6_18,det_6_19,det_6_20];decide
theorem rowExact7 : rowAbs 7=2127568030308 := by rw [rowAbs,(detEntry_symm 7 0).trans det_0_7,(detEntry_symm 7 1).trans det_1_7,(detEntry_symm 7 2).trans det_2_7,(detEntry_symm 7 3).trans det_3_7,(detEntry_symm 7 4).trans det_4_7,(detEntry_symm 7 5).trans det_5_7,(detEntry_symm 7 6).trans det_6_7,det_7_7,det_7_8,det_7_9,det_7_10,det_7_11,det_7_12,det_7_13,det_7_14,det_7_15,det_7_16,det_7_17,det_7_18,det_7_19,det_7_20];decide
theorem rowExact8 : rowAbs 8=2151433094428 := by rw [rowAbs,(detEntry_symm 8 0).trans det_0_8,(detEntry_symm 8 1).trans det_1_8,(detEntry_symm 8 2).trans det_2_8,(detEntry_symm 8 3).trans det_3_8,(detEntry_symm 8 4).trans det_4_8,(detEntry_symm 8 5).trans det_5_8,(detEntry_symm 8 6).trans det_6_8,(detEntry_symm 8 7).trans det_7_8,det_8_8,det_8_9,det_8_10,det_8_11,det_8_12,det_8_13,det_8_14,det_8_15,det_8_16,det_8_17,det_8_18,det_8_19,det_8_20];decide
theorem rowExact9 : rowAbs 9=2112757741917 := by rw [rowAbs,(detEntry_symm 9 0).trans det_0_9,(detEntry_symm 9 1).trans det_1_9,(detEntry_symm 9 2).trans det_2_9,(detEntry_symm 9 3).trans det_3_9,(detEntry_symm 9 4).trans det_4_9,(detEntry_symm 9 5).trans det_5_9,(detEntry_symm 9 6).trans det_6_9,(detEntry_symm 9 7).trans det_7_9,(detEntry_symm 9 8).trans det_8_9,det_9_9,det_9_10,det_9_11,det_9_12,det_9_13,det_9_14,det_9_15,det_9_16,det_9_17,det_9_18,det_9_19,det_9_20];decide
theorem rowExact10 : rowAbs 10=2199383402659 := by rw [rowAbs,(detEntry_symm 10 0).trans det_0_10,(detEntry_symm 10 1).trans det_1_10,(detEntry_symm 10 2).trans det_2_10,(detEntry_symm 10 3).trans det_3_10,(detEntry_symm 10 4).trans det_4_10,(detEntry_symm 10 5).trans det_5_10,(detEntry_symm 10 6).trans det_6_10,(detEntry_symm 10 7).trans det_7_10,(detEntry_symm 10 8).trans det_8_10,(detEntry_symm 10 9).trans det_9_10,det_10_10,det_10_11,det_10_12,det_10_13,det_10_14,det_10_15,det_10_16,det_10_17,det_10_18,det_10_19,det_10_20];decide
theorem rowExact11 : rowAbs 11=2227285305016 := by rw [rowAbs,(detEntry_symm 11 0).trans det_0_11,(detEntry_symm 11 1).trans det_1_11,(detEntry_symm 11 2).trans det_2_11,(detEntry_symm 11 3).trans det_3_11,(detEntry_symm 11 4).trans det_4_11,(detEntry_symm 11 5).trans det_5_11,(detEntry_symm 11 6).trans det_6_11,(detEntry_symm 11 7).trans det_7_11,(detEntry_symm 11 8).trans det_8_11,(detEntry_symm 11 9).trans det_9_11,(detEntry_symm 11 10).trans det_10_11,det_11_11,det_11_12,det_11_13,det_11_14,det_11_15,det_11_16,det_11_17,det_11_18,det_11_19,det_11_20];decide
theorem rowExact12 : rowAbs 12=1441588498624 := by rw [rowAbs,(detEntry_symm 12 0).trans det_0_12,(detEntry_symm 12 1).trans det_1_12,(detEntry_symm 12 2).trans det_2_12,(detEntry_symm 12 3).trans det_3_12,(detEntry_symm 12 4).trans det_4_12,(detEntry_symm 12 5).trans det_5_12,(detEntry_symm 12 6).trans det_6_12,(detEntry_symm 12 7).trans det_7_12,(detEntry_symm 12 8).trans det_8_12,(detEntry_symm 12 9).trans det_9_12,(detEntry_symm 12 10).trans det_10_12,(detEntry_symm 12 11).trans det_11_12,det_12_12,det_12_13,det_12_14,det_12_15,det_12_16,det_12_17,det_12_18,det_12_19,det_12_20];decide
theorem rowExact13 : rowAbs 13=2455719746091 := by rw [rowAbs,(detEntry_symm 13 0).trans det_0_13,(detEntry_symm 13 1).trans det_1_13,(detEntry_symm 13 2).trans det_2_13,(detEntry_symm 13 3).trans det_3_13,(detEntry_symm 13 4).trans det_4_13,(detEntry_symm 13 5).trans det_5_13,(detEntry_symm 13 6).trans det_6_13,(detEntry_symm 13 7).trans det_7_13,(detEntry_symm 13 8).trans det_8_13,(detEntry_symm 13 9).trans det_9_13,(detEntry_symm 13 10).trans det_10_13,(detEntry_symm 13 11).trans det_11_13,(detEntry_symm 13 12).trans det_12_13,det_13_13,det_13_14,det_13_15,det_13_16,det_13_17,det_13_18,det_13_19,det_13_20];decide
theorem rowExact14 : rowAbs 14=2189432397810 := by rw [rowAbs,(detEntry_symm 14 0).trans det_0_14,(detEntry_symm 14 1).trans det_1_14,(detEntry_symm 14 2).trans det_2_14,(detEntry_symm 14 3).trans det_3_14,(detEntry_symm 14 4).trans det_4_14,(detEntry_symm 14 5).trans det_5_14,(detEntry_symm 14 6).trans det_6_14,(detEntry_symm 14 7).trans det_7_14,(detEntry_symm 14 8).trans det_8_14,(detEntry_symm 14 9).trans det_9_14,(detEntry_symm 14 10).trans det_10_14,(detEntry_symm 14 11).trans det_11_14,(detEntry_symm 14 12).trans det_12_14,(detEntry_symm 14 13).trans det_13_14,det_14_14,det_14_15,det_14_16,det_14_17,det_14_18,det_14_19,det_14_20];decide
theorem rowExact15 : rowAbs 15=2534549957816 := by rw [rowAbs,(detEntry_symm 15 0).trans det_0_15,(detEntry_symm 15 1).trans det_1_15,(detEntry_symm 15 2).trans det_2_15,(detEntry_symm 15 3).trans det_3_15,(detEntry_symm 15 4).trans det_4_15,(detEntry_symm 15 5).trans det_5_15,(detEntry_symm 15 6).trans det_6_15,(detEntry_symm 15 7).trans det_7_15,(detEntry_symm 15 8).trans det_8_15,(detEntry_symm 15 9).trans det_9_15,(detEntry_symm 15 10).trans det_10_15,(detEntry_symm 15 11).trans det_11_15,(detEntry_symm 15 12).trans det_12_15,(detEntry_symm 15 13).trans det_13_15,(detEntry_symm 15 14).trans det_14_15,det_15_15,det_15_16,det_15_17,det_15_18,det_15_19,det_15_20];decide
theorem rowExact16 : rowAbs 16=1926450953594 := by rw [rowAbs,(detEntry_symm 16 0).trans det_0_16,(detEntry_symm 16 1).trans det_1_16,(detEntry_symm 16 2).trans det_2_16,(detEntry_symm 16 3).trans det_3_16,(detEntry_symm 16 4).trans det_4_16,(detEntry_symm 16 5).trans det_5_16,(detEntry_symm 16 6).trans det_6_16,(detEntry_symm 16 7).trans det_7_16,(detEntry_symm 16 8).trans det_8_16,(detEntry_symm 16 9).trans det_9_16,(detEntry_symm 16 10).trans det_10_16,(detEntry_symm 16 11).trans det_11_16,(detEntry_symm 16 12).trans det_12_16,(detEntry_symm 16 13).trans det_13_16,(detEntry_symm 16 14).trans det_14_16,(detEntry_symm 16 15).trans det_15_16,det_16_16,det_16_17,det_16_18,det_16_19,det_16_20];decide
theorem rowExact17 : rowAbs 17=2639841977366 := by rw [rowAbs,(detEntry_symm 17 0).trans det_0_17,(detEntry_symm 17 1).trans det_1_17,(detEntry_symm 17 2).trans det_2_17,(detEntry_symm 17 3).trans det_3_17,(detEntry_symm 17 4).trans det_4_17,(detEntry_symm 17 5).trans det_5_17,(detEntry_symm 17 6).trans det_6_17,(detEntry_symm 17 7).trans det_7_17,(detEntry_symm 17 8).trans det_8_17,(detEntry_symm 17 9).trans det_9_17,(detEntry_symm 17 10).trans det_10_17,(detEntry_symm 17 11).trans det_11_17,(detEntry_symm 17 12).trans det_12_17,(detEntry_symm 17 13).trans det_13_17,(detEntry_symm 17 14).trans det_14_17,(detEntry_symm 17 15).trans det_15_17,(detEntry_symm 17 16).trans det_16_17,det_17_17,det_17_18,det_17_19,det_17_20];decide
theorem rowExact18 : rowAbs 18=2118825480918 := by rw [rowAbs,(detEntry_symm 18 0).trans det_0_18,(detEntry_symm 18 1).trans det_1_18,(detEntry_symm 18 2).trans det_2_18,(detEntry_symm 18 3).trans det_3_18,(detEntry_symm 18 4).trans det_4_18,(detEntry_symm 18 5).trans det_5_18,(detEntry_symm 18 6).trans det_6_18,(detEntry_symm 18 7).trans det_7_18,(detEntry_symm 18 8).trans det_8_18,(detEntry_symm 18 9).trans det_9_18,(detEntry_symm 18 10).trans det_10_18,(detEntry_symm 18 11).trans det_11_18,(detEntry_symm 18 12).trans det_12_18,(detEntry_symm 18 13).trans det_13_18,(detEntry_symm 18 14).trans det_14_18,(detEntry_symm 18 15).trans det_15_18,(detEntry_symm 18 16).trans det_16_18,(detEntry_symm 18 17).trans det_17_18,det_18_18,det_18_19,det_18_20];decide
theorem rowExact19 : rowAbs 19=2150437266615 := by rw [rowAbs,(detEntry_symm 19 0).trans det_0_19,(detEntry_symm 19 1).trans det_1_19,(detEntry_symm 19 2).trans det_2_19,(detEntry_symm 19 3).trans det_3_19,(detEntry_symm 19 4).trans det_4_19,(detEntry_symm 19 5).trans det_5_19,(detEntry_symm 19 6).trans det_6_19,(detEntry_symm 19 7).trans det_7_19,(detEntry_symm 19 8).trans det_8_19,(detEntry_symm 19 9).trans det_9_19,(detEntry_symm 19 10).trans det_10_19,(detEntry_symm 19 11).trans det_11_19,(detEntry_symm 19 12).trans det_12_19,(detEntry_symm 19 13).trans det_13_19,(detEntry_symm 19 14).trans det_14_19,(detEntry_symm 19 15).trans det_15_19,(detEntry_symm 19 16).trans det_16_19,(detEntry_symm 19 17).trans det_17_19,(detEntry_symm 19 18).trans det_18_19,det_19_19,det_19_20];decide
theorem rowExact20 : rowAbs 20=2078100154907 := by rw [rowAbs,(detEntry_symm 20 0).trans det_0_20,(detEntry_symm 20 1).trans det_1_20,(detEntry_symm 20 2).trans det_2_20,(detEntry_symm 20 3).trans det_3_20,(detEntry_symm 20 4).trans det_4_20,(detEntry_symm 20 5).trans det_5_20,(detEntry_symm 20 6).trans det_6_20,(detEntry_symm 20 7).trans det_7_20,(detEntry_symm 20 8).trans det_8_20,(detEntry_symm 20 9).trans det_9_20,(detEntry_symm 20 10).trans det_10_20,(detEntry_symm 20 11).trans det_11_20,(detEntry_symm 20 12).trans det_12_20,(detEntry_symm 20 13).trans det_13_20,(detEntry_symm 20 14).trans det_14_20,(detEntry_symm 20 15).trans det_15_20,(detEntry_symm 20 16).trans det_16_20,(detEntry_symm 20 17).trans det_17_20,(detEntry_symm 20 18).trans det_18_20,(detEntry_symm 20 19).trans det_19_20,det_20_20];decide
theorem certified_rows {i : Nat} (hi : i<21) : rowAbs i ≤ 2639841977366 := by
  interval_cases i <;> simp [rowExact0,rowExact1,rowExact2,rowExact3,rowExact4,rowExact5,rowExact6,rowExact7,rowExact8,rowExact9,rowExact10,rowExact11,rowExact12,rowExact13,rowExact14,rowExact15,rowExact16,rowExact17,rowExact18,rowExact19,rowExact20]
theorem numerical_margin : (3:ℚ)/500 < (7258390620966233564936-2639841977366-874686949633440)/(1099511627776:ℚ)^2 := by norm_num
end SphericalDesigns.ExactC313Left
