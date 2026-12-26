import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows702 : Fast.Chunk cfg 702 1 :=
  Fast.Band.valid (r:=6) (k:=7) (s:=1) (by decide +kernel)
theorem rows703 : Fast.Chunk cfg 703 1 :=
  Fast.Band.valid (r:=6) (k:=8) (s:=1) (by decide +kernel)
theorem rows704 : Fast.Chunk cfg 704 1 :=
  Fast.Band.valid (r:=6) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
