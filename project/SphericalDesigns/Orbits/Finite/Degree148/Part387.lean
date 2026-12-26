import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1161 : Fast.Chunk cfg 1161 1 :=
  Fast.Band.valid (r:=13) (k:=5) (s:=1) (by decide +kernel)
theorem rows1162 : Fast.Chunk cfg 1162 1 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=1) (by decide +kernel)
theorem rows1163 : Fast.Chunk cfg 1163 1 :=
  Fast.Band.valid (r:=13) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
