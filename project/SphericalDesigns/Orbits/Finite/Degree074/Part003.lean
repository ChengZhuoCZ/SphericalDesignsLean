import SphericalDesigns.Orbits.Finite.Degree074.Inputs

namespace SphericalDesigns.Orbits.Degree074
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows63 : Fast.Chunk cfg 63 7 :=
  Fast.Band.valid (r:=0) (k:=64) (s:=1) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 4 :=
  Fast.Band.valid (r:=0) (k:=71) (s:=1) (by decide +kernel)
theorem rows74 : Fast.Chunk cfg 74 7 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree074
