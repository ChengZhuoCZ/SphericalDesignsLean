import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows873 : Fast.Chunk cfg 873 1 :=
  Fast.Band.valid (r:=9) (k:=37) (s:=1) (by decide +kernel)
theorem rows874 : Fast.Chunk cfg 874 1 :=
  Fast.Band.valid (r:=9) (k:=38) (s:=1) (by decide +kernel)
theorem rows875 : Fast.Chunk cfg 875 1 :=
  Fast.Band.valid (r:=9) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124
