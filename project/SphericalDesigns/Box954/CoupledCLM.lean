import SphericalDesigns.Box954.CoupledPhysical
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Set Metric Kernel.Characteristic.Direct954 SourceSolve SphericalDesigns.Polar
noncomputable section
variable {E:Type*}[NormedAddCommGroup E][NormedSpace ℝ E][FiniteDimensional ℝ E]
theorem full_from_clm(guards:AtSite.readyGuards) (V:directionFamily E)
 (budget:∀z,(∑j:Fin 504,(V z j).energy)≤(85/1000:ℝ)^2)
 (az:∀j i,Continuous (fun z=>(V z j).an i))(ax:∀j i,Continuous (fun z=>(V z j).ae i))
 (bz:∀j i,Continuous (fun z=>(V z j).bn i))(bx:∀j i,Continuous (fun z=>(V z j).be i))
 (J:chartCell→E→L[ℝ]OscRows 953)(R:chartCell→OscRows 953→L[ℝ]E)
 (right:∀q v,J q (R q v)=v)
 (small:∀z,‖R (pairChart z) (trueMovement V z-J (pairChart z) z.val.2)‖≤(85/1000:ℝ))
 (cont:Continuous (fun z=> -R (pairChart z) (trueMovement V z-J (pairChart z) z.val.2))):
 HasSquareDesign 953 := full_from_motion_given guards V budget az ax bz bx
 (fun q => (J q).toLinearMap) (fun q => (R q).toLinearMap) right small cont
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
