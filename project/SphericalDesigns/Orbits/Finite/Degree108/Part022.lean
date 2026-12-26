import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows132 : Fast.Chunk cfg 132 2 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=1) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 2 :=
  Fast.Band.valid (r:=1) (k:=26) (s:=1) (by decide +kernel)
theorem rows136 : Fast.Chunk cfg 136 2 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
