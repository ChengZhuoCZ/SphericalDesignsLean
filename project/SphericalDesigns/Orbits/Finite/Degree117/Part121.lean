import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows363 : Fast.Chunk cfg 363 1 :=
  Fast.Band.valid (r:=6) (k:=80) (s:=2) (by decide +kernel)
theorem rows364 : Fast.Chunk cfg 364 1 :=
  Fast.Band.valid (r:=6) (k:=82) (s:=2) (by decide +kernel)
theorem rows365 : Fast.Chunk cfg 365 1 :=
  Fast.Band.valid (r:=6) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
