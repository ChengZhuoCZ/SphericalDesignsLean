import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1110 : Fast.Chunk cfg 1110 1 :=
  Fast.Band.valid (r:=10) (k:=1) (s:=1) (by decide +kernel)
theorem rows1111 : Fast.Chunk cfg 1111 1 :=
  Fast.Band.valid (r:=10) (k:=2) (s:=1) (by decide +kernel)
theorem rows1112 : Fast.Chunk cfg 1112 1 :=
  Fast.Band.valid (r:=10) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
