import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows999 : Fast.Chunk cfg 999 1 :=
  Fast.Band.valid (r:=12) (k:=28) (s:=1) (by decide +kernel)
theorem rows1000 : Fast.Chunk cfg 1000 1 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=1) (by decide +kernel)
theorem rows1001 : Fast.Chunk cfg 1001 1 :=
  Fast.Band.valid (r:=13) (k:=1) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
