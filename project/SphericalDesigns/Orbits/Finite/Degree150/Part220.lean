import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows660 : Fast.Chunk cfg 660 1 :=
  Fast.Band.valid (r:=5) (k:=6) (s:=1) (by decide +kernel)
theorem rows661 : Fast.Chunk cfg 661 1 :=
  Fast.Band.valid (r:=5) (k:=7) (s:=1) (by decide +kernel)
theorem rows662 : Fast.Chunk cfg 662 1 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
