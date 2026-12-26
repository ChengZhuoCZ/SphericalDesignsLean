import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows399 : Fast.Chunk cfg 399 1 :=
  Fast.Band.valid (r:=2) (k:=108) (s:=1) (by decide +kernel)
theorem rows400 : Fast.Chunk cfg 400 1 :=
  Fast.Band.valid (r:=2) (k:=109) (s:=1) (by decide +kernel)
theorem rows401 : Fast.Chunk cfg 401 1 :=
  Fast.Band.valid (r:=2) (k:=110) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
