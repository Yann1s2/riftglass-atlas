"""Art direction for the eighteen fictional bodies in the atlas.

Palette entries go from abyss through lowland, rock, and sunlit highland.
Class selects the tectonic recipe mixture and atmospheric response.
"""
# name, class, palette, illumination tint, ring inclination, description
WORLDS = [
    ("Vespera", "Ferric", "122e39 285558 b87549 f3d6ad", "ffc696", 0.33,
     "Copper highlands rise through dark mineral seas. A bright ring of silicate dust cuts across the equator."),
    ("Nacre", "Pelagic", "092537 145068 56a8a2 e8edce", "aae6ed", 0,
     "Shallow jade shelves trace the margins of an immense ocean. The pale seams are drowned volcanic arcs."),
    ("Cauter", "Volcanic", "191523 353041 745044 e8a15b", "ff8853", 0,
     "Basalt rafts drift over a restless mantle. Thermal imaging reveals the youngest fissures."),
    ("Iskra", "Glacial", "162644 486b8c 92c9d9 f4f1df", "c0deff", 0,
     "Folded ice plates raft across an indigo crust. Their collision margins catch the last light."),
    ("Serein", "Aeolian", "302832 775348 d1a579 f3dcb3", "ffcda3", -0.22,
     "An ochre dust belt circles a field of migrating dunes. Exposed rock survives on the highest mesas."),
    ("Orison", "Karst", "122e26 3d6247 93a979 e8dbb3", "d1e7a7", 0,
     "Rain has dissolved a labyrinth of limestone basins. Green mineral staining follows underground springs."),
    ("Thalassa", "Pelagic", "101e42 254c83 638fa0 dddbb5", "9fc9ec", 0.47,
     "A deep cobalt ocean encircles chalk-blue archipelagos. Thin orbital debris casts a moving shadow."),
    ("Morrow", "Ferric", "25202f 514052 ac7166 e7bd97", "e7b2a3", 0,
     "Violet iron oxides darken the plains. Alternating terraces record the retreat of ancient lakes."),
    ("Brumal", "Glacial", "132c37 30626c 94b5ae eff0d6", "aee1d9", 0,
     "Buried ridges divide a wind-polished ice sheet. Sea-green shadows fill the deeper fractures."),
    ("Pyra", "Volcanic", "211d22 414141 9b4d36 ffcc75", "ff9659", -0.39,
     "Orange vents feed a chain of shield volcanoes. Ash drifts into the lee of the largest cones."),
    ("Saffra", "Aeolian", "312332 8c463e dd9652 f9d99c", "ffcb8c", 0,
     "Amber sand spills over rust-red escarpments. Long dune trains change direction at the basin rims."),
    ("Oolite", "Karst", "24303a 475156 b1a18d f1dec3", "dfdbbd", 0,
     "Warm stone platforms step down into slate-colored sinkholes. Mineral terraces gather around their edges."),
    ("Viridia", "Karst", "132d31 24625c 86aa75 e3d693", "a9dfb6", 0.26,
     "Verdigris fans stain a chain of uplifted plateaus. Rocky debris sketches a broken arc above them."),
    ("Umbrielis", "Ferric", "171c31 373a5a 837594 d3bcbb", "c9bdff", 0,
     "A field of lavender scarps crosses a nearly black plain. Cool ejecta mark the most recent impacts."),
    ("Tarn", "Pelagic", "172e38 285158 778d72 d1c49b", "c0d6be", 0,
     "Dark brine gathers between low island chains. The shallowest water takes on a muted olive hue."),
    ("Rime", "Glacial", "22223b 545570 aaa0bb f0dfe4", "d7c8fa", -0.45,
     "Rose-colored ice buckles over older plates. Fine ring dust glows above the dusk hemisphere."),
    ("Fumar", "Volcanic", "21212a 484649 9f7452 e8c480", "ffc085", 0,
     "Sulfur gathers along caldera rims. The hottest ground lies in narrow channels between old lava flows."),
    ("Halcyon", "Aeolian", "27303d 5b6463 b3a68a e8dec0", "e3dbc1", 0,
     "Bands of grey dust wrap around an arid world. Pale sandstone shows through where the wind scours the crust."),
]
