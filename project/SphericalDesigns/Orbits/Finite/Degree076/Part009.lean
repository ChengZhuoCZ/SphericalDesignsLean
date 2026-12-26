import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows157 : Fast.Chunk cfg 157 6 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=1) (by decide +kernel)
theorem rows163 : Fast.Chunk cfg 163 6 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=1) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 6 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
