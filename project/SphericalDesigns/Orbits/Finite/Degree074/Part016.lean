import SphericalDesigns.Orbits.Finite.Degree074.Inputs

namespace SphericalDesigns.Orbits.Degree074
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows315 : Fast.Chunk cfg 315 7 :=
  Fast.Band.valid (r:=5) (k:=21) (s:=1) (by decide +kernel)
theorem rows322 : Fast.Chunk cfg 322 7 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=1) (by decide +kernel)
theorem rows329 : Fast.Chunk cfg 329 7 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree074
