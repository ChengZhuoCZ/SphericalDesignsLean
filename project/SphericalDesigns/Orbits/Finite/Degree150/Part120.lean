import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows360 : Fast.Chunk cfg 360 1 :=
  Fast.Band.valid (r:=2) (k:=69) (s:=1) (by decide +kernel)
theorem rows361 : Fast.Chunk cfg 361 1 :=
  Fast.Band.valid (r:=2) (k:=70) (s:=1) (by decide +kernel)
theorem rows362 : Fast.Chunk cfg 362 1 :=
  Fast.Band.valid (r:=2) (k:=71) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
