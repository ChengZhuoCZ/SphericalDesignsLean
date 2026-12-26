import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows259 : Fast.Chunk cfg 259 6 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows265 : Fast.Chunk cfg 265 6 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=1) (by decide +kernel)
theorem rows271 : Fast.Chunk cfg 271 6 :=
  Fast.Band.valid (r:=4) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
