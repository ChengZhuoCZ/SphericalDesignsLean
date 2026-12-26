import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows687 : Fast.Chunk cfg 687 1 :=
  Fast.Band.valid (r:=5) (k:=33) (s:=1) (by decide +kernel)
theorem rows688 : Fast.Chunk cfg 688 1 :=
  Fast.Band.valid (r:=5) (k:=34) (s:=1) (by decide +kernel)
theorem rows689 : Fast.Chunk cfg 689 1 :=
  Fast.Band.valid (r:=5) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
