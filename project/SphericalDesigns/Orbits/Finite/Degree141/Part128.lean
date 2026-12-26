import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows384 : Fast.Chunk cfg 384 1 :=
  Fast.Band.valid (r:=5) (k:=100) (s:=2) (by decide +kernel)
theorem rows385 : Fast.Chunk cfg 385 1 :=
  Fast.Band.valid (r:=5) (k:=102) (s:=2) (by decide +kernel)
theorem rows386 : Fast.Chunk cfg 386 1 :=
  Fast.Band.valid (r:=5) (k:=104) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
