import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows180 : Fast.Chunk cfg 180 1 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=1) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 1 :=
  Fast.Band.valid (r:=1) (k:=31) (s:=1) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 1 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
