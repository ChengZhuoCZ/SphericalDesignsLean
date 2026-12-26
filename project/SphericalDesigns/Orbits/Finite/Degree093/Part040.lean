import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows350 : Fast.Chunk cfg 350 3 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows353 : Fast.Chunk cfg 353 3 :=
  Fast.Band.valid (r:=9) (k:=6) (s:=2) (by decide +kernel)
theorem rows356 : Fast.Chunk cfg 356 3 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
