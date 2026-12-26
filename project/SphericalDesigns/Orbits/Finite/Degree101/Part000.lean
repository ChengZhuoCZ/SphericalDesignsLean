import SphericalDesigns.Orbits.Finite.Degree101.Inputs

namespace SphericalDesigns.Orbits.Degree101
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 8 :=
  Fast.Band.valid (r:=0) (k:=2) (s:=2) (by decide +kernel)
theorem rows8 : Fast.Chunk cfg 8 8 :=
  Fast.Band.valid (r:=0) (k:=18) (s:=2) (by decide +kernel)
theorem rows16 : Fast.Chunk cfg 16 8 :=
  Fast.Band.valid (r:=0) (k:=34) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree101
