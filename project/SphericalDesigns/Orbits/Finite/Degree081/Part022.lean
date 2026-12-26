import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows316 : Fast.Chunk cfg 316 3 :=
  Fast.Band.valid (r:=9) (k:=40) (s:=2) (by decide +kernel)
theorem rows319 : Fast.Chunk cfg 319 5 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)
theorem rows324 : Fast.Chunk cfg 324 5 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
