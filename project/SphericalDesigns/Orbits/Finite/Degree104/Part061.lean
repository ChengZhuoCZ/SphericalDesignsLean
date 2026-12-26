import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows364 : Fast.Chunk cfg 364 2 :=
  Fast.Band.valid (r:=3) (k:=74) (s:=1) (by decide +kernel)
theorem rows366 : Fast.Chunk cfg 366 2 :=
  Fast.Band.valid (r:=3) (k:=76) (s:=1) (by decide +kernel)
theorem rows368 : Fast.Chunk cfg 368 2 :=
  Fast.Band.valid (r:=3) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
