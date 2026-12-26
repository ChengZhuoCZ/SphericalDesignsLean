import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows344 : Fast.Chunk cfg 344 3 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=2) (by decide +kernel)
theorem rows347 : Fast.Chunk cfg 347 3 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=2) (by decide +kernel)
theorem rows350 : Fast.Chunk cfg 350 3 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
