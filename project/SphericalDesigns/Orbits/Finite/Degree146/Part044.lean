import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows132 : Fast.Chunk cfg 132 1 :=
  Fast.Band.valid (r:=0) (k:=133) (s:=1) (by decide +kernel)
theorem rows133 : Fast.Chunk cfg 133 1 :=
  Fast.Band.valid (r:=0) (k:=134) (s:=1) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 1 :=
  Fast.Band.valid (r:=0) (k:=135) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
