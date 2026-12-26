import SphericalDesigns.SourceSolve954.PolyFacts
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open ExactWordConvolution Polynomial Finset
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 16384
theorem polyAN:vec 125 (selK true true)*vec 125 (selV Av true)+vec 125 (selK true false)*vec 125 (selV Av false)=vec 250 (signed B104 PolyData.AN):=by
 apply verifyPair (n:=125) (B:=B104) (A:=2^50) (D:=2^37) (by decide) (by decide) (kb _ _) (kb _ _) (fun i hi=>Aboundx ⟨i,hi⟩) (fun i hi=>Aboundy ⟨i,hi⟩) (by norm_num) (by decide)
 rw[evK0,evAx,evK1,evAy,evalWord fitAN]
 change polyCode 125 PolyData.K0*polyCode 125 PolyData.Ax+polyCode 125 PolyData.K1*polyCode 125 PolyData.Ay=polyCode 250 PolyData.AN
 decide +kernel
#print axioms polyAN
theorem polyAS:vec 125 (selK false true)*vec 125 (selV Av true)+vec 125 (selK false false)*vec 125 (selV Av false)=vec 250 (signed B104 PolyData.AS):=by
 apply verifyPair (n:=125) (B:=B104) (A:=2^50) (D:=2^37) (by decide) (by decide) (kb _ _) (kb _ _) (fun i hi=>Aboundx ⟨i,hi⟩) (fun i hi=>Aboundy ⟨i,hi⟩) (by norm_num) (by decide)
 rw[evK2,evAx,evBottom,evAy,evalWord fitAS]
 change polyCode 125 PolyData.K2*polyCode 125 PolyData.Ax+polyCode 125 PolyData.K0*polyCode 125 PolyData.Ay=polyCode 250 PolyData.AS
 decide +kernel
#print axioms polyAS
theorem polyPN:vec 125 (selK true true)*vec 125 (selV Pv true)+vec 125 (selK true false)*vec 125 (selV Pv false)=vec 250 (signed B104 PolyData.PN):=by
 apply verifyPair (n:=125) (B:=B104) (A:=2^50) (D:=2^37) (by decide) (by decide) (kb _ _) (kb _ _) (fun i hi=>Pboundx ⟨i,hi⟩) (fun i hi=>Pboundy ⟨i,hi⟩) (by norm_num) (by decide)
 rw[evK0,evPx,evK1,evPy,evalWord fitPN]
 change polyCode 125 PolyData.K0*polyCode 125 PolyData.Px+polyCode 125 PolyData.K1*polyCode 125 PolyData.Py=polyCode 250 PolyData.PN
 decide +kernel
#print axioms polyPN
theorem polyPS:vec 125 (selK false true)*vec 125 (selV Pv true)+vec 125 (selK false false)*vec 125 (selV Pv false)=vec 250 (signed B104 PolyData.PS):=by
 apply verifyPair (n:=125) (B:=B104) (A:=2^50) (D:=2^37) (by decide) (by decide) (kb _ _) (kb _ _) (fun i hi=>Pboundx ⟨i,hi⟩) (fun i hi=>Pboundy ⟨i,hi⟩) (by norm_num) (by decide)
 rw[evK2,evPx,evBottom,evPy,evalWord fitPS]
 change polyCode 125 PolyData.K2*polyCode 125 PolyData.Px+polyCode 125 PolyData.K0*polyCode 125 PolyData.Py=polyCode 250 PolyData.PS
 decide +kernel
#print axioms polyPS
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
