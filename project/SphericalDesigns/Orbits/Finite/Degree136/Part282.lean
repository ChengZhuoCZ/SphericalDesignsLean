import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows846 : Fast.Chunk cfg 846 1 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=1) (by decide +kernel)
theorem rows847 : Fast.Chunk cfg 847 1 :=
  Fast.Band.valid (r:=7) (k:=57) (s:=1) (by decide +kernel)
theorem rows848 : Fast.Chunk cfg 848 1 :=
  Fast.Band.valid (r:=7) (k:=58) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
