import SphericalDesigns.Orbits.Finite.Degree074.Inputs

namespace SphericalDesigns.Orbits.Degree074
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 7 :=
  Fast.Band.valid (r:=2) (k:=21) (s:=1) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 7 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=1) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 7 :=
  Fast.Band.valid (r:=2) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree074
