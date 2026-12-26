import SphericalDesigns.WindowFiber.Grid
import SphericalDesigns.WindowFiber.Leaves.D00
import SphericalDesigns.WindowFiber.Leaves.D01
import SphericalDesigns.WindowFiber.Leaves.D02
import SphericalDesigns.WindowFiber.Leaves.D03
import SphericalDesigns.WindowFiber.Leaves.D04
import SphericalDesigns.WindowFiber.Leaves.D05
import SphericalDesigns.WindowFiber.Leaves.D06
import SphericalDesigns.WindowFiber.Leaves.D07
import SphericalDesigns.WindowFiber.Leaves.P00
import SphericalDesigns.WindowFiber.Leaves.P01
import SphericalDesigns.WindowFiber.Leaves.P02
import SphericalDesigns.WindowFiber.Leaves.P03
import SphericalDesigns.WindowFiber.Leaves.P04
import SphericalDesigns.WindowFiber.Leaves.P05
import SphericalDesigns.WindowFiber.Leaves.P06
import SphericalDesigns.WindowFiber.Leaves.P07
import SphericalDesigns.WindowFiber.Leaves.P08
import SphericalDesigns.WindowFiber.Leaves.P09
import SphericalDesigns.WindowFiber.Leaves.P10
import SphericalDesigns.WindowFiber.Leaves.P11
import SphericalDesigns.WindowFiber.Leaves.P12
import SphericalDesigns.WindowFiber.Leaves.P13
import SphericalDesigns.WindowFiber.Leaves.P14
import SphericalDesigns.WindowFiber.Leaves.P15
import SphericalDesigns.WindowFiber.Leaves.P16
import SphericalDesigns.WindowFiber.Leaves.P17
import SphericalDesigns.WindowFiber.Leaves.P18
import SphericalDesigns.WindowFiber.Leaves.P19
import SphericalDesigns.WindowFiber.Leaves.P20
import SphericalDesigns.WindowFiber.Leaves.P21
import SphericalDesigns.WindowFiber.Leaves.P22
import SphericalDesigns.WindowFiber.Leaves.P23
import SphericalDesigns.WindowFiber.Leaves.P24
import SphericalDesigns.WindowFiber.Leaves.P25
import SphericalDesigns.WindowFiber.Leaves.P26
import SphericalDesigns.WindowFiber.Leaves.P27
import SphericalDesigns.WindowFiber.Leaves.P28
import SphericalDesigns.WindowFiber.Leaves.P29
import SphericalDesigns.WindowFiber.Leaves.P30
import SphericalDesigns.WindowFiber.Leaves.P31
import SphericalDesigns.WindowFiber.Leaves.P32
import SphericalDesigns.WindowFiber.Leaves.P33
import SphericalDesigns.WindowFiber.Leaves.P34
import SphericalDesigns.WindowFiber.Leaves.P35
import SphericalDesigns.WindowFiber.Leaves.P36
import SphericalDesigns.WindowFiber.Leaves.P37
import SphericalDesigns.WindowFiber.Leaves.P38
import SphericalDesigns.WindowFiber.Leaves.P39
import SphericalDesigns.WindowFiber.Leaves.P40
import SphericalDesigns.WindowFiber.Leaves.P41
import SphericalDesigns.WindowFiber.Leaves.P42
import SphericalDesigns.WindowFiber.Leaves.P43
import SphericalDesigns.WindowFiber.Leaves.P44
import SphericalDesigns.WindowFiber.Leaves.P45
import SphericalDesigns.WindowFiber.Leaves.P46
import SphericalDesigns.WindowFiber.Leaves.P47
import SphericalDesigns.WindowFiber.Leaves.P48
import SphericalDesigns.WindowFiber.Leaves.P49
import SphericalDesigns.WindowFiber.Leaves.P50
import SphericalDesigns.WindowFiber.Leaves.P51
import SphericalDesigns.WindowFiber.Leaves.P52
import SphericalDesigns.WindowFiber.Leaves.P53
import SphericalDesigns.WindowFiber.Leaves.P54
import SphericalDesigns.WindowFiber.Leaves.P55
import SphericalDesigns.WindowFiber.Leaves.P56
import SphericalDesigns.WindowFiber.Leaves.P57
import SphericalDesigns.WindowFiber.Leaves.P58
import SphericalDesigns.WindowFiber.Leaves.P59
import SphericalDesigns.WindowFiber.Leaves.P60
import SphericalDesigns.WindowFiber.Leaves.P61
import SphericalDesigns.WindowFiber.Leaves.P62
import SphericalDesigns.WindowFiber.Leaves.P63
namespace SphericalDesigns.Wind
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 32768
theorem all_diag_checked (j : Fin 32) : passDiag (diagBox j)=true := by
 fin_cases j
 · exact leafD00
 · exact leafD01
 · exact leafD02
 · exact leafD03
 · exact leafD04
 · exact leafD05
 · exact leafD06
 · exact leafD07
 · exact leafD08
 · exact leafD09
 · exact leafD10
 · exact leafD11
 · exact leafD12
 · exact leafD13
 · exact leafD14
 · exact leafD15
 · exact leafD16
 · exact leafD17
 · exact leafD18
 · exact leafD19
 · exact leafD20
 · exact leafD21
 · exact leafD22
 · exact leafD23
 · exact leafD24
 · exact leafD25
 · exact leafD26
 · exact leafD27
 · exact leafD28
 · exact leafD29
 · exact leafD30
 · exact leafD31
theorem all_pair_checked (i : Fin 2) (j : Fin 32) : seedPair i j=true := by
 fin_cases i
 · fin_cases j
   · exact leafP00
   · exact leafP01
   · exact leafP02
   · exact leafP03
   · exact leafP04
   · exact leafP05
   · exact leafP06
   · exact leafP07
   · exact leafP08
   · exact leafP09
   · exact leafP10
   · exact leafP11
   · exact leafP12
   · exact leafP13
   · exact leafP14
   · exact leafP15
   · exact leafP16
   · exact leafP17
   · exact leafP18
   · exact leafP19
   · exact leafP20
   · exact leafP21
   · exact leafP22
   · exact leafP23
   · exact leafP24
   · exact leafP25
   · exact leafP26
   · exact leafP27
   · exact leafP28
   · exact leafP29
   · exact leafP30
   · exact leafP31
 · fin_cases j
   · exact leafP32
   · exact leafP33
   · exact leafP34
   · exact leafP35
   · exact leafP36
   · exact leafP37
   · exact leafP38
   · exact leafP39
   · exact leafP40
   · exact leafP41
   · exact leafP42
   · exact leafP43
   · exact leafP44
   · exact leafP45
   · exact leafP46
   · exact leafP47
   · exact leafP48
   · exact leafP49
   · exact leafP50
   · exact leafP51
   · exact leafP52
   · exact leafP53
   · exact leafP54
   · exact leafP55
   · exact leafP56
   · exact leafP57
   · exact leafP58
   · exact leafP59
   · exact leafP60
   · exact leafP61
   · exact leafP62
   · exact leafP63
theorem uniform_ideal_grid {L M:ℕ}[NeZero M] (l : 0<L) (lm : L<M) (al : 1057/1000≤(M:ℝ)/L) (ah : (M:ℝ)/L≤1060/1000) (R:Bool)(A:Frequencies L→ℂ) :
 (M:ℝ)*(21/10000+rem)*(∑i,spectralWeight (valRadius R) (valK i)*‖A i‖^2)≤
 ∑k:Channel,rate k*(∑j:ZMod M,‖charSample (valRadius R) A k j‖^2):=
 true_grid_of_certificate l lm al ah all_diag_checked all_pair_checked R A
theorem L954_ideal_grid (R:Bool)(A:Frequencies 954→ℂ) :
 (1009:ℝ)*(21/10000+rem)*(∑i,spectralWeight (valRadius R) (valK i)*‖A i‖^2)≤
 ∑k:Channel,rate k*(∑j:ZMod 1009,‖charSample (valRadius R) A k j‖^2):=
 uniform_ideal_grid (by decide) (by decide) (by norm_num) (by norm_num) R A
#print axioms uniform_ideal_grid
#print axioms L954_ideal_grid
end
end SphericalDesigns.Wind
