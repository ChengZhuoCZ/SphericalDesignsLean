import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows321 : Fast.Chunk cfg 321 1 :=
  Fast.Band.valid (r:=2) (k:=34) (s:=1) (by decide +kernel)
theorem rows322 : Fast.Chunk cfg 322 1 :=
  Fast.Band.valid (r:=2) (k:=35) (s:=1) (by decide +kernel)
theorem rows323 : Fast.Chunk cfg 323 1 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
