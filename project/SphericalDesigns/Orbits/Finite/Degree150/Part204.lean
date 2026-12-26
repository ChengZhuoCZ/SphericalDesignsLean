import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows612 : Fast.Chunk cfg 612 1 :=
  Fast.Band.valid (r:=4) (k:=69) (s:=1) (by decide +kernel)
theorem rows613 : Fast.Chunk cfg 613 1 :=
  Fast.Band.valid (r:=4) (k:=70) (s:=1) (by decide +kernel)
theorem rows614 : Fast.Chunk cfg 614 1 :=
  Fast.Band.valid (r:=4) (k:=71) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
