import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows873 : Fast.Chunk cfg 873 1 :=
  Fast.Band.valid (r:=7) (k:=41) (s:=1) (by decide +kernel)
theorem rows874 : Fast.Chunk cfg 874 1 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=1) (by decide +kernel)
theorem rows875 : Fast.Chunk cfg 875 1 :=
  Fast.Band.valid (r:=7) (k:=43) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
