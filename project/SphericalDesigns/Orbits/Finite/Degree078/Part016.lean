import SphericalDesigns.Orbits.Finite.Degree078.Inputs

namespace SphericalDesigns.Orbits.Degree078
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows322 : Fast.Chunk cfg 322 1 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=1) (by decide +kernel)
theorem rows323 : Fast.Chunk cfg 323 7 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)
theorem rows330 : Fast.Chunk cfg 330 7 :=
  Fast.Band.valid (r:=6) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree078
