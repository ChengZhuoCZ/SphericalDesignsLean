import SphericalDesigns.Box954.PhysicalGiven
import SphericalDesigns.Box954.ZonalAtFixed
import SphericalDesigns.Box954.OriginalBox
import SphericalDesigns.UniformProduct
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Set Metric Kernel.Characteristic.Direct954 SourceSolve SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 900000
variable {E:Type*}[NormedAddCommGroup E][NormedSpace ℝ E][FiniteDimensional ℝ E]
def productDomain(E:Type*)[NormedAddCommGroup E]:Set (Params×E):=chartCell ×ˢ closedBall (0:E) (85/1000)
abbrev pairChart (z:productDomain E):chartCell:=⟨z.val.1,z.property.1⟩
abbrev directionFamily (E:Type*)[NormedAddCommGroup E]:=
 (z:productDomain E)→(j:Fin 504)→LocalDirections j
def physicalNodes (V:directionFamily E)(z:productDomain E)(i:Fin (954^2)):Sphere2:=
 actualPoint (pairChart z) (V z) (numberedVertex i)
def trueMovement (V:directionFamily E)(z:productDomain E):OscRows 953:=
 restrictOsc 953 (∑i,scaledRows 953 (physicalNodes V z i))
/-- Once the oscillatory physical moving-frame inequalities are obtained, the
two fixed points must be selected together. No condition that a design, a zero,
or a zonal quadrature exists is supplied here. The radius/continuity is for the
same residual and original cloud occurring in the conclusion. -/
theorem full_from_motion_given(guards:AtSite.readyGuards) (V:directionFamily E)
 (budget:∀z,(∑j:Fin 504,(V z j).energy)≤(85/1000:ℝ)^2)
 (az:∀j i,Continuous (fun z=>(V z j).an i))(ax:∀j i,Continuous (fun z=>(V z j).ae i))
 (bz:∀j i,Continuous (fun z=>(V z j).bn i))(bx:∀j i,Continuous (fun z=>(V z j).be i))
 (J:chartCell→E→ₗ[ℝ]OscRows 953)(R:chartCell→OscRows 953→ₗ[ℝ]E)
 (right:∀q v,J q (R q v)=v)
 (small:∀z,‖R (pairChart z) (trueMovement V z-J (pairChart z) z.val.2)‖≤(85/1000:ℝ))
 (cont:Continuous (fun z=> -R (pairChart z) (trueMovement V z-J (pairChart z) z.val.2))):
 HasSquareDesign 953:=by
 let P:(z:productDomain E)→(j:Fin 504)→AtSite j:=fun z j=>canonSite (pairChart z) phaseA phaseB j (V z j)
 have en(z):(∑j:Fin 504,(P z j).E)≤(85/1000:ℝ)^2:=by simpa only[P,canonical_energy] using budget z
 have qp:Continuous (pairChart (E:=E)):=((continuous_fst.comp continuous_subtype_val).subtype_mk _)
 have family:AtSite.FamilyCharts P:=canon_charts _ qp _ _ V az ax bz bx
 obtain ⟨D,u,_,sol,cl,inside,_⟩:=AtSite.map_from_guards guards P family en
 let lat(z:productDomain E):Params:=AtSite.coordOut (P z) D (u z)
 let mot(z:productDomain E):E:= -R (pairChart z) (trueMovement V z-J (pairChart z) z.val.2)
 have lc:Continuous lat:=continuous_pi (fun c=>continuous_pi (fun j=>cl c j))
 have valid(z:productDomain E):(lat z,mot z)∈productDomain E:=
  ⟨inside_chart_of_original _ (inside z),by simpa only[mot,mem_closedBall,dist_zero_right,norm_neg] using small z⟩
 let F:C(productDomain E,productDomain E):=⟨fun z=>⟨(lat z,mot z),valid z⟩,(lc.prodMk cont).subtype_mk _⟩
 obtain ⟨z,h⟩:=brouwer_fixed_point (productDomain E) (chart_convex.prod (convex_closedBall ..))
  (chart_compact.prod (isCompact_closedBall ..)) (chart_nonempty.prod (nonempty_closedBall.mpr (by norm_num))) F
 have zfix:(lat z,mot z)=z.val:=congrArg Subtype.val h
 have lfix:∀c j,AtSite.coordOut (P z) D (u z) c j=(pairChart z).val c j:=
  fun c j=>congrFun (congrFun (congrArg Prod.fst zfix) c) j
 have zero:trueMovement V z=0:=zero_at_fixed_point (J (pairChart z)) (R (pairChart z))
  (fun _=>trueMovement V z) (right (pairChart z)) (congrArg Prod.snd zfix).symm
 refine ⟨physicalNodes V z,actual_cloud_injective _ _ (budget z),?_⟩
 exact exact_of_lat_and_motion (by decide) _ (actual_zonal_at_fixed _ _ D _ (budget z) ⟨sol z,lfix⟩)
   ((restrictOsc_zero _).mp zero)
#print axioms full_from_motion_given
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
