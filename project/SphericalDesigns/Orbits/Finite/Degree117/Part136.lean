import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows408 : Fast.Chunk cfg 408 1 :=
  Fast.Band.valid (r:=7) (k:=76) (s:=2) (by decide +kernel)
theorem rows409 : Fast.Chunk cfg 409 1 :=
  Fast.Band.valid (r:=7) (k:=78) (s:=2) (by decide +kernel)
theorem rows410 : Fast.Chunk cfg 410 1 :=
  Fast.Band.valid (r:=7) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
