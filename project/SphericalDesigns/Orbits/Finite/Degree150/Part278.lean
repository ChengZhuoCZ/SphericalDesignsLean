import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows834 : Fast.Chunk cfg 834 1 :=
  Fast.Band.valid (r:=6) (k:=79) (s:=1) (by decide +kernel)
theorem rows835 : Fast.Chunk cfg 835 1 :=
  Fast.Band.valid (r:=6) (k:=80) (s:=1) (by decide +kernel)
theorem rows836 : Fast.Chunk cfg 836 1 :=
  Fast.Band.valid (r:=6) (k:=81) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
