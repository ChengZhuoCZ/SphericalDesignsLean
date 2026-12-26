import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows447 : Fast.Chunk cfg 447 1 :=
  Fast.Band.valid (r:=6) (k:=104) (s:=2) (by decide +kernel)
theorem rows448 : Fast.Chunk cfg 448 1 :=
  Fast.Band.valid (r:=6) (k:=106) (s:=2) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 1 :=
  Fast.Band.valid (r:=6) (k:=108) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
