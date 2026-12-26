import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows897 : Fast.Chunk cfg 897 1 :=
  Fast.Band.valid (r:=7) (k:=37) (s:=1) (by decide +kernel)
theorem rows898 : Fast.Chunk cfg 898 1 :=
  Fast.Band.valid (r:=7) (k:=38) (s:=1) (by decide +kernel)
theorem rows899 : Fast.Chunk cfg 899 1 :=
  Fast.Band.valid (r:=7) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
