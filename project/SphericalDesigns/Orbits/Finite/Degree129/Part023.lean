import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows203 : Fast.Chunk cfg 203 3 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=2) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 3 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=2) (by decide +kernel)
theorem rows209 : Fast.Chunk cfg 209 3 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
