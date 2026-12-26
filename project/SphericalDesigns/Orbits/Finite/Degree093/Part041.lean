import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows359 : Fast.Chunk cfg 359 3 :=
  Fast.Band.valid (r:=9) (k:=18) (s:=2) (by decide +kernel)
theorem rows362 : Fast.Chunk cfg 362 3 :=
  Fast.Band.valid (r:=9) (k:=24) (s:=2) (by decide +kernel)
theorem rows365 : Fast.Chunk cfg 365 3 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
