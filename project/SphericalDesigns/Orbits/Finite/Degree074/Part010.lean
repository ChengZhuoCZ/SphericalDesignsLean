import SphericalDesigns.Orbits.Finite.Degree074.Inputs

namespace SphericalDesigns.Orbits.Degree074
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows200 : Fast.Chunk cfg 200 7 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)
theorem rows207 : Fast.Chunk cfg 207 7 :=
  Fast.Band.valid (r:=3) (k:=7) (s:=1) (by decide +kernel)
theorem rows214 : Fast.Chunk cfg 214 7 :=
  Fast.Band.valid (r:=3) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree074
