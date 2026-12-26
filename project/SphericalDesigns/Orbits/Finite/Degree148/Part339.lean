import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1017 : Fast.Chunk cfg 1017 1 :=
  Fast.Band.valid (r:=9) (k:=37) (s:=1) (by decide +kernel)
theorem rows1018 : Fast.Chunk cfg 1018 1 :=
  Fast.Band.valid (r:=9) (k:=38) (s:=1) (by decide +kernel)
theorem rows1019 : Fast.Chunk cfg 1019 1 :=
  Fast.Band.valid (r:=9) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
