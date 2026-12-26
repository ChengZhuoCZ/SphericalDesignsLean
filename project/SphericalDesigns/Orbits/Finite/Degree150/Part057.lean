import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows171 : Fast.Chunk cfg 171 1 :=
  Fast.Band.valid (r:=1) (k:=21) (s:=1) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 1 :=
  Fast.Band.valid (r:=1) (k:=22) (s:=1) (by decide +kernel)
theorem rows173 : Fast.Chunk cfg 173 1 :=
  Fast.Band.valid (r:=1) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
