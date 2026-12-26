import SphericalDesigns.JointGrid954.Unique.G00
import SphericalDesigns.JointGrid954.Unique.G01
import SphericalDesigns.JointGrid954.Unique.G02
import SphericalDesigns.JointGrid954.Unique.G03
import SphericalDesigns.JointGrid954.Unique.G04
import SphericalDesigns.JointGrid954.Unique.G05
import SphericalDesigns.JointGrid954.Unique.G06
import SphericalDesigns.JointGrid954.Unique.G07
import SphericalDesigns.JointGrid954.Unique.G08
import SphericalDesigns.JointGrid954.Unique.G09
import SphericalDesigns.JointGrid954.Unique.G10
import SphericalDesigns.JointGrid954.Unique.G11
import SphericalDesigns.JointGrid954.Unique.G12
import SphericalDesigns.JointGrid954.Unique.G13
import SphericalDesigns.JointGrid954.Unique.G14
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxRecDepth 65536
theorem complete:BoxCert.Stripe (fun a=>∀k:Fin 15,certified seeds[a]! nums[a]! k=true) 0 240:=(BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join group0 (BoxCert.Stripe.join group1 group2)) (BoxCert.Stripe.join (BoxCert.Stripe.join group3 group4) (BoxCert.Stripe.join group5 group6))) (BoxCert.Stripe.join (BoxCert.Stripe.join (BoxCert.Stripe.join group7 group8) (BoxCert.Stripe.join group9 group10)) (BoxCert.Stripe.join (BoxCert.Stripe.join group11 group12) (BoxCert.Stripe.join group13 group14))))
theorem every_site(j:Fin 504)(k:Fin 15):certified seeds[lookup[j.val]!]! nums[lookup[j.val]!]! k=true:=by simpa only[Nat.zero_add] using complete ⟨_,indx j⟩ k
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
