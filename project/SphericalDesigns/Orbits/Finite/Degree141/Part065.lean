import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows195 : Fast.Chunk cfg 195 1 :=
  Fast.Band.valid (r:=2) (k:=112) (s:=2) (by decide +kernel)
theorem rows196 : Fast.Chunk cfg 196 1 :=
  Fast.Band.valid (r:=2) (k:=114) (s:=2) (by decide +kernel)
theorem rows197 : Fast.Chunk cfg 197 1 :=
  Fast.Band.valid (r:=2) (k:=116) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
