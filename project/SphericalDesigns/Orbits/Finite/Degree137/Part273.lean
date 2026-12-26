import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows819 : Fast.Chunk cfg 819 1 :=
  Fast.Band.valid (r:=21) (k:=2) (s:=2) (by decide +kernel)
theorem rows820 : Fast.Chunk cfg 820 1 :=
  Fast.Band.valid (r:=21) (k:=4) (s:=2) (by decide +kernel)
theorem rows821 : Fast.Chunk cfg 821 1 :=
  Fast.Band.valid (r:=21) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
