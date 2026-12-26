import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 8 4) 0 16=877866946:=by decide +kernel
private theorem chunk1 : slice (capTerm 8 4) 16 16=6384005746:=by decide +kernel
private theorem chunk2 : slice (capTerm 8 4) 32 16=91589760149:=by decide +kernel
private theorem chunk3 : slice (capTerm 8 4) 48 16=1322234345141:=by decide +kernel
private theorem chunk4 : slice (capTerm 8 4) 64 16=130807384030239:=by decide +kernel
private theorem chunk5 : slice (capTerm 8 4) 80 16=39218033199327747:=by decide +kernel
private theorem chunk6 : slice (capTerm 8 4) 96 16=189193079542422215:=by decide +kernel
private theorem chunk7 : slice (capTerm 8 4) 112 16=140476922478343014:=by decide +kernel
private theorem chunk8 : slice (capTerm 8 4) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 8 4) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 8 4) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 8 4) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 8 4) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 8 4) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 8 4) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 8 4) 240 10=0:=by decide +kernel
theorem P08C04:Stripe (ineqCap 8) 4 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
