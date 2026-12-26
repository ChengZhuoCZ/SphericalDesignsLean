import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows454 : Fast.Chunk cfg 454 3 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 3 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=2) (by decide +kernel)
theorem rows460 : Fast.Chunk cfg 460 3 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
