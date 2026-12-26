import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows327 : Fast.Chunk cfg 327 1 :=
  Fast.Band.valid (r:=4) (k:=112) (s:=2) (by decide +kernel)
theorem rows328 : Fast.Chunk cfg 328 1 :=
  Fast.Band.valid (r:=4) (k:=114) (s:=2) (by decide +kernel)
theorem rows329 : Fast.Chunk cfg 329 1 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
