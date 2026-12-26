import SphericalDesigns.Orbits.Finite.Degree074.Inputs

namespace SphericalDesigns.Orbits.Degree074
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows258 : Fast.Chunk cfg 258 7 :=
  Fast.Band.valid (r:=4) (k:=7) (s:=1) (by decide +kernel)
theorem rows265 : Fast.Chunk cfg 265 7 :=
  Fast.Band.valid (r:=4) (k:=14) (s:=1) (by decide +kernel)
theorem rows272 : Fast.Chunk cfg 272 7 :=
  Fast.Band.valid (r:=4) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree074
