import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows18 : Fast.Chunk cfg 18 6 :=
  Fast.Band.valid (r:=0) (k:=19) (s:=1) (by decide +kernel)
theorem rows24 : Fast.Chunk cfg 24 6 :=
  Fast.Band.valid (r:=0) (k:=25) (s:=1) (by decide +kernel)
theorem rows30 : Fast.Chunk cfg 30 6 :=
  Fast.Band.valid (r:=0) (k:=31) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
