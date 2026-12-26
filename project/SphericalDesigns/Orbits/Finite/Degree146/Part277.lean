import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows831 : Fast.Chunk cfg 831 1 :=
  Fast.Band.valid (r:=6) (k:=70) (s:=1) (by decide +kernel)
theorem rows832 : Fast.Chunk cfg 832 1 :=
  Fast.Band.valid (r:=6) (k:=71) (s:=1) (by decide +kernel)
theorem rows833 : Fast.Chunk cfg 833 1 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
