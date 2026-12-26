import SphericalDesigns.Orbits.Finite.Degree074.Inputs

namespace SphericalDesigns.Orbits.Degree074
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows336 : Fast.Chunk cfg 336 7 :=
  Fast.Band.valid (r:=6) (k:=7) (s:=1) (by decide +kernel)
theorem rows343 : Fast.Chunk cfg 343 7 :=
  Fast.Band.valid (r:=6) (k:=14) (s:=1) (by decide +kernel)
theorem rows350 : Fast.Chunk cfg 350 6 :=
  Fast.Band.valid (r:=6) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree074
