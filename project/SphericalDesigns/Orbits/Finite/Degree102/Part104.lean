import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows617 : Fast.Chunk cfg 617 2 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=1) (by decide +kernel)
theorem rows619 : Fast.Chunk cfg 619 2 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=1) (by decide +kernel)
theorem rows621 : Fast.Chunk cfg 621 2 :=
  Fast.Band.valid (r:=8) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
