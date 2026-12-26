import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows193 : Fast.Chunk cfg 193 6 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=1) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 6 :=
  Fast.Band.valid (r:=2) (k:=54) (s:=1) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 1 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076
