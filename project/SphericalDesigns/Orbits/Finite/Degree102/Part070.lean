import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows417 : Fast.Chunk cfg 417 2 :=
  Fast.Band.valid (r:=4) (k:=54) (s:=1) (by decide +kernel)
theorem rows419 : Fast.Chunk cfg 419 2 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=1) (by decide +kernel)
theorem rows421 : Fast.Chunk cfg 421 2 :=
  Fast.Band.valid (r:=4) (k:=58) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
