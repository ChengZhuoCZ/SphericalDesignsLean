import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows359 : Fast.Chunk cfg 359 6 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=1) (by decide +kernel)
theorem rows365 : Fast.Chunk cfg 365 5 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=1) (by decide +kernel)
theorem rows370 : Fast.Chunk cfg 370 6 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
