import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows831 : Fast.Chunk cfg 831 1 :=
  Fast.Band.valid (r:=7) (k:=41) (s:=1) (by decide +kernel)
theorem rows832 : Fast.Chunk cfg 832 1 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=1) (by decide +kernel)
theorem rows833 : Fast.Chunk cfg 833 1 :=
  Fast.Band.valid (r:=7) (k:=43) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
