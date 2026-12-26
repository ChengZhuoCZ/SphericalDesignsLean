import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows873 : Fast.Chunk cfg 873 1 :=
  Fast.Band.valid (r:=15) (k:=38) (s:=2) (by decide +kernel)
theorem rows874 : Fast.Chunk cfg 874 1 :=
  Fast.Band.valid (r:=15) (k:=40) (s:=2) (by decide +kernel)
theorem rows875 : Fast.Chunk cfg 875 1 :=
  Fast.Band.valid (r:=15) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
