import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows735 : Fast.Chunk cfg 735 1 :=
  Fast.Band.valid (r:=5) (k:=91) (s:=1) (by decide +kernel)
theorem rows736 : Fast.Chunk cfg 736 1 :=
  Fast.Band.valid (r:=5) (k:=92) (s:=1) (by decide +kernel)
theorem rows737 : Fast.Chunk cfg 737 1 :=
  Fast.Band.valid (r:=5) (k:=93) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144
