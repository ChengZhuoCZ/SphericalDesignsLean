import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows88 : Fast.Chunk cfg 88 6 :=
  Fast.Band.valid (r:=1) (k:=12) (s:=1) (by decide +kernel)
theorem rows94 : Fast.Chunk cfg 94 6 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=1) (by decide +kernel)
theorem rows100 : Fast.Chunk cfg 100 6 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
