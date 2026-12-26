import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows600 : Fast.Chunk cfg 600 2 :=
  Fast.Band.valid (r:=13) (k:=32) (s:=2) (by decide +kernel)
theorem rows602 : Fast.Chunk cfg 602 2 :=
  Fast.Band.valid (r:=13) (k:=36) (s:=2) (by decide +kernel)
theorem rows604 : Fast.Chunk cfg 604 2 :=
  Fast.Band.valid (r:=13) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
