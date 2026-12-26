import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows873 : Fast.Chunk cfg 873 1 :=
  Fast.Band.valid (r:=8) (k:=26) (s:=1) (by decide +kernel)
theorem rows874 : Fast.Chunk cfg 874 1 :=
  Fast.Band.valid (r:=8) (k:=27) (s:=1) (by decide +kernel)
theorem rows875 : Fast.Chunk cfg 875 1 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
