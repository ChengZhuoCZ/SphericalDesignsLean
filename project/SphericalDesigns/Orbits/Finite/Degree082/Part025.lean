import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows364 : Fast.Chunk cfg 364 5 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=1) (by decide +kernel)
theorem rows369 : Fast.Chunk cfg 369 5 :=
  Fast.Band.valid (r:=5) (k:=35) (s:=1) (by decide +kernel)
theorem rows374 : Fast.Chunk cfg 374 3 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
