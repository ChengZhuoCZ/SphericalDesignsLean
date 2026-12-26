import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows412 : Fast.Chunk cfg 412 3 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)
theorem rows415 : Fast.Chunk cfg 415 3 :=
  Fast.Band.valid (r:=11) (k:=18) (s:=2) (by decide +kernel)
theorem rows418 : Fast.Chunk cfg 418 3 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
