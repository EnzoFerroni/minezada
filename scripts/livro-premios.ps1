# Sacolas do livro de missões (loot crates do FTB Quests), lidas pelo scripts/missoes.ps1.
# Marco, chefe e fim de capítulo dão uma sacola do tema do capítulo; o jogador abre com o clique direito.
# Cada entrada: @(item, quantidade, era mínima). A sacola de um capítulo só sorteia entradas da era dele ou de antes,
# para nunca vir item que pule a progressão. Todas as entradas têm o mesmo peso.
# Raridade: comum (marco), rara (chefe), epica (fim de capítulo), lendaria (desafio e Museu completo).

# Quantas entradas cada sacola sorteia, cor do nome e brilho.
$sacolaTipo = [ordered]@{
    comum = @{ nome = 'Sacola comum'; sorteia = 2; cor = 0xD8D8D8; brilho = $false }
    rara = @{ nome = 'Sacola rara'; sorteia = 2; cor = 0x55AAFF; brilho = $false }
    epica = @{ nome = 'Sacola épica'; sorteia = 1; cor = 0xBB66FF; brilho = $true }
    lendaria = @{ nome = 'Sacola lendária'; sorteia = 1; cor = 0xFFAA00; brilho = $true }
}

# Tema de cada capítulo pelo título (primeira regra que casar). Sem regra: o tema do grupo.
$temaPorTitulo = @(
    @('^(Create|Fornalhas|Tinkers|Farm de (pedra|lava))', 'create'), @('^(Mekanism|Multiblocos|Guardar energia|Farm de minério)', 'mekanism'), @('^(Cozinha|Plantar|Essência|Farm de (comida|animais)|Pesca)', 'cozinha')
    @('^Construção', 'construcao'), @('Aether', 'aether'), @('^Twilight', 'twilight')
    @('^(Undergarden|Nether$|Chefes)', 'profundezas'), @('^Espaço', 'espaco')
)
$temaPorGrupo = @{ 'Começo' = 'comeco'; 'Dia a dia' = 'comeco'; 'Create' = 'create'; 'Mekanism' = 'mekanism'; 'Outros mods grandes' = 'aventura'; 'Farms' = 'aventura'; 'Exploração' = 'aventura'; 'Dimensões' = 'aventura'; 'Chefes' = 'profundezas'; 'Museu' = 'aventura' }

$temaNome = @{
    comeco = 'Começo'; cozinha = 'Cozinha e fazenda'; construcao = 'Construção'; create = 'Create'; mekanism = 'Mekanism'
    aether = 'Aether'; twilight = 'Twilight Forest'; profundezas = 'Profundezas'; espaco = 'Espaço'; aventura = 'Aventura'
}

$sacolas = @{
    comeco = @{
        comum = @(@('minecraft:torch', 16, 1), @('minecraft:bread', 8, 1), @('minecraft:coal', 8, 1), @('minecraft:arrow', 16, 1), @('minecraft:iron_ingot', 4, 2), @('minecraft:cooked_beef', 8, 1))
        rara = @(@('minecraft:iron_ingot', 8, 1), @('minecraft:golden_carrot', 8, 1), @('minecraft:lapis_lazuli', 12, 1), @('minecraft:experience_bottle', 8, 1), @('minecraft:diamond', 1, 2))
        epica = @(@('minecraft:diamond', 3, 1), @('minecraft:saddle', 1, 1), @('minecraft:name_tag', 2, 1), @('waystones:warp_stone', 1, 2))
        lendaria = @(@('minecraft:totem_of_undying', 1, 1), @('minecraft:enchanted_golden_apple', 1, 1), @('minecraft:diamond', 6, 1))
    }
    cozinha = @{
        comum = @(@('minecraft:wheat_seeds', 16, 1), @('farmersdelight:tomato_seeds', 8, 1), @('farmersdelight:cabbage_seeds', 8, 1), @('farmersdelight:onion', 4, 1), @('minecraft:bone_meal', 16, 1), @('minecraft:sugar_cane', 8, 1))
        rara = @(@('farmersdelight:cooking_pot', 1, 1), @('farmersdelight:skillet', 1, 1), @('farmersdelight:rich_soil', 8, 1), @('minecraft:golden_carrot', 12, 1), @('minecraft:honey_bottle', 6, 1))
        epica = @(@('farmersdelight:stove', 1, 1), @('farmersdelight:organic_compost', 8, 1), @('minecraft:cake', 2, 1), @('minecraft:golden_apple', 2, 2))
        lendaria = @(@('minecraft:enchanted_golden_apple', 1, 1), @('minecraft:golden_apple', 6, 1))
    }
    construcao = @{
        comum = @(@('minecraft:oak_log', 32, 1), @('minecraft:stone_bricks', 32, 1), @('minecraft:glass', 16, 1), @('minecraft:lantern', 8, 1), @('minecraft:terracotta', 16, 1))
        rara = @(@('minecraft:quartz_block', 16, 1), @('minecraft:copper_block', 4, 1), @('minecraft:sea_lantern', 8, 1), @('minecraft:bookshelf', 6, 1), @('minecraft:scaffolding', 32, 1))
        epica = @(@('minecraft:amethyst_block', 16, 1), @('minecraft:prismarine_bricks', 32, 1), @('minecraft:end_rod', 8, 3))
        lendaria = @(@('minecraft:beacon', 1, 4), @('minecraft:shulker_box', 1, 5), @('minecraft:diamond_block', 1, 3))
    }
    create = @{
        comum = @(@('create:andesite_alloy', 16, 2), @('create:cogwheel', 8, 2), @('create:shaft', 16, 2), @('minecraft:iron_ingot', 8, 2), @('create:zinc_ingot', 6, 2), @('minecraft:copper_ingot', 12, 2))
        rara = @(@('create:large_cogwheel', 4, 2), @('create:belt_connector', 8, 2), @('create:brass_ingot', 8, 3), @('create:electron_tube', 4, 3), @('create:precision_mechanism', 1, 3))
        epica = @(@('create:mechanical_press', 1, 2), @('create:mechanical_mixer', 1, 3), @('create:brass_casing', 16, 3), @('create:precision_mechanism', 4, 3))
        lendaria = @(@('create:blaze_burner', 1, 3), @('create:precision_mechanism', 8, 3), @('create:wand_of_symmetry', 1, 3))
    }
    mekanism = @{
        comum = @(@('mekanism:ingot_osmium', 8, 3), @('mekanism:ingot_steel', 4, 3), @('mekanism:dust_iron', 8, 3), @('minecraft:redstone', 16, 3), @('mekanism:ingot_tin', 6, 3))
        rara = @(@('mekanism:basic_control_circuit', 4, 3), @('mekanism:steel_casing', 2, 3), @('mekanism:alloy_infused', 6, 3), @('mekanism:enriched_carbon', 8, 3))
        epica = @(@('mekanism:advanced_control_circuit', 2, 3), @('mekanism:alloy_reinforced', 4, 4), @('mekanism:basic_energy_cube', 1, 3))
        lendaria = @(@('mekanism:elite_control_circuit', 2, 4), @('mekanism:alloy_atomic', 2, 4), @('mekanism:advanced_energy_cube', 1, 4))
    }
    aether = @{
        comum = @(@('aether:ambrosium_shard', 8, 3), @('aether:skyroot_log', 16, 3), @('aether:zanite_gemstone', 4, 3), @('aether:blue_berry', 8, 3), @('aether:holystone', 32, 3))
        rara = @(@('aether:zanite_gemstone', 10, 3), @('aether:enchanted_gravitite', 2, 3), @('aether:golden_amber', 8, 3), @('aether:cold_aercloud', 8, 3))
        epica = @(@('aether:enchanted_gravitite', 6, 3), @('aether:healing_stone', 4, 3), @('aether:life_shard', 1, 4))
        lendaria = @(@('aether:life_shard', 2, 3), @('aether:enchanted_gravitite', 12, 3))
    }
    twilight = @{
        comum = @(@('twilightforest:torchberries', 16, 3), @('twilightforest:twilight_oak_log', 16, 3), @('twilightforest:raw_ironwood', 4, 3), @('twilightforest:raven_feather', 6, 3), @('twilightforest:liveroot', 6, 3))
        rara = @(@('twilightforest:ironwood_ingot', 6, 3), @('twilightforest:steeleaf_ingot', 6, 3), @('twilightforest:naga_scale', 4, 3), @('twilightforest:magic_map_focus', 1, 3))
        epica = @(@('twilightforest:knightmetal_ingot', 6, 4), @('twilightforest:fiery_ingot', 2, 4), @('twilightforest:arctic_fur', 8, 4))
        lendaria = @(@('twilightforest:fiery_ingot', 6, 4), @('twilightforest:carminite', 8, 4))
    }
    profundezas = @{
        comum = @(@('undergarden:cloggrum_ingot', 6, 3), @('undergarden:depthrock', 32, 3), @('undergarden:shard_torch', 16, 3), @('minecraft:glow_berries', 12, 3))
        rara = @(@('undergarden:froststeel_ingot', 4, 3), @('undergarden:regalium_crystal', 4, 3), @('undergarden:utherium_crystal', 6, 3))
        epica = @(@('undergarden:forgotten_ingot', 2, 4), @('undergarden:froststeel_ingot', 10, 3), @('minecraft:echo_shard', 4, 4))
        lendaria = @(@('undergarden:forgotten_ingot', 6, 4), @('minecraft:echo_shard', 12, 4))
    }
    espaco = @{
        comum = @(@('ad_astra:steel_ingot', 6, 4), @('ad_astra:desh_ingot', 4, 4), @('ad_astra:oxygen_gear', 1, 4), @('ad_astra:space_painting', 1, 4))
        rara = @(@('ad_astra:desh_ingot', 10, 4), @('ad_astra:ostrum_ingot', 4, 5), @('ad_astra:engine_frame', 2, 4), @('ad_astra:rocket_fin', 4, 4))
        epica = @(@('ad_astra:ostrum_ingot', 8, 5), @('ad_astra:calorite_ingot', 4, 5), @('ad_astra:gas_tank', 1, 4))
        lendaria = @(@('ad_astra:calorite_ingot', 10, 5), @('ad_astra:etrionic_capacitor', 1, 5))
    }
    aventura = @{
        comum = @(@('minecraft:arrow', 32, 1), @('minecraft:cooked_porkchop', 12, 1), @('minecraft:iron_ingot', 6, 2), @('minecraft:map', 2, 1), @('minecraft:spyglass', 1, 2))
        rara = @(@('minecraft:ender_pearl', 6, 3), @('minecraft:golden_apple', 2, 2), @('minecraft:diamond', 2, 3), @('minecraft:experience_bottle', 16, 2), @('naturescompass:naturescompass', 1, 2))
        epica = @(@('minecraft:diamond', 5, 3), @('minecraft:netherite_scrap', 2, 4), @('minecraft:totem_of_undying', 1, 3), @('explorerscompass:explorerscompass', 1, 2))
        lendaria = @(@('minecraft:netherite_ingot', 1, 4), @('minecraft:enchanted_golden_apple', 2, 3), @('minecraft:elytra', 1, 5), @('minecraft:totem_of_undying', 2, 3))
    }
}
