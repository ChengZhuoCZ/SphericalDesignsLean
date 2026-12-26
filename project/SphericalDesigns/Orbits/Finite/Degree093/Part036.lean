import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows316 : Fast.Chunk cfg 316 3 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=2) (by decide +kernel)
theorem rows319 : Fast.Chunk cfg 319 3 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows322 : Fast.Chunk cfg 322 3 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
