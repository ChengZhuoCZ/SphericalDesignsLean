import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows407 : Fast.Chunk cfg 407 5 :=
  Fast.Band.valid (r:=13) (k:=10) (s:=2) (by decide +kernel)
theorem rows412 : Fast.Chunk cfg 412 5 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=2) (by decide +kernel)
theorem rows417 : Fast.Chunk cfg 417 2 :=
  Fast.Band.valid (r:=13) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085
