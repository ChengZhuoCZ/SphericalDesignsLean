import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows639 : Fast.Chunk cfg 639 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=1) (by decide +kernel)
theorem rows641 : Fast.Chunk cfg 641 2 :=
  Fast.Band.valid (r:=10) (k:=2) (s:=1) (by decide +kernel)
theorem rows643 : Fast.Chunk cfg 643 2 :=
  Fast.Band.valid (r:=10) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
