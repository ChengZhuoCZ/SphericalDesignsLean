import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows819 : Fast.Chunk cfg 819 1 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=1) (by decide +kernel)
theorem rows820 : Fast.Chunk cfg 820 1 :=
  Fast.Band.valid (r:=10) (k:=11) (s:=1) (by decide +kernel)
theorem rows821 : Fast.Chunk cfg 821 1 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
