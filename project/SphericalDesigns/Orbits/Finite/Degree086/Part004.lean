import SphericalDesigns.Orbits.Finite.Degree086.Inputs

namespace SphericalDesigns.Orbits.Degree086
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows48 : Fast.Chunk cfg 48 4 :=
  Fast.Band.valid (r:=0) (k:=49) (s:=1) (by decide +kernel)
theorem rows52 : Fast.Chunk cfg 52 4 :=
  Fast.Band.valid (r:=0) (k:=53) (s:=1) (by decide +kernel)
theorem rows56 : Fast.Chunk cfg 56 4 :=
  Fast.Band.valid (r:=0) (k:=57) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree086
