import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows188 : Fast.Chunk cfg 188 4 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=2) (by decide +kernel)
theorem rows192 : Fast.Chunk cfg 192 4 :=
  Fast.Band.valid (r:=3) (k:=56) (s:=2) (by decide +kernel)
theorem rows196 : Fast.Chunk cfg 196 4 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
