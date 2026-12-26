import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows360 : Fast.Chunk cfg 360 2 :=
  Fast.Band.valid (r:=7) (k:=64) (s:=2) (by decide +kernel)
theorem rows362 : Fast.Chunk cfg 362 2 :=
  Fast.Band.valid (r:=7) (k:=68) (s:=2) (by decide +kernel)
theorem rows364 : Fast.Chunk cfg 364 2 :=
  Fast.Band.valid (r:=7) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
