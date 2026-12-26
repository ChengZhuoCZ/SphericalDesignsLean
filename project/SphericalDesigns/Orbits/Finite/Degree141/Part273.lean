import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows819 : Fast.Chunk cfg 819 1 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=2) (by decide +kernel)
theorem rows820 : Fast.Chunk cfg 820 1 :=
  Fast.Band.valid (r:=14) (k:=18) (s:=2) (by decide +kernel)
theorem rows821 : Fast.Chunk cfg 821 1 :=
  Fast.Band.valid (r:=14) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
