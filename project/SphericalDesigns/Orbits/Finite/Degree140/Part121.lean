import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows363 : Fast.Chunk cfg 363 1 :=
  Fast.Band.valid (r:=2) (k:=92) (s:=1) (by decide +kernel)
theorem rows364 : Fast.Chunk cfg 364 1 :=
  Fast.Band.valid (r:=2) (k:=93) (s:=1) (by decide +kernel)
theorem rows365 : Fast.Chunk cfg 365 1 :=
  Fast.Band.valid (r:=2) (k:=94) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
