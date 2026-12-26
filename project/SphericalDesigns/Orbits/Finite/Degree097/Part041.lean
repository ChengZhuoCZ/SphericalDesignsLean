import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows362 : Fast.Chunk cfg 362 3 :=
  Fast.Band.valid (r:=8) (k:=54) (s:=2) (by decide +kernel)
theorem rows365 : Fast.Chunk cfg 365 3 :=
  Fast.Band.valid (r:=8) (k:=60) (s:=2) (by decide +kernel)
theorem rows368 : Fast.Chunk cfg 368 3 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
