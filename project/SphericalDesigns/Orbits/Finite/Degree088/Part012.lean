import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows177 : Fast.Chunk cfg 177 5 :=
  Fast.Band.valid (r:=2) (k:=10) (s:=1) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 5 :=
  Fast.Band.valid (r:=2) (k:=15) (s:=1) (by decide +kernel)
theorem rows187 : Fast.Chunk cfg 187 5 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
