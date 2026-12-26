import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows153 : Fast.Chunk cfg 153 1 :=
  Fast.Band.valid (r:=2) (k:=44) (s:=2) (by decide +kernel)
theorem rows154 : Fast.Chunk cfg 154 1 :=
  Fast.Band.valid (r:=2) (k:=46) (s:=2) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 1 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
