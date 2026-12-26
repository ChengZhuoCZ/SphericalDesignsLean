import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows310 : Fast.Chunk cfg 310 6 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=1) (by decide +kernel)
theorem rows316 : Fast.Chunk cfg 316 6 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)
theorem rows322 : Fast.Chunk cfg 322 6 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
