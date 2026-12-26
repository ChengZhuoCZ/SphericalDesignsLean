import SphericalDesigns.Dual.Six
import SphericalDesigns.Triangle.Checks.G11
import SphericalDesigns.Triangle.Checks.G13
import SphericalDesigns.Triangle.Checks.G17
import SphericalDesigns.Triangle.Checks.G20
import SphericalDesigns.Triangle.Checks.G24
import SphericalDesigns.Triangle.Checks.G26

/-! Reserved energy for the six physical primary aliases, using the
same integer triangular factors as the corresponding singleton orders. -/
namespace SphericalDesigns.Construction.Dual
open Triangle
set_option maxHeartbeats 3000000
set_option maxRecDepth 131072

theorem verified : Six := by
  intro d
  fin_cases d
  · exact qualify G11.region rfl rfl rfl R11_0_13.check
  · exact qualify G13.region rfl rfl rfl R13_0_15.check
  · exact qualify G17.region rfl rfl rfl R17_1_24.check
  · exact qualify G20.region rfl rfl rfl R20_1_34.check
  · exact qualify G24.region rfl rfl rfl R24_1_42.check
  · exact qualify G26.region rfl rfl rfl R26_1_50.check

end SphericalDesigns.Construction.Dual
