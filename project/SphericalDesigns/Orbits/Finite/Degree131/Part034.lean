import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows203 : Fast.Chunk cfg 203 2 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=2) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 2 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)
theorem rows207 : Fast.Chunk cfg 207 2 :=
  Fast.Band.valid (r:=3) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
