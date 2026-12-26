import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows617 : Fast.Chunk cfg 617 2 :=
  Fast.Band.valid (r:=8) (k:=26) (s:=1) (by decide +kernel)
theorem rows619 : Fast.Chunk cfg 619 1 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=1) (by decide +kernel)
theorem rows620 : Fast.Chunk cfg 620 2 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
