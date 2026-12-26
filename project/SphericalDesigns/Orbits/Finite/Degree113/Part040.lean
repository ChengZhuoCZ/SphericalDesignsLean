import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows359 : Fast.Chunk cfg 359 3 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)
theorem rows362 : Fast.Chunk cfg 362 3 :=
  Fast.Band.valid (r:=7) (k:=54) (s:=2) (by decide +kernel)
theorem rows365 : Fast.Chunk cfg 365 3 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113
