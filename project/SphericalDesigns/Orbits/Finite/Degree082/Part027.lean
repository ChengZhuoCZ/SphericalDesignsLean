import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows392 : Fast.Chunk cfg 392 5 :=
  Fast.Band.valid (r:=6) (k:=15) (s:=1) (by decide +kernel)
theorem rows397 : Fast.Chunk cfg 397 5 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=1) (by decide +kernel)
theorem rows402 : Fast.Chunk cfg 402 5 :=
  Fast.Band.valid (r:=6) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
