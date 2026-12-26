import SphericalDesigns.Box954.PhysicalGiven
import SphericalDesigns.Box954.OriginalBox
import SphericalDesigns.Box954.JoinedSphere
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset Set Transition.Geom Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1300000
theorem latitude_fixed_of_guards(G:AtSite.readyGuards)(a b:Fin 504→ℝ)(V:(q:chartCell)→(j:Fin 504)→LocalDirections j)
 (batch:∀q,(∑j:Fin 504,(V q j).energy)≤(85/1000:ℝ)^2)
 (az:∀j i,Continuous (fun q=>(V q j).an i))(ax:∀j i,Continuous (fun q=>(V q j).ae i))
 (bz:∀j i,Continuous (fun q=>(V q j).bn i))(bx:∀j i,Continuous (fun q=>(V q j).be i)):
 let P:chartCell → (j:Fin 504)→AtSite j:=fun q j=>canonSite q a b j (V q j)
 ∃D:FixedData,∃q:chartCell,∃u:Node→ℝ,trueOperator 4 u=AtSite.exteriorNL (P q) ∧
 (∀c j, AtSite.coordOut (P q) D u c j=q.val c j) ∧
 ∀s,AtSite.physicalOut (P q) D u false (loc s 0)=AtSite.polarValue (P q) s:=by
 dsimp only
 let P:chartCell → (j:Fin 504)→AtSite j:=fun q j=>canonSite q a b j (V q j)
 have energy(q): (∑j:Fin 504,(P q j).E)≤(85/1000:ℝ)^2:=by simpa only[P,canonical_energy] using batch q
 have H:AtSite.FamilyCharts P:=canon_charts id continuous_id a b V az ax bz bx
 obtain ⟨D,u,hc,sol,cont,boxes,poles⟩:=AtSite.map_from_guards G P H energy
 let F(q:chartCell):Params:=AtSite.coordOut (P q) D (u q)
 obtain ⟨q,eq⟩:=chart_fixed_of_map F cont boxes
 exact ⟨D,q,u q,sol q,eq,poles q⟩
#print axioms latitude_fixed_of_guards
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
