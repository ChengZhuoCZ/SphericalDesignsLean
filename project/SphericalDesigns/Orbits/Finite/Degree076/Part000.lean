import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 6 :=
  Fast.Band.valid (r:=0) (k:=1) (s:=1) (by decide +kernel)
theorem rows6 : Fast.Chunk cfg 6 6 :=
  Fast.Band.valid (r:=0) (k:=7) (s:=1) (by decide +kernel)
theorem rows12 : Fast.Chunk cfg 12 6 :=
  Fast.Band.valid (r:=0) (k:=13) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
