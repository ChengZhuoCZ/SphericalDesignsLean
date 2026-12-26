import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows179 : Fast.Chunk cfg 179 2 :=
  Fast.Band.valid (r:=2) (k:=104) (s:=2) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 2 :=
  Fast.Band.valid (r:=2) (k:=108) (s:=2) (by decide +kernel)
theorem rows183 : Fast.Chunk cfg 183 2 :=
  Fast.Band.valid (r:=2) (k:=112) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131
