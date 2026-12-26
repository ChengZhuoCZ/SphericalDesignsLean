import SphericalDesigns.Transform.Checks.D00
import SphericalDesigns.Transform.Checks.D01
import SphericalDesigns.Transform.Checks.D02
import SphericalDesigns.Transform.Checks.D03
import SphericalDesigns.Transform.Checks.D04
import SphericalDesigns.Transform.Checks.D05
import SphericalDesigns.Transform.Checks.D06
import SphericalDesigns.Transform.Checks.D07
import SphericalDesigns.Transform.Checks.D08
import SphericalDesigns.Transform.Checks.D09
import SphericalDesigns.Transform.Checks.D10
import SphericalDesigns.Transform.Checks.D11
import SphericalDesigns.Transform.Checks.D12
import SphericalDesigns.Transform.Checks.D13
import SphericalDesigns.Transform.Checks.D14
import SphericalDesigns.Transform.Checks.D15
import SphericalDesigns.Transform.Checks.D16
import SphericalDesigns.Transform.Checks.D17
import SphericalDesigns.Transform.Checks.D18
import SphericalDesigns.Transform.Checks.D19


namespace SphericalDesigns.Construction.Transform
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

theorem transformed : Transformed flat Stencil.streams := by
  apply full D00.good D18.good
  · intro c; cases c
    · exact D16.good
    · exact D17.good
  · intro k; fin_cases k
    · exact D01.good
    · exact D02.good
    · exact D03.good
    · exact D04.good
    · exact D05.good
    · exact D06.good
    · exact D07.good
    · exact D08.good
    · exact D09.good
    · exact D10.good
    · exact D11.good
    · exact D12.good
    · exact D13.good
    · exact D14.good
    · exact D15.good
theorem polar_rows : PolarRows broad Deficit.streams := D19.good
end
end SphericalDesigns.Construction.Transform
