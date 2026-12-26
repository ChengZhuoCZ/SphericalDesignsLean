import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows18 : Fast.Chunk cfg 18 2 :=
  Fast.Band.valid (r:=0) (k:=38) (s:=2) (by decide +kernel)
theorem rows20 : Fast.Chunk cfg 20 2 :=
  Fast.Band.valid (r:=0) (k:=42) (s:=2) (by decide +kernel)
theorem rows22 : Fast.Chunk cfg 22 2 :=
  Fast.Band.valid (r:=0) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
