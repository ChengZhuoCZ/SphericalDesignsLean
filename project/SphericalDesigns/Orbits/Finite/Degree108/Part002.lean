import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows12 : Fast.Chunk cfg 12 2 :=
  Fast.Band.valid (r:=0) (k:=13) (s:=1) (by decide +kernel)
theorem rows14 : Fast.Chunk cfg 14 2 :=
  Fast.Band.valid (r:=0) (k:=15) (s:=1) (by decide +kernel)
theorem rows16 : Fast.Chunk cfg 16 2 :=
  Fast.Band.valid (r:=0) (k:=17) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
