import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows702 : Fast.Chunk cfg 702 1 :=
  Fast.Band.valid (r:=6) (k:=67) (s:=1) (by decide +kernel)
theorem rows703 : Fast.Chunk cfg 703 1 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=1) (by decide +kernel)
theorem rows704 : Fast.Chunk cfg 704 1 :=
  Fast.Band.valid (r:=6) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
