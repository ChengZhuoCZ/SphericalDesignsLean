import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P029
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨259,wideNat% "AAADAAAAAAAAAAAAAAAAAAAAAAIBAAAA",#[
  Patch.decode (wideNat% "f///////////9V2iUGVCNHO6+/LZByKZf///////////7fX49if6JsmdPuRIjh2pf//////////////////9fxKcCRkz2DIMf//////////////////QwL6Qlg/DLCtXf/////////////////15/uGjb32M/pFAf////////////////9ePFL/XUGXmAcjGf////////////////jR9OeLegCQflWyBf///////////////6Geno2RcIP/Xzt56f///////////////KdVagNfVSMR4bMtif//////////////3cc1G10WlhTkeUfYff//////////////FrypUVMvOlJtESJ+Wf/////////////5YHxhl3B8Tqv1ebTXGf/////////////hqn6Oj7b6JSwNA9+taf////////////9+b5gR3DelksYz+T52Kf////////////7OD5td/FifvlSZ4WdQuf////////////6DVoIqrkeYnQebNSM2Mf/////////////kB/B8r/h4hpmZkBLAxf///////////9WgYiMIb2s1WZzqYhWqNf///////////7gF+S0U9eHIKnn8xgAAAf//////////////////9hHcmh948roaMf//////////////////RHahnzfuPNeqFf/////////////////1/3FsJhgsq9KOIf////////////////9flYAgZWIANv+S8f////////////////jkWry3yEdV5wblnf///////////////6J/Ls3op/XJQRcFPf///////////////LEaAT/2mA6Z2icLqf//////////////3iYRouh+IiluuDRbpf//////////////Ge+tXhFeH//yLN7pkf/////////////5d6FvGNtuexPNrAogaf/////////////iOKygCekymM1p4JKNIf////////////+BF3E0O+aLO5iNnBSozf////////////7XzQkJ7QHn02yFa9vgSf////////////6aXXuCpS97oHKU5HmZpgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "gAAAAAAAAAAABLwsSZAdxCrYUQzKJHlGgAAAAAAAAAAADLy/l7Ojyv6UUlQGasITgAAAAAAAAAAAAAAAAAAAHgTopLCn8eG8gAAAAAAAAAAAAAAAAAACv1SbJHDhUslWgAAAAAAAAAAAAAAAAAAvt4IPjaCPrdokgAAAAAAAAAAAAAAAAAO2SUMmiJFGJMIGgAAAAAAAAAAAAAAAADWfuGP582k2xwLLgAAAAAAAAAAAAAAAA2xu4IjXmEqJvvtSgAAAAAAAAAAAAAAAJ47qhQpU1k7Y1FH2gAAAAAAAAAAAAAAB9vMZLyxJ0VKJeAPIgAAAAAAAAAAAAAARFCcOvOPNhZIihYi5gAAAAAAAAAAAAACaH4RRQyCu9G3kLeD3gAAAAAAAAAAAAAOGoT8MjQU7ZlBh7aRdgAAAAAAAAAAAABKZzt6En81fYhla4vWvgAAAAAAAAAAAADhchAohlQhXrsVeJb+4gAAAAAAAAAAAAFNANL1+gjT/ObvSERLMgAAAAAAAAAAAAASVRRiUmzv5b33Ckc59gAAAAAAAAAAABLbrFTNhKIRieRqFW+kogAAAAAAAAAAADLVqJTEKWYxgVcAroAAAgAAAAAAAAAAAAAAAAAAAHdFYqXSKpAHtgAAAAAAAAAAAAAAAAAACuwXCYxg7AN9vgAAAAAAAAAAAAAAAAAAvYSTQos1hDiFogAAAAAAAAAAAAAAAAAOwIxjAgHGsF3++gAAAAAAAAAAAAAAAADU3txAdBaz63PlZgAAAAAAAAAAAAAAAA2ZPElP7+9lmASEVgAAAAAAAAAAAAAAAJzp7YvZQErY31Q8ugAAAAAAAAAAAAAAB8wMt90tU7hjfU63VgAAAAAAAAAAAAAAQ6iSo9VCqcTyP5lrvgAAAAAAAAAAAAACYrKgzuzV2cdMyP50/gAAAAAAAAAAAAAN7qhn2tBcZBw+KEPpFgAAAAAAAAAAAABJakOs04rGz0PkQTU1ngAAAAAAAAAAAADdAJEATzv3SCTyBrLdsgAAAAAAAAAAAAFAlJWcPp5ckvXzcU1oPgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f////////////aL+Rn5Ji9ozPzsFkS3Of///////////+1N+svXVP6ZCMsziAAAAgAAAAAAAAAAAAAAAAAAAG9YaU1Bff5y7gAAAAAAAAAAAAAAAAAACynhnO6d4Ogf8gAAAAAAAAAAAAAAAAAAnEEYzP5C0rL9SgAAAAAAAAAAAAAAAAAK+bGdxNEgwliK5gAAAAAAAAAAAAAAAAClApuyqHJShSriAgAAAAAAAAAAAAAAAAbw4z39CrL27+eBrgAAAAAAAAAAAAAAAHuYoaKCzxWYlqQWCgAAAAAAAAAAAAAAAlZCj9I3YrRfan0RjgAAAAAAAAAAAAAAO9aNBLjg5OqXV8y2ggAAAAAAAAAAAAAAL+ABiOg7mbdj6yIeDgAAAAAAAAAAAAAQAI6Pq8D/82O9Z73NUf/////////////vtruZUeP4oDJxob440gAAAAAAAAAAAAGq5nosHNVORrf24i50ugAAAAAAAAAAAAC5S1qN7hJHKs6zvau3bf/////////////6IWosjVKEYk52QRlfUf////////////a3JmNteplgTK1adx09Mf///////////+1AYjEecMQzLPidKAAAAgAAAAAAAAAAAAAAAAAAAHT87qHELbjbDgAAAAAAAAAAAAAAAAAAC47dFgFu73CVvgAAAAAAAAAAAAAAAAAAo2LcJ6SpFtF04gAAAAAAAAAAAAAAAAALalcm6rsQMT/NmgAAAAAAAAAAAAAAAACrdfG26CXpKuEzagAAAAAAAAAAAAAAAAdJ3g/qtNGqDUJgRgAAAAAAAAAAAAAAAH9/wM9JIle9iOIWjgAAAAAAAAAAAAAAAoSSR0D1zpGyVmuNhgAAAAAAAAAAAAAAPUQ60oe7XJuxPn5UcgAAAAAAAAAAAAAAPg3bcdu4gk0zDMK3lgAAAAAAAAAAAAAQRR1uvlqbqnmJQHxrYf/////////////xvTMV3+fLCCMqXPZLPgAAAAAAAAAAAAGvl9KVPOKOYsqLMQLEpgAAAAAAAAAAAAC+JD+K8iRZvvpVt4/9XgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_21 : List Patch.Pair := [
  (-12052061546584158474968143408705716,entryNat% (Set05.value 1 false 16)),
  (-24336946634008960000000000000000000,entryNat% (Set05.value 1 false 15)),
  (539511998789068928707,entryNat% (Set05.value 1 false 14)),
  (13645349973085174637935,entryNat% (Set05.value 1 false 13)),
  (192892345364058570251576,entryNat% (Set05.value 1 false 12)),
  (3450090633484728064275302,entryNat% (Set05.value 1 false 11)),
  (51820822719436273560866010,entryNat% (Set05.value 1 false 10)),
  (563923828138503651671971857,entryNat% (Set05.value 1 false 9)),
  (9864760086128121712131736995,entryNat% (Set05.value 1 false 8)),
  (49871296495233529790030603105,entryNat% (Set05.value 1 false 7)),
  (1213508501484071598979098318108,entryNat% (Set05.value 1 false 6)),
  (1229108668361776702706578140645,entryNat% (Set05.value 1 false 5)),
  (82498601454489249579157889686232,entryNat% (Set05.value 1 false 4)),
  (-72311552789818110626324793158961,entryNat% (Set05.value 1 false 3)),
  (2188436790995763671465126755610921,entryNat% (Set05.value 1 false 2)),
  (964132426018798996695992448057175,entryNat% (Set05.value 1 false 1)),
  (0,entryNat% (Set05.value 1 false 0))]
noncomputable def input0_4 : List Patch.Pair := [
  (24479211161494006657128818515110184,entryNat% (Set01.value 0 false 16)),
  (65987088136137000000000000000000000,entryNat% (Set01.value 0 false 15)),
  (550040571407461777901,entryNat% (Set01.value 0 false 14)),
  (12894689110594368364399,entryNat% (Set01.value 0 false 13)),
  (223743211669206653084008,entryNat% (Set01.value 0 false 12)),
  (4458561379438203061632958,entryNat% (Set01.value 0 false 11)),
  (64336175511389185026881881,entryNat% (Set01.value 0 false 10)),
  (1052138868109974846178402581,entryNat% (Set01.value 0 false 9)),
  (12140615757177125067593944878,entryNat% (Set01.value 0 false 8)),
  (154436863746575773762965450197,entryNat% (Set01.value 0 false 7)),
  (1340114411738764277161828702959,entryNat% (Set01.value 0 false 6)),
  (12096115467689230083559442586943,entryNat% (Set01.value 0 false 5)),
  (70644936640048876911761294424645,entryNat% (Set01.value 0 false 4)),
  (372258757680740567220035496267111,entryNat% (Set01.value 0 false 3)),
  (1120614349526904096826726516832108,entryNat% (Set01.value 0 false 2)),
  (1625535785843811219022586072750607,entryNat% (Set01.value 0 false 1)),
  (0,entryNat% (Set01.value 0 false 0))]
noncomputable def input0_3 : List Patch.Pair := [
  (-55003951044578503056102617729635699,entryNat% (Set00.value 3 false 16)),
  (-93431055000464544000000000000000000,entryNat% (Set00.value 3 false 15)),
  (-11723543531751075838324,entryNat% (Set00.value 3 false 14)),
  (-221404134222534451795323,entryNat% (Set00.value 3 false 13)),
  (-3022972071901511715347576,entryNat% (Set00.value 3 false 12)),
  (-48482765208596637561133892,entryNat% (Set00.value 3 false 11)),
  (-549954124371091958485894809,entryNat% (Set00.value 3 false 10)),
  (-7234459079227498264541150897,entryNat% (Set00.value 3 false 9)),
  (-65525591336272241238564289814,entryNat% (Set00.value 3 false 8)),
  (-670493943515184798584085342487,entryNat% (Set00.value 3 false 7)),
  (-4556882258764535180464262497692,entryNat% (Set00.value 3 false 6)),
  (-33124688622908107373635421698022,entryNat% (Set00.value 3 false 5)),
  (-150995521528031966128984087551160,entryNat% (Set00.value 3 false 4)),
  (-643502184243202306429143819670989,entryNat% (Set00.value 3 false 3)),
  (-1501907770401116287517358314555374,entryNat% (Set00.value 3 false 2)),
  (-1813424048599210119535166987803031,entryNat% (Set00.value 3 false 1)),
  (0,entryNat% (Set00.value 3 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_21,input0_4,input0_3]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_21 : List Patch.Pair := [
  (-12270994449911635795909210830459442,entryNat% (Set05.value 1 true 16)),
  (-24268006161568640000000000000000000,entryNat% (Set05.value 1 true 15)),
  (513489825068333636795,entryNat% (Set05.value 1 true 14)),
  (13179651237426235049980,entryNat% (Set05.value 1 true 13)),
  (184472499193792722419538,entryNat% (Set05.value 1 true 12)),
  (3317100973130794503905977,entryNat% (Set05.value 1 true 11)),
  (49871269272094052920768640,entryNat% (Set05.value 1 true 10)),
  (537031344078041033760956523,entryNat% (Set05.value 1 true 9)),
  (9562794057852231332936615298,entryNat% (Set05.value 1 true 8)),
  (46288126038368293250731557987,entryNat% (Set05.value 1 true 7)),
  (1185215465320950400443972005280,entryNat% (Set05.value 1 true 6)),
  (948262533955501434412976342915,entryNat% (Set05.value 1 true 5)),
  (81140668554324612325578160173908,entryNat% (Set05.value 1 true 4)),
  (-82580844658819570951752093037004,entryNat% (Set05.value 1 true 3)),
  (2164641694758496930949004194979118,entryNat% (Set05.value 1 true 2)),
  (939553978524453433230838893047259,entryNat% (Set05.value 1 true 1)),
  (-29761767246946581852558338926636,entryNat% (Set05.value 1 true 0))]
noncomputable def input1_4 : List Patch.Pair := [
  (24585789245408054444523129277806918,entryNat% (Set01.value 0 true 16)),
  (66135834836352365128060750325793299,entryNat% (Set01.value 0 true 15)),
  (553756035860673978812,entryNat% (Set01.value 0 true 14)),
  (12974157590405626120534,entryNat% (Set01.value 0 true 13)),
  (225336350725432499100196,entryNat% (Set01.value 0 true 12)),
  (4487599609748550934905350,entryNat% (Set01.value 0 true 11)),
  (64827326115317894577849035,entryNat% (Set01.value 0 true 10)),
  (1059542620226720684012665682,entryNat% (Set01.value 0 true 9)),
  (12242690337336143795981668854,entryNat% (Set01.value 0 true 8)),
  (155655362833831934558165533640,entryNat% (Set01.value 0 true 7)),
  (1353115680643419180114511235257,entryNat% (Set01.value 0 true 6)),
  (12210891024459330871375078220023,entryNat% (Set01.value 0 true 5)),
  (71513705896044070503397370733661,entryNat% (Set01.value 0 true 4)),
  (377269304650267869515971425400239,entryNat% (Set01.value 0 true 3)),
  (1143144793024947736437934537424824,entryNat% (Set01.value 0 true 2)),
  (1688526921808912252307741795750604,entryNat% (Set01.value 0 true 1)),
  (92956018810903217962105093344893,entryNat% (Set01.value 0 true 0))]
noncomputable def input1_3 : List Patch.Pair := [
  (-55216141507201250495219256551595367,entryNat% (Set00.value 3 true 16)),
  (-93664725193321697991802375256531543,entryNat% (Set00.value 3 true 15)),
  (-11823021994454924381684,entryNat% (Set00.value 3 true 14)),
  (-223118084675332440577193,entryNat% (Set00.value 3 true 13)),
  (-3050669382460273462439616,entryNat% (Set00.value 3 true 12)),
  (-48890277438661982888539962,entryNat% (Set00.value 3 true 11)),
  (-555514513400313923230143359,entryNat% (Set00.value 3 true 10)),
  (-7302329227038360214132826502,entryNat% (Set00.value 3 true 9)),
  (-66281348522292157161858610334,entryNat% (Set00.value 3 true 8)),
  (-677833492188823706032319367649,entryNat% (Set00.value 3 true 7)),
  (-4620250538495439814495630221418,entryNat% (Set00.value 3 true 6)),
  (-33583117375504408903936784910906,entryNat% (Set00.value 3 true 5)),
  (-153811685657099807915541938050214,entryNat% (Set00.value 3 true 4)),
  (-656967964780613726942362948625014,entryNat% (Set00.value 3 true 3)),
  (-1551295208120350618531358904298450,entryNat% (Set00.value 3 true 2)),
  (-1930186038091471504003679613563508,entryNat% (Set00.value 3 true 1)),
  (-141819611156122638661643119841231,entryNat% (Set00.value 3 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_21,input1_4,input1_3]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P029
