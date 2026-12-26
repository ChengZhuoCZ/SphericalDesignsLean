import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows203 : Fast.Chunk cfg 203 3 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=1) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 7 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)
theorem rows213 : Fast.Chunk cfg 213 7 :=
  Fast.Band.valid (r:=3) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
