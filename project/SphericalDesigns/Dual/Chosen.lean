import SphericalDesigns.Dual.Inputs.D0
import SphericalDesigns.Dual.Inputs.D1
import SphericalDesigns.Dual.Inputs.D2
import SphericalDesigns.Dual.Inputs.D3
import SphericalDesigns.Dual.Inputs.D4
import SphericalDesigns.Dual.Inputs.D5
import SphericalDesigns.Dual.Estimate
namespace SphericalDesigns.Construction.Dual
open Triangle
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 0

def witness (d : Fin 6) : Columns :=
  ![K11_0_13.table,K13_0_15.table,K17_1_24.table,K20_1_34.table,K24_1_42.table,K26_1_50.table] d

theorem chosen (d : Fin 6) : Solution (witness d) d := by
  fin_cases d
  · exact ⟨D0.radius,D0.costs,D0.verified,by decide +kernel,by decide +kernel⟩
  · exact ⟨D1.radius,D1.costs,D1.verified,by decide +kernel,by decide +kernel⟩
  · exact ⟨D2.radius,D2.costs,D2.verified,by decide +kernel,by decide +kernel⟩
  · exact ⟨D3.radius,D3.costs,D3.verified,by decide +kernel,by decide +kernel⟩
  · exact ⟨D4.radius,D4.costs,D4.verified,by decide +kernel,by decide +kernel⟩
  · exact ⟨D5.radius,D5.costs,D5.verified,by decide +kernel,by decide +kernel⟩

end
end SphericalDesigns.Construction.Dual

