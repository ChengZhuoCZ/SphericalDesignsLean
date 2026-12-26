import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows403 : Fast.Chunk cfg 403 3 :=
  Fast.Band.valid (r:=10) (k:=48) (s:=2) (by decide +kernel)
theorem rows406 : Fast.Chunk cfg 406 3 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows409 : Fast.Chunk cfg 409 3 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
