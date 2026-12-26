import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows299 : Fast.Chunk cfg 299 2 :=
  Fast.Band.valid (r:=2) (k:=68) (s:=1) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 2 :=
  Fast.Band.valid (r:=2) (k:=70) (s:=1) (by decide +kernel)
theorem rows303 : Fast.Chunk cfg 303 2 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
