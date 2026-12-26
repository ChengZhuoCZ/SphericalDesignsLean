import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows66 : Fast.Chunk cfg 66 2 :=
  Fast.Band.valid (r:=0) (k:=67) (s:=1) (by decide +kernel)
theorem rows68 : Fast.Chunk cfg 68 2 :=
  Fast.Band.valid (r:=0) (k:=69) (s:=1) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 2 :=
  Fast.Band.valid (r:=0) (k:=71) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
