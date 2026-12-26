import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows196 : Fast.Chunk cfg 196 3 :=
  Fast.Band.valid (r:=2) (k:=15) (s:=1) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 3 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=1) (by decide +kernel)
theorem rows202 : Fast.Chunk cfg 202 3 :=
  Fast.Band.valid (r:=2) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094
