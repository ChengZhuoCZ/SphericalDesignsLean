import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows352 : Fast.Chunk cfg 352 2 :=
  Fast.Band.valid (r:=3) (k:=68) (s:=1) (by decide +kernel)
theorem rows354 : Fast.Chunk cfg 354 2 :=
  Fast.Band.valid (r:=3) (k:=70) (s:=1) (by decide +kernel)
theorem rows356 : Fast.Chunk cfg 356 2 :=
  Fast.Band.valid (r:=3) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
